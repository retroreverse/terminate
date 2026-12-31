{ File tagging. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FileTags;
interface
uses TTypes;
procedure ShowFileTagsScreen;
procedure RunFileTags5(Arg: byte);
procedure DrawFileTags;
procedure RunFileTags3(Arg: byte);
procedure FileTagsUpdate(Arg: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, Config, TermHelp, Dialogs, TermUtil, TermEng, FileView, FileMgr,
  FileUtil, WinPick, KeyInput, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil, OpCrt;
type
  TBlock0=array[1..2] of record v: TStr12; f: array[1..4] of byte end; PField=^TBlock0;
  TBlock02=array[1..2] of TStr16; PField2=^TBlock02;
  TBlock03=array[1..2] of record v: byte; f: array[1..81] of byte end; PField3=^TBlock03;
TBlock04=TByteArray16; PField4=^TBlock04;
  TBlock1=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of record v: TStr80; f: array[1..1] of byte end)
end; PField5=^TBlock1;
  TBlock12=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of TStr81) end; PField6=^TBlock12;
  TDataFields=record case byte of 0: (p: array[0..12] of byte; v: array[1..2] of record v: longint; f: array[1..13] of
  byte
end) end; PField7=^TDataFields;
var
  ConfBuf2View: ZSet absolute ConfBuf2;
  ConfBuf3View: ZSet absolute ConfBuf3;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  Slot141: array[0..1] of record v: byte; f: array[1..15] of byte end absolute FileBuf;
  Slot142: array[0..1] of record v: TStr12; f: array[1..3] of byte end absolute FileBuf;
  FileBufBuffer: array[0..1] of TStr15 absolute FileBuf;
  FileBufBuffer2: array[0..1] of TByteArray16 absolute FileBuf;
  FileFlag2Index: integer absolute FileFlag2;
  FileFlag2Count: longint absolute FileFlag2;
  Slot113: array[0..1] of record v: byte; f: array[1..15] of byte end absolute FidoFlag9;
  Slot143: array[0..1] of record v: word; f: array[1..14] of byte end absolute FilePosn;
  FilePosnValue: byte absolute FilePosn;
  HelpBufPtr: pointer absolute HelpBuf;
  ConfNumCount: longint absolute ConfNum;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  ExtPBufBuffer: array[0..1] of TStr46 absolute ExtPBuf;
  FileFlag17View: TStr46 absolute FileFlag17;
  UtilFlag13View: TStr46 absolute UtilFlag13;
  FileFlag24View: TStr60 absolute FileFlag24;
  FileFlag30Text: string absolute FileFlag30;
  CallNumValue: byte absolute CallNum;
  SetuNum4Value: byte absolute SetuNum4;
  ImpoFlag8Buffer: array[0..1] of byte absolute ImpoFlag8;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Buffer: array[0..1] of byte absolute UIFlag41;
  UIFlag41Text: string absolute UIFlag41;
  FidoArea5Value: byte absolute FidoArea5;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag28Text: string absolute FidoFlag28;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Display the text with its screen attribute. }
procedure DrawFileTags;
begin
  UserFlag50 := SetuFlag10;
  WriteAt(15, 21, NumberField(FileFlag, 3));
  for CallNum := 1 to 23 do begin
    UserFlag50 := SetuFlag10;
    WriteAt(21, CallNumValue, PadRight(FileBufBuffer[CallNum + 0], 12));
    WriteAt(36, CallNumValue, PadRight(FileBufBuffer[CallNum + 23], 12));
    WriteAt(51, CallNumValue, PadRight(FileBufBuffer[CallNum + 46], 12));
    WriteAt(66, CallNumValue, PadRight(FileBufBuffer[CallNum + 69], 12));
    if (Slot113[CallNum + 0].v)<>0 then begin
      WriteColourAt(20, CallNumValue, FileFlag14, chr(FileFlag15));
    end else begin
      WriteColourAt(20, CallNumValue, UserFlag9, ' ');
    end;
    if (Slot113[CallNum + 23].v)<>0 then begin
      WriteColourAt(35, CallNumValue, FileFlag14, chr(FileFlag15));
    end else begin
      WriteColourAt(35, CallNumValue, UserFlag9, ' ');
    end;
    if (Slot113[CallNum + 46].v)<>0 then begin
      WriteColourAt(50, CallNumValue, FileFlag14, chr(FileFlag15));
    end else begin
      WriteColourAt(50, CallNumValue, UserFlag9, ' ');
    end;
    if (Slot113[CallNum + 69].v)<>0 then begin
      WriteColourAt(65, CallNumValue, FileFlag14, chr(FileFlag15));
    end else begin
      WriteColourAt(65, CallNumValue, UserFlag9, ' ');
    end;
  end;
  if (FileFlag2Index=0) or (FilePosn=0) then begin
    FileFlag2Count := 65557;
  end;
end;
{ Run file tags. }
procedure RunFileTags3(Arg: byte);
var
  Buf194: array[1..22] of byte;
  Val: byte absolute Buf194;
  Temp: string absolute Buf194;
  Val2: byte;
  Val3: byte absolute Val2;
  Buf195: array[1..3] of byte;
  Num6: word absolute Buf195;
  Buf196: array[1..4] of byte;
  Total8: longint absolute Buf196;
  Addr: pointer absolute Buf196;
  { Run file tags. }
  procedure RunFileTags2(Temp2: byte);
  var
    Val4: byte;
    Val5: byte absolute Val4;
    Buf197: array[1..3] of byte;
    Val6: byte absolute Buf197;
    Idx: integer absolute Buf197;
    Buf198: array[1..2] of byte;
    Idx2: integer absolute Buf198;
    Val7: byte;
    Val8: byte absolute Val7;
    { Write the text in the active window. }
    procedure DrawFileTags2(TCharArray1: word; Idx3: word);
    begin
      if (PField3(Total8)^[Idx3].v)<>0 then begin
        UserFlag50 := SetuFlag10;
      end else begin
        UserFlag50 := UserFlag9;
      end;
      WriteAt(1, TFieldRec(TCharArray1).v, PadRight(PField6(Total8)^.v[Idx3], 80));
    end;
    { Process file tags. }
    procedure ProcessFileTags;
    begin
      UserFlag50 := UserFlag9;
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
      for CallNum := 1 to Val5 do begin
        if Num6>=((Idx2 - Idx) + CallNum) then begin
          DrawFileTags2(CallNum, word((Idx2 - Idx) + CallNum));
        end else begin
          ProcessWindows2(1, CallNum + 1, 80, CallNumValue, UserFlag9, 32);
        end;
      end;
    end;
    { Run file tags. }
    procedure RunFileTags(TCharArray1: integer; Idx3: integer);
    var
      Buf199: array[1..2] of byte;
      Idx4: integer absolute Buf199;
      Buf200: array[1..2] of byte;
      Idx5: integer absolute Buf200;
      Buf201: array[1..2] of byte;
      Idx6: integer absolute Buf201;
      Buf202: array[1..2] of byte;
      Num7: word absolute Buf202;
      { Fold the text to upper case. }
      procedure UpperFileTags(Num8: word; Num9: word);
      begin
        ImpoFlag8Text := PField6(Total8)^.v[Num8];
        PField5(Total8)^.v[Num8].v := PField6(Total8)^.v[Num9];
        PField5(Total8)^.v[Num9].v := ImpoFlag8Text;
      end;
    begin
      Idx4 := (Idx3 - TCharArray1) div 2;
      Idx3 := (Idx3 - TCharArray1) + 1;
      while Idx4>0 do begin
        for Idx5 := Idx4 + 1 to Idx3 do begin
          Idx6 := Idx5 - Idx4;
          while Idx6>0 do begin
            Num7 := Idx6 + Idx4;
            if UpperString(WordAt(PField6(Total8)^.v[(Idx6 + TCharArray1) - 1], 1))<=UpperString(WordAt(PField6(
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
    { Tag from list settings and help. }
    procedure FileTagsAllocBufferFiles;
    begin
      if Idx2<Num6 then begin
        if Val5>Idx then begin
          inc(Idx);
          inc(Idx2);
        end else begin
          DispatchWindows(1, 1, 1, 80, Val5, 1, UserFlag9);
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
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, ConfFlag30, UserFlag9, 0, 0, HostFlag27, '');
    WriteColourAt(1, ScreenRows, TranFlag5, PadRight(' Space to choose,  Esc to Exit, +-* Tag.All, Total found: '+LongStr(
Num6), 80));
    ProcessFileTags;
    repeat
      UserFlag50 := UserFlag9;
      ColourRect(1, Val6, length(WordAt(PField6(Total8)^.v[Idx2], 1)), Val6, ConfFlag31);
      MoveCursor(1, Val6);
      LastKey := ReadKeyCode;
      SetHelpTopic('FILETAGG.HLP', '^hTag from list^n');                { Select help for this screen. }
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
                DispatchWindows(2, 1, 1, 80, Val5, 1, UserFlag9);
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
              for CallNum := 1 to Num6 do begin
                PField3(Total8)^[CallNum].v := 1;
              end;
              ProcessFileTags;
            end;
          end;
          45: begin
            if Num6>0 then begin
              for CallNum := 1 to Num6 do begin
                PField3(Total8)^[CallNum].v := 0;
              end;
              ProcessFileTags;
            end;
          end;
          42: begin
            if Num6>0 then begin
              for CallNum := 1 to Num6 do begin
                PField3(Total8)^[CallNum].v := byte((PField3(Total8)^[CallNum].v)=0);
              end;
              ProcessFileTags;
            end;
          end;
          13, 32: begin
            if StarFlag17=3 then begin
              ShowDialogsConfiguration;
            end else begin
              PField3(Total8)^[Idx2].v := byte((PField3(Total8)^[Idx2].v)=0);
              DrawFileTags2(Idx, Idx2);
              if FileFlag16<>0 then begin
                FileTagsAllocBufferFiles;
              end;
            end;
          end;
        end;
      end;
    until (LastKey=27) or (LastKey=301);
    Val8 := XferFlag21;
    if Val8=0 then begin
      Val8 := 1;
    end;
    if Temp2<>0 then begin
      ImpoFlag8Text := UserArea11;
    end else begin
      ImpoFlag8Text := ExtPBufBuffer[Val8];
    end;
    FidoFlag25 := TermUtilAssignFile2(ImpoFlag8Text+'FILES.BBS', 1);
    for CallNum := 1 to Num6 do begin
      if (PField3(Total8)^[CallNum].v)<>0 then begin
        inc(FileFlag);
        if FidoFlag25<>0 then begin
          writeln(PhonStream, PField6(Total8)^.v[CallNum]);
        end;
        StrUtilCopyText(Slot142[FileFlag].v, WordAt(PField6(Total8)^.v[CallNum], 1), 12);
        if Temp2<>0 then begin
          Slot113[FileFlag].v := 1;
        end else begin
          Slot113[FileFlag].v := 0;
        end;
      end;
      if FileFlag=92 then begin
        CallNum := Num6;
      end;
    end;
    if FidoFlag25<>0 then begin
      close(PhonStream);
    end;
    if FileFlag=92 then begin
      ShowErrorMessage('Not room for all tagged files', 1);
    end;
    CloseWindow;
  end;
begin
  if maxavail<50000 then begin
    ShowErrorMessage('Need more memory', 1);
  end else begin
    RunConfig3('Filelists', FileArea6, '*', 1, FidoArea5);
    if FidoArea5Value<>0 then begin
      Val := 0;
      UserFlag := 1;
      SetuNum4 := ShowTermUtil2(Val, 'Keyword or wildcard', 21, ConfBuf2View);
      UserFlag := 0;
      if (SetuNum4<>27) and (SetuNum4<>65535) then begin
        getmem(Addr, 41000);                                            { Allocate the work area. }
        fillchar(Addr^, 41000, 0);
        if (pos('*', Temp)=0) and (pos('?', Temp)=0) then begin
          Val3 := 0;
        end else begin
          Val3 := 1;
        end;
        CallTotal3 := 0;
        Num6 := 0;
        assign(PhonStream, FileArea6+FidoArea5);
        {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
        reset(PhonStream);
        if ioresult=0 then begin
          OpenWindow(CentreCol - 39, 4, CentreCol + 40, 10, TranFlag4, TranFlag4, 3, 0, TranFlag5,
  ' Searching list, any key to stop ');
          UserFlag50 := TranFlag4;
          for CallNum := 1 to 5 do begin
            WriteAt(11, CallNumValue, chr(DialFlag4));
          end;
          WriteAt(11, 0, chr(UserFlag3));
          WriteAt(11, 6, chr(UserFlag4));
          WriteAt(2, 1, 'Filelist');
          if Val3<>0 then begin
            WriteAt(2, 2, 'Wildcard');
          end else begin
            WriteAt(2, 2, 'Keyword');
          end;
          WriteAt(2, 3, 'Lines');
          WriteAt(2, 4, 'Found');
          WriteAt(2, 5, 'Last');
          UserFlag50 := TranFlag5;
          WriteAt(13, 1, FidoArea5);
          WriteAt(13, 2, Temp);
          FidoFlag25 := 0;
          {$I+}while ((byte(eof(PhonStream)))=0) and (FidoFlag25=0) and (Num6<500) do begin{$I-}
            {$I+}inc(CallTotal3, 1); {$I-}
            if (CallTotal3 mod 500)=0 then begin
              WriteAt(13, 3, LongStr(CallTotal3));
              WriteAt(13, 4, LongStr(Num6));
              FidoFlag25 := KeyReady;
            end;
            {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
            if ((WordAt(ImpoFlag8Text, 1)<>'') and (Val3<>0) and ((RunStrUtil2(copy(WordAt(ImpoFlag8Text, 1), 1, 12),
Temp))<>0)) or ((Val3=0) and ((pos(Temp, UpperString(ImpoFlag8Text)))<>0)) then begin
              inc(Num6);
              StrUtilCopyText(PField5(Total8)^.v[Num6].v, TrimLeft(ImpoFlag8Text), 80);
              WriteAt(13, 5, PadRight(copy(ImpoFlag8Text, 1, 64), 64));
            end;
          end;
          {$I+}close(PhonStream); {$I-}
          if Num6=500 then begin
            ShowErrorMessage('Maximum was reached ('+LongStr(500)+')', 1);
          end;
          CloseWindow;
          if Num6=1 then begin
            inc(FileFlag);
            StrUtilCopyText(Slot142[FileFlag].v, WordAt(PText255At1(Total8)^.v, 1), 13);
            Slot113[FileFlag].v := 0;
          end else begin
            if Num6<>0 then begin
              RunFileTags2(Arg);
            end else begin
              ShowErrorMessage('No files was found', 1);
            end;
          end;
        end;
        freemem(Addr, 41000);                                           { Return the work area to the heap. }
      end;
    end;
    DrawFileTags;
    LastKey := 0;
  end;
end;
{ Save the screen for the dialogue. }
procedure ShowFileTagsScreen;
var
  Buf203: array[1..1004] of byte; Buf204: array[1..2] of record v: byte; f: array[1..16] of byte end absolute Buf203;
  Val9: byte; Buf205: array[1..2] of record v: byte; f: array[1..16] of byte end absolute Val9; Val10: byte absolute Val9;
  Val11: byte; Buf206: array[1..2] of record v: byte; f: array[1..16] of byte end absolute Val11; Val12: byte absolute
  Val11; Val13: byte; Buf207: array[1..2] of record v: byte; f: array[1..16] of byte end absolute Val13; Val14: byte
  absolute Val13; Buf208: array[1..13] of byte; Buf209: array[1..2] of record v: byte; f: array[1..16] of byte end
  absolute Buf208; Buf210: array[1..2] of record v: TStr12; f: array[1..4] of byte end absolute Buf208; Buf211:
  array[1..2] of TStr16 absolute Buf208; Temp3: TStr12 absolute Buf208; Val15: byte; Val16: byte absolute Val15; Buf212:
  array[1..3] of byte; Idx7: integer absolute Buf212; Buf213: array[1..14] of byte; Val17: byte; Buf214: array[0..1] of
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
  for SetuNum4 := 1 to Val18 do begin
    ImpoFlag8 := 0;
    for CallNum := word(EngFlag34) + 1 to (word(ScreenCols) - EngFlag34) - 15 do begin
      ImpoFlag8Text := ImpoFlag8Text+chr(ReadCellChar(CallNumValue, SetuNum4Value));
    end;
    for CallNum := 1 to ImpoFlag8 do begin
      if ImpoFlag8Buffer[CallNum]<32 then begin
        ImpoFlag8Buffer[CallNum] := 0;
      end;
    end;
    FileFlag32 := pos('.', ImpoFlag8Text);
    if FileFlag32<>0 then begin
      KeysFlag19 := FileFlag32;
      while (not (ImpoFlag8Buffer[FileFlag32] in [32, 42])) and (FileFlag32>0) do begin
        dec(FileFlag32);
      end;
      while (not (ImpoFlag8Buffer[KeysFlag19] in [32, 42])) and (KeysFlag19<ImpoFlag8) do begin
        inc(KeysFlag19);
      end;
      UIFlag41Text := copy(ImpoFlag8Text, FileFlag32 + 1, (KeysFlag19 - FileFlag32) - 1);
      if (pos('.', UIFlag41Text)<10) and (pos('.', UIFlag41Text)>1) and (UIFlag41<=13) and (pos(#0, UIFlag41Text)=0) and (
  (
UIFlag41 - pos('.', UIFlag41Text))<=4) and (pos('..', UIFlag41Text)=0) then begin
        inc(Val16);
        Buf210[Val16].v := copy(TrimChars(UIFlag41Text, [32, 42..43, 63]), 1, 12);
        Buf207[Val16].v := SetuNum4Value;
        Buf206[Val16].v := (FileFlag32 + 1) + EngFlag34;
        Buf205[Val16].v := (KeysFlag19 - 1) + EngFlag34;
      end else begin
        FileFlag32 := pos('.', ImpoFlag8Text);
        KeysFlag19 := 1;
        while (KeysFlag19<4) and ((ImpoFlag8Buffer[FileFlag32 + KeysFlag19])<>32) do begin
          inc(KeysFlag19);
        end;
        if KeysFlag19<=4 then begin
          KeysFlag19 := (FileFlag32 + KeysFlag19) - 1;
          while (FileFlag32>0) and ((ImpoFlag8Buffer[FileFlag32 - 1])=32) do begin
            dec(FileFlag32);
          end;
          while (FileFlag32>0) and ((ImpoFlag8Buffer[FileFlag32 - 1])<>32) do begin
            dec(FileFlag32);
          end;
          if FileFlag32=0 then begin
            FileFlag32 := 1;
          end;
          UIFlag41Text := copy(ImpoFlag8Text, FileFlag32, (KeysFlag19 - FileFlag32) + 1);
          if UIFlag41<=13 then begin
            inc(Val16);
            Buf210[Val16].v := TrimChars(UIFlag41Text, [32, 42..43, 63]);
            Buf207[Val16].v := SetuNum4Value;
            Buf206[Val16].v := FileFlag32 + EngFlag34;
            Buf205[Val16].v := KeysFlag19 + EngFlag34;
          end;
        end;
      end;
    end else begin
      if (ImpoFlag9<>32) and (ImpoFlag8<>0) then begin
        UIFlag41Text := PadRight(copy(ImpoFlag8Text, 1, 9), 9);
        if FileFlag33=32 then begin
          FileFlag32 := 1;
          while (FileFlag32<9) and (UIFlag41Buffer[FileFlag32]<>32) do begin
            inc(FileFlag32);
          end;
          if pos(#0, UIFlag41Text)=0 then begin
            inc(Val16);
            Buf210[Val16].v := copy(UIFlag41Text, 1, FileFlag32 - 1);
            Buf207[Val16].v := SetuNum4Value;
            Buf206[Val16].v := EngFlag34 + 1;
            Buf205[Val16].v := (FileFlag32 - 1) + EngFlag34;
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
    Val12 := EngFlag34 + 1;
    Val10 := EngFlag34 + 12;
  end;
  OpenWindow(1, ScreenRows, ScreenCols, ScreenRows, ConfFlag30, UserFlag9, 0, 0, HostFlag27, '');
  WriteColourAt(1, 1, TranFlag6, PadRight('Tagger: Space Tag  +-* Tag all  E Edit  left/right+Shift to adjust size/line',
ScreenCols));
  OpenWindow(ScreenCols - 14, 1, ScreenCols, ScreenRows - 1, ConfFlag30, UserFlag9, 0, 0, HostFlag27, '');
  UserFlag50 := ConfFlag30;
  for CallNum := 1 to word(ScreenRows) - 1 do begin
    WriteAt(1, CallNumValue, chr(DialFlag4)+'             '+chr(DialFlag4));
  end;
  WindFlag24 := 0;
  RunWindows4;
  for CallNum := 1 to Val16 do begin
    for SetuNum4 := 1 to FileFlag do begin
      if UpperString(Buf211[CallNum])=FileBufBuffer[SetuNum4] then begin
        Buf204[CallNum].v := 1;
      end;
    end;
  end;
  UserFlag50 := UserFlag9;
  for CallNum := 1 to Val16 do begin
    if Buf204[CallNum].v<>0 then begin
      WriteAt(ScreenCols - 12, Buf207[CallNum].v, Buf211[CallNum]);
    end;
  end;
  repeat
    SetHelpTopic('FILETAGG.HLP', '');                                   { Select help for this screen. }
    for CallNum := 1 to (word(Buf205[Idx7].v) - Buf206[Idx7].v) + 1 do begin
      Buf214[CallNum] := ReadCellAttr((Buf206[Idx7].v + CallNum) - 1, Buf207[Idx7].v);
      PutCellAttr((Buf206[Idx7].v + CallNum) - 1, Buf207[Idx7].v, ConfFlag31);
    end;
    MoveCursor(Buf206[Idx7].v + 2, Buf207[Idx7].v);
    UserFlag50 := FileFlag14;
    WriteAt(ScreenCols - 13, Buf207[Idx7].v, #26);
    if WinPFlag7<>0 then begin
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
    for CallNum := 1 to (word(Buf205[Idx7].v) - Buf206[Idx7].v) + 1 do begin
      PutCellAttr((Buf206[Idx7].v + CallNum) - 1, Buf207[Idx7].v, Buf214[CallNum]);
    end;
    UserFlag50 := UserFlag9;
    WriteAt(ScreenCols - 13, Buf207[Idx7].v, ' ');
    case LastKey of
      315: begin
        ShowContextHelp;
      end;
      328: begin
        if GetWinPick4<>0 then begin
          if Buf207[Idx7].v>1 then begin
            dec(Buf207[Idx7].v);
            Buf209[Idx7].v := 0;
            for CallNum := Buf206[Idx7].v to Buf205[Idx7].v do begin
              Buf210[Idx7].v := Buf211[Idx7]+chr(ReadCellChar(CallNumValue, Buf207[Idx7].v));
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
          if Buf207[Idx7].v<(ScreenRows - 1) then begin
            inc(Buf207[Idx7].v);
            Buf209[Idx7].v := 0;
            for CallNum := Buf206[Idx7].v to Buf205[Idx7].v do begin
              Buf210[Idx7].v := Buf211[Idx7]+chr(ReadCellChar(CallNumValue, Buf207[Idx7].v));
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
          if ((Buf205[Idx7].v - Buf206[Idx7].v) + 1)<12 then begin
            inc(Buf205[Idx7].v);
            Buf209[Idx7].v := 0;
            for CallNum := Buf206[Idx7].v to Buf205[Idx7].v do begin
              Buf210[Idx7].v := Buf211[Idx7]+chr(ReadCellChar(CallNumValue, Buf207[Idx7].v));
            end;
          end;
        end else begin
          if Buf206[Idx7].v<(((ScreenCols - 14) - (Buf205[Idx7].v - Buf206[Idx7].v)) - 1) then begin
            inc(Buf206[Idx7].v);
            inc(Buf205[Idx7].v);
            Buf209[Idx7].v := 0;
            for CallNum := Buf206[Idx7].v to Buf205[Idx7].v do begin
              Buf210[Idx7].v := Buf211[Idx7]+chr(ReadCellChar(CallNumValue, Buf207[Idx7].v));
            end;
          end;
        end;
      end;
      331: begin
        if GetWinPick4<>0 then begin
          if ((Buf205[Idx7].v - Buf206[Idx7].v) + 1)>1 then begin
            dec(Buf205[Idx7].v);
            Buf209[Idx7].v := 0;
            for CallNum := Buf206[Idx7].v to Buf205[Idx7].v do begin
              Buf210[Idx7].v := Buf211[Idx7]+chr(ReadCellChar(CallNumValue, Buf207[Idx7].v));
            end;
          end;
        end else begin
          if Buf206[Idx7].v>1 then begin
            dec(Buf206[Idx7].v);
            dec(Buf205[Idx7].v);
            Buf209[Idx7].v := 0;
            for CallNum := Buf206[Idx7].v to Buf205[Idx7].v do begin
              Buf210[Idx7].v := Buf211[Idx7]+chr(ReadCellChar(CallNumValue, Buf207[Idx7].v));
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
        SetuNum4 := RunWinPick4(3, Buf207[Idx7].v, UserFlag9, SetuFlag10, 12, Buf210[Idx7].v, ConfBuf2View);
        LastKey := 0;
        Buf204[Idx7].v := byte(Buf209[Idx7].v<>0);
        WindFlag24 := 0;
      end;
      61184, 13, 32: begin
        FidoFlag25 := 0;
        if LastKey=61184 then begin
          for CallNum := 1 to Val16 do begin
            if Buf207[CallNum].v=PhonFlag10 then begin
              Idx7 := CallNum;
              FidoFlag25 := 1;
            end;
          end;
        end else begin
          FidoFlag25 := 1;
        end;
        if FidoFlag25<>0 then begin
          Buf204[Idx7].v := byte(Buf204[Idx7].v=0);
          UserFlag50 := UserFlag9;
          if Buf204[Idx7].v<>0 then begin
            WriteAt(ScreenCols - 12, Buf207[Idx7].v, Buf211[Idx7]);
          end else begin
            WriteAt(ScreenCols - 12, Buf207[Idx7].v, '            ');
          end;
          if (FileFlag16<>0) and (LastKey<>61184) then begin
            inc(Idx7);
            if Val16<Idx7 then begin
              Idx7 := 1;
            end;
          end;
        end;
      end;
      43: begin
        for CallNum := 1 to Val16 do begin
          Buf204[CallNum].v := 1;
          WriteAt(ScreenCols - 12, Buf207[CallNum].v, Buf211[CallNum]);
        end;
      end;
      45: begin
        for CallNum := 1 to Val16 do begin
          Buf204[CallNum].v := 0;
          WriteAt(ScreenCols - 12, Buf207[CallNum].v, '            ');
        end;
      end;
      42: begin
        for CallNum := 1 to Val16 do begin
          Buf204[CallNum].v := byte(Buf204[CallNum].v=0);
          if Buf204[CallNum].v<>0 then begin
            WriteAt(ScreenCols - 12, Buf207[CallNum].v, Buf211[CallNum]);
          end else begin
            WriteAt(ScreenCols - 12, Buf207[CallNum].v, '            ');
          end;
        end;
      end;
    end;
  until (LastKey=27) or (LastKey=301);
  for CallNum := 1 to Val16 do begin
    if (Buf204[CallNum].v<>0) and (FileFlag<92) then begin
      Buf210[CallNum].v := UpperString(TrimChars(Buf211[CallNum], [32]));
      FidoFlag25 := 1;
      for SetuNum4 := 1 to FileFlag do begin
        if UpperString(Buf211[CallNum])=UpperString(FileBufBuffer[SetuNum4]) then begin
          FidoFlag25 := 0;
        end;
      end;
      if FidoFlag25<>0 then begin
        inc(FileFlag);
        Slot142[FileFlag].v := Buf211[CallNum];
        if KeysPosn<>(-1) then begin
          Slot143[FileFlag].v := KeysPosn;
        end;
      end;
    end else begin
      if (Buf204[CallNum].v<>0) and (FileFlag>=92) then begin
        ShowErrorMessage('Not room for all tagged files', 1);
        CallNum := Val16;
      end;
    end;
  end;
  CloseWindow;
  CloseWindow;
  EngFlag11 := 0;
  WindFlag24 := Val20;
  LastKey := 0;
end;
{ File tags update. }
procedure FileTagsUpdate(Arg: byte);
var
  Buf215: array[1..14] of byte;
  Temp4: string absolute Buf215;
  Buf216: array[1..30] of byte;
  Temp5: TByteArray43 absolute Buf216;
  Val21: byte;
  Val22: byte absolute Val21;
  Val23: byte;
  Val24: byte absolute Val23;
  Buf217: array[1..4] of byte;
  Total9: longint absolute Buf217;
  Addr2: pointer absolute Buf217;
  Buf218: array[1..14] of byte;
  Temp6: TStr12 absolute Buf218;
  Val25: byte;
  Val26: byte absolute Val25;
  Val27: byte;
  Val28: byte absolute Val27;
  Buf219: array[1..4] of byte;
  Total10: longint absolute Buf219;
  Buf220: array[1..6] of byte;
  Temp7: TStr4 absolute Buf220;
  Buf221: array[1..6] of byte;
  Temp8: TStr4 absolute Buf221;
  { Turbo Search settings and help. }
  procedure FileTagsUpdate2;
  begin
    UserFlag := 1;
    LastKey := ShowTermUtil2(FileFlag30, 'Wildcard/Keyword', 20, ConfBuf2View);
    UserFlag := 0;
    if (TrimRight(FileFlag30Text)='') or (LastKey=27) then begin
      LastKey := 0;
      exit;
    end;
    Val26 := GetStrUtil8([42, 63], FileFlag30Text);
    getmem(Addr2, 391);
    fillchar(Addr2^, 391, 0);
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, ConfFlag30, UserFlag9, 1, 0, HostFlag27, ' Searching for '''+
  FileFlag30Text+''' ');
    UserFlag50 := ConfFlag30;
    ProcessWindows(15, 1, 15, 23, DialFlag4);
    WriteAt(15, 0, 'Â');
    WriteAt(15, 24, 'Á');
    WriteAt(19, 24, chr(SmarFlag4)+RepeatChar(32, 55)+chr(SmarFlag3));
    ColourRect(20, 24, 74, 24, HostFlag27);
    WriteColourAt(39, 24, HostFlag27, 'Space=Next   Lines');
    Val22 := 0;
    Val24 := 0;
    LastKey := 0;
    Val28 := 0;
    Total10 := 0;
    findfirst(ExpandEnv(FileArea6)+'*.*', 32, SearchRec(Temp5));        { Start the directory search. }
    while (DosStatus=0) and (LastKey=0) and (Val24=0) do begin
      if pos('LISTPACK', Temp4)=0 then begin
        Temp6 := Temp4;
        assign(PhonStream, FileArea6+Temp4);
        {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
        reset(PhonStream);
        if ioresult=0 then begin
          inc(Val28);
          WriteColourAt(21, 24, HostFlag27, NumberField(Val28, 2));
          WriteAt(24, 24, PadRight(Temp6, 12));
          CallTotal3 := 0;
          LastKey := 0;
          {$I+}while ((byte(eof(PhonStream)))=0) and (KeyReady=0) and (Val24=0) do begin{$I-}
            {$I+}inc(CallTotal3, 1); {$I-}
            inc(Total10, 1);
            if (Total10 mod 1000)=0 then begin
              WriteColourAt(58, 24, HostFlag27, NumberField(Total10, 7));
              WriteColourAt(66, 24, HostFlag27, NumberField(CallTotal3, 7));
            end;
            {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
            SetuNum4 := 0;
            if WordAt(ImpoFlag8Text, 1)<>'' then begin
              if (Val26<>0) and ((RunStrUtil2(copy(WordAt(ImpoFlag8Text, 1), 1, 12), FileFlag30Text))<>0) then begin
                SetuNum4 := 1;
                while (ImpoFlag8Buffer[SetuNum4]=32) and (SetuNum4<60) do begin
                  inc(SetuNum4);
                end;
              end else begin
                if (Val26=0) and ((pos(FileFlag30Text, UpperString(ImpoFlag8Text)))<>0) then begin
                  SetuNum4 := pos(FileFlag30Text, UpperString(ImpoFlag8Text));
                end;
              end;
            end;
            if SetuNum4<>0 then begin
              inc(Val22);
              PField(Total9)^[Val22].v := Temp6;
              PField7(Total9)^.v[Val22].v := CallTotal3;
              WriteColourAt(2, Val22, UserFlag9, PadRight(Temp6, 12));
              if SetuNum4>61 then begin
                ImpoFlag8Text := copy(ImpoFlag8Text, 19, 61);
                dec(SetuNum4, 18);
              end else begin
                ImpoFlag8Text := copy(ImpoFlag8Text, 1, 61);
              end;
              WriteColourAt(17, Val22, SetuFlag10, ImpoFlag8Text);
              if Val26<>0 then begin
                CallNum := 1;
                while (ImpoFlag8Buffer[CallNum]<>32) and (CallNum<60) do begin
                  inc(CallNum);
                end;
                ColourRect(SetuNum4 + 16, Val22, (SetuNum4 + 14) + CallNum, Val22, FileFlag14);
              end else begin
                ColourRect(SetuNum4 + 16, Val22, (SetuNum4 + 15) + FileFlag30, Val22, FileFlag14);
              end;
              if Val22=23 then begin
                Val24 := 1;
              end;
            end;
          end;
          if KeyReady<>0 then begin
            LastKey := ReadKeyCode;
            if LastKey=32 then begin
              LastKey := 0;
            end;
          end;
          close(PhonStream);
          FidoNum3 := ioresult;
        end;
      end;
      findnext(SearchRec(Temp5));
    end;
    WriteColourAt(58, 24, HostFlag27, NumberField(Total10, 7));
    WriteColourAt(66, 24, HostFlag27, '       ');
    FileFlag32 := 1;
    if Val22=0 then begin
      ShowErrorMessage('No matches', 1);
    end else begin
      if Val22=1 then begin
        RunFileView(FileArea6+PText255At0(Total9)^, 0, 0, PLongAt13(Total9)^.v);
      end else begin
        repeat
          SetHelpTopic('FILETAGG.HLP', '^hTurbo Search^n');             { Select help for this screen. }
          HelpBufPtr := @ShowContextHelp;
          LastKey := PickItem(1, Val22, FileFlag32, ConfFlag31, 1, 14, 2);
          if LastKey=13 then begin
            if StarFlag17=3 then begin
              ShowDialogsConfiguration;
            end else begin
              RunFileView(FileArea6+PField2(Total9)^[FileFlag32], 0, 0, PField7(Total9)^.v[FileFlag32].v);
            end;
          end;
        until LastKey=27;
      end;
    end;
    CloseWindow;
    freemem(Addr2, 391);
    DrawFileTags;
  end;
  { F Filelist settings and help. }
  procedure FileTagsUpdate3(Temp2: byte);
  begin
    CallNum := 0;
    findfirst(FileArea6+'LISTPACK.*', 32, SearchRec(ConfBuf9View));
    if (DosStatus<>0) and (Temp2=0) then begin
      exit;
      exit;
    end;
    if (DosStatus<>0) and (Temp2<>0) then begin
      ShowErrorMessage('Filelists were not packed', 1);
      exit;
    end;
    FidoFlag25 := 1;
    if Temp2=0 then begin
      FidoFlag25 := ConfirmChoice('Unpack filelists ?', 0, 1);
    end;
    if FidoFlag25<>0 then begin
      ChangeDirectory(FileArea6);
      if (RunExternalProgram('', SetuArea12+' LISTPACK', 0, 1, 1)<>0) and (ConfirmChoice('Erase packed file', 0, 1)<>0)
  then begin
        EraseFile(FileArea6+FidoFlag28Text);
      end;
    end;
  end;
begin
  if memavail<4487 then begin
    exit;
  end;
  repeat
    SetHelpTopic('FILETAGG.HLP', '^hF Filelist^n');                     { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    ConfFlag16 := 84;
    ConfFlag17 := 86;
    ConfFlag18 := 65;
    ConfFlag19 := 80;
    ConfFlag20 := 85;
    ConfFlag21 := 70;
    Temp7 := '^'+LongStr(FileFlag14);
    Temp8 := '^'+LongStr(UserFlag9);
    CallNum := DialogsGet('Select filelist action', Temp7+'T'+Temp8+'urbo Search', Temp7+'V'+Temp8+'iew filelist',
'T'+Temp7+'a'+Temp8+'g from list', Temp7+'P'+Temp8+'ack filelists', Temp7+'U'+Temp8+'npack filelists',
Temp7+'F'+Temp8+'ilemanager', 0, 1);
    case CallNum of
      0: begin
        exit;
      end;
      1: begin
        FileTagsUpdate3(0);
        FileTagsUpdate2;
      end;
      2: begin
        FileTagsUpdate3(0);
        RunConfig3('Filelists', FileArea6, '*', 1, ImpoFlag8Text);
        if ImpoFlag8<>0 then begin
          if StarFlag17=3 then begin
            ShowDialogsConfiguration;
          end else begin
            RunFileView(FileArea6+ImpoFlag8Text, 0, 0, 0);
            DrawFileTags;
          end;
        end;
      end;
      3: begin
        RunFileTags3(Arg);
      end;
      4: begin
        CallNum := 0;
        findfirst(FileArea6+'*.*', 32, SearchRec(ConfBuf9View));        { Start the directory search. }
        while DosStatus=0 do begin
          if copy(FidoFlag28Text, 1, 8)<>'LISTPACK' then begin
            inc(CallNum);
          end;
          findnext(SearchRec(ConfBuf9View));
        end;
        if CallNum=0 then begin
          ShowErrorMessage('No more files to pack', 1);
        end else begin
          ChangeDirectory(FileArea6);
          if RunExternalProgram('', SetuArea11+' LISTPACK', 0, 1, 1)<>0 then begin
          end;
        end;
      end;
      5: begin
        FileTagsUpdate3(1);
      end;
      6: begin
        FidoArea5 := FileFlag24View;
        FileFlag24View := fexpand(FileArea6);
        FileMgrClearBuffer(1);
        FileFlag24View := FidoArea5;
        LastKey := 0;
      end;
    end;
  until LastKey=27;
  LastKey := 0;
end;
{ Run file tags. }
procedure RunFileTags5(Arg: byte);
var
  Val29: byte;
  Val30: byte absolute Val29;
  Buf222: array[1..3] of byte;
  Val31: byte absolute Buf222;
  Idx8: integer absolute Buf222;
  Buf223: array[1..2] of byte;
  Idx9: integer absolute Buf223;
  { Window for Magic list. }
  function ShowFileTagsList(var Temp2: openstring): byte;
  var
    Buf224: array[1..261] of byte;
    Buf225: array[1..2] of TStr12 absolute Buf224;
    Val32: byte absolute Buf224;
    Val33: byte;
    Val34: byte absolute Val33;
  begin
    ShowFileTagsList := 0;
    fillchar(Val32, 260, 0);
    Val34 := 0;
    if TermUtilAssignFile('MAGIC.TXT')<>0 then begin
      {$I+}while (Val34<20) and ((byte(eof(PhonStream)))=0) do begin{$I-}
        {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
        if (ImpoFlag8<>0) and (ImpoFlag9<>37) then begin
          inc(Val34);
          Buf225[Val34] := copy(WordAt(ImpoFlag8Text, 1), 1, 12);
        end;
      end;
      {$I+}close(PhonStream); {$I-}
      OpenWindow(CentreCol + 20, 3, CentreCol + 35, Val34 + 4, ConfFlag30, UserFlag9, 1, 0, HostFlag27, ' Magic list ');
      WriteColourAt(3, Val34 + 1, ConfFlag30, '´ E Edit Ã');
      ColourRect(4, Val34 + 1, 11, Val34 + 1, HostFlag27);
      UserFlag50 := UserFlag9;
      for CallNum := 1 to Val34 do begin
        WriteAt(2, CallNumValue, Buf225[CallNum]);
      end;
      ProtFlag40 := 1;
      ConfFlag3 := 1;
      ConfNumCount := 6619205;
      LastKey := PickItem(1, Val34, ProtFlag40, ConfFlag31, 1, 14, 0);
      if LastKey=13 then begin
        ShowFileTagsList := 1;
        Temp2 := Buf225[ProtFlag40];
      end else begin
        if (LastKey=69) or (LastKey=101) then begin
          ReportDialogsEditor(UtilFlag13View+'MAGIC.TXT');
        end;
      end;
      LastKey := 0;
      CloseWindow;
    end else begin
      if ConfirmChoice('Create MAGIC.TXT in utility path', 0, 1)<>0 then begin
        ReportDialogsEditor(UtilFlag13View+'MAGIC.TXT');
      end;
    end;
  end;
  { Run file tags. }
  procedure RunFileTags6;
  var
    Buf226: array[1..2] of byte;
    Idx10: integer absolute Buf226;
    Buf197: array[1..2] of byte;
    Idx: integer absolute Buf197;
    { Tag menu settings and help. }
    procedure FileTagsFindFileEntry(var TCharArray1; var Idx3);
    var
      Buf227: array[1..16] of byte;
      Temp9: TByteArray16 absolute Buf227;
    begin
      Temp9 := TByteArray16(TCharArray1);
      TByteArray16(TCharArray1) := TByteArray16(Idx3);
      TByteArray16(Idx3) := Temp9;
    end;
  begin
    for Idx10 := 2 to FileFlag do begin
      for Idx := FileFlag downto Idx10 do begin
        if FileBufBuffer[Idx - 1]>FileBufBuffer[Idx] then begin
          FileTagsFindFileEntry(FileBufBuffer2[Idx], FileBufBuffer2[Idx - 1]);
        end;
      end;
    end;
  end;
begin
  Val30 := EngFlag33;
  EngFlag33 := 0;
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Tag menu ');
  RunWindows4;
  UserFlag50 := ConfFlag30;
  WriteAt(19, 0, chr(UserFlag3));
  WriteAt(34, 0, chr(UserFlag3));
  WriteAt(49, 0, chr(UserFlag3));
  WriteAt(64, 0, chr(UserFlag3));
  for Idx8 := 1 to 23 do begin
    WriteAt(19, Val31, chr(DialFlag4)+'              '+chr(DialFlag4)+'              '+chr(DialFlag4)+'              '+
chr(DialFlag4));
  end;
  WriteAt(19, 24, chr(UserFlag4));
  WriteAt(34, 24, chr(UserFlag4));
  WriteAt(49, 24, chr(UserFlag4));
  WriteAt(64, 24, chr(UserFlag4));
  WriteColourAt(2, 0, HostFlag27, chr(HelpFlag3)+' Tag options '+chr(HelpFlag2));
  PutCellAttr(2, 0, ConfFlag30);
  PutCellAttr(16, 0, ConfFlag30);
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'A Edit tagfile');
  WriteAt(2, 2, 'C Clear All');
  WriteAt(2, 3, 'D Delete ('+chr(FileFlag15)+')');
  WriteAt(2, 4, 'L Load tagfile');
  WriteAt(2, 5, 'S Save tagfile');
  WriteAt(2, 6, 'E Edit entry');
  WriteAt(2, 7, 'I Import dir');
  WriteAt(2, 8, 'F Filelists');
  WriteAt(2, 10, 'M Magic G GenTag');
  WriteAt(2, 11, 'B Sort  U Untag');
  ColourRect(2, 1, 2, 11, FileFlag14);
  ColourRect(10, 10, 10, 11, FileFlag14);
  WriteAt(2, 12, 'Del Remove entry');
  ColourRect(2, 12, 4, 12, FileFlag14);
  WriteAt(2, 15, 'Space');
  ColourRect(2, 15, 6, 15, FileFlag14);
  WriteAt(2, 17, 'Return');
  ColourRect(2, 17, 7, 17, FileFlag14);
  if Arg<>0 then begin
    WriteAt(2, 14, chr(FileFlag15)+'=Request');
    PutCellAttr(2, 14, FileFlag14);
    WriteAt(2, 16, 'Toggle request');
    WriteAt(2, 18, 'Accept request');
    WriteAt(2, 19, '+-* Toggle All');
    ColourRect(2, 19, 4, 19, FileFlag14);
    WriteAt(2, 20, 'Esc to abort');
  end else begin
    WriteAt(2, 14, chr(FileFlag15)+'=Sent');
    ColourRect(2, 14, 2, 14, FileFlag14);
    WriteAt(2, 16, 'Send name+Space');
    WriteAt(2, 18, 'Send name+Return');
    WriteAt(2, 19, '+ Tag+13 - Tag+32');
    PutCellAttr(2, 19, FileFlag14);
    PutCellAttr(11, 19, FileFlag14);
    WriteAt(2, 20, 'Esc to exit');
  end;
  ColourRect(2, 20, 4, 20, FileFlag14);
  WriteAt(2, 21, 'Tagged files');
  WriteAt(2, 22, 'Tagged from:');
  DrawFileTags;
  ScanWinPick2;
  repeat
    if FidoFlag27<>0 then begin
      Idx8 := ((FileFlag2Index - 21) div 15) * 23;
      Idx8 := Slot143[Idx8 + FilePosn].v;
      if (Idx8=0) or (Idx8>PhonPosn) then begin
        ImpoFlag8 := 0;
      end else begin
        ImpoFlag8Text := copy(PText255At2(DialTotalBuffer[Idx8])^.v, 1, 16);
      end;
      WriteColourAt(2, 23, SetuFlag10, PadRight(ImpoFlag8Text, 16));
    end;
    for Idx8 := 0 to 11 do begin
      PutCellAttr(FileFlag2Index + Idx8, FilePosnValue, ConfFlag31);
    end;
    MoveCursor(FileFlag2, FilePosnValue);
    LastKey := GetWinPick10(ReadKeyCode);
    SetHelpTopic('FILETAGG.HLP', '^hTag menu^n');                       { Select help for this screen. }
    for Idx8 := 0 to 11 do begin
      PutCellAttr(FileFlag2Index + Idx8, FilePosnValue, SetuFlag10);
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
          FileFlag2Index := 21;
        end else begin
          FilePosn := 1;
        end;
      end;
      335: begin
        if FilePosn=23 then begin
          FileFlag2Index := 66;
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
        dec(FileFlag2Index, 15);
        if FileFlag2Index<21 then begin
          FileFlag2Index := 66;
        end;
      end;
      333: begin
        inc(FileFlag2Index, 15);
        if FileFlag2Index>66 then begin
          FileFlag2Index := 21;
        end;
      end;
      13, 32: begin
        if (Arg=0) or (LastKey=32) then begin
          Idx8 := ((FileFlag2Index - 21) div 15) * 23;
          if (Slot141[Idx8 + FilePosn].v)<>0 then begin
            if Arg=0 then begin
              if LastKey=13 then begin
                UpperTermEngDial(FileBufBuffer[Idx8 + FilePosn]+#13, 0);
              end else begin
                UpperTermEngDial(FileBufBuffer[Idx8 + FilePosn]+' ', 0);
              end;
              Slot113[Idx8 + FilePosn].v := 1;
            end else begin
              Slot113[Idx8 + FilePosn].v := byte((Slot113[Idx8 + FilePosn].v)=0);
            end;
            UserFlag50 := FileFlag14;
            if (Slot113[Idx8 + FilePosn].v)<>0 then begin
              WriteAt(FileFlag2Index - 1, FilePosnValue, chr(FileFlag15));
            end else begin
              WriteAt(FileFlag2Index - 1, FilePosnValue, ' ');
            end;
          end;
          if FileFlag16<>0 then begin
            inc(FilePosn);
            if FilePosn>23 then begin
              FilePosn := 1;
              inc(FileFlag2Index, 15);
              if FileFlag2Index>66 then begin
                FileFlag2Index := 21;
              end;
            end;
          end;
        end;
      end;
      85: begin
        Idx8 := ((FileFlag2Index - 21) div 15) * 23;
        Slot113[Idx8 + FilePosn].v := 0;
        UserFlag50 := FileFlag14;
        WriteAt(FileFlag2Index - 1, FilePosnValue, ' ');
      end;
      67: begin
        FileFlag := 0;
        fillchar(FileFlag, 1477, 0);
        DrawFileTags;
      end;
      42, 43, 45: begin
        if Arg<>0 then begin
          case LastKey of
            42: begin
              for Idx8 := 1 to FileFlag do begin
                Slot113[Idx8].v := byte(Slot113[Idx8].v=0);
              end;
            end;
            43: begin
              for Idx8 := 1 to FileFlag do begin
                Slot113[Idx8].v := 1;
              end;
            end;
            45: begin
              for Idx8 := 1 to FileFlag do begin
                Slot113[Idx8].v := 0;
              end;
            end;
          end;
          DrawFileTags;
        end else begin
          if LastKey<>42 then begin
            ShowTermUtil('  ');
            for Idx8 := 1 to FileFlag do begin
              WriteAt(3, 2, NumberField(Idx8, 2));
              if LastKey=43 then begin
                UpperTermEngDial(FileBufBuffer[Idx8]+#13, 0);
              end else begin
                UpperTermEngDial(FileBufBuffer[Idx8]+' ', 0);
              end;
              Slot113[Idx8].v := 1;
              WaitTicks(10);
              if KeyReady<>0 then begin
                Idx8 := FileFlag;
              end;
            end;
            CloseWindow;
            DrawFileTags;
            ScanWinPick2;
          end;
        end;
      end;
      66: begin
        RunFileTags6;
        DrawFileTags;
      end;
      68: begin
        for Idx8 := 92 downto 1 do begin
          if Slot113[Idx8].v<>0 then begin
            for Idx9 := Idx8 to 91 do begin
              FileBufBuffer2[Idx9] := FileBufBuffer2[Idx9 + 1];
            end;
            fillchar(FileFlag3, 16, 0);
            dec(FileFlag);
          end;
        end;
        if FilePosn=1 then begin
          FileFlag2Index := 21;
        end else begin
          FilePosn := 1;
        end;
        DrawFileTags;
      end;
      69: begin
        Idx8 := ((FileFlag2Index - 21) div 15) * 23;
        if (Idx8 + FilePosn)>FileFlag then begin
          if ShowTermUtil3(FileBufBuffer2[FileFlag + 1], 'Edit entry', 1)<>0 then begin
            inc(FileFlag);
            Slot113[FileFlag].v := Arg;
          end;
        end else begin
          if ShowTermUtil3(FileBufBuffer2[Idx8 + FilePosn], 'Edit entry', 1)<>0 then begin
          end;
          Slot113[Idx8 + FilePosn].v := Arg;
        end;
        DrawFileTags;
      end;
      77: begin
        if FileFlag>=92 then begin
          ShowErrorMessage('Menu is full', 1);
        end else begin
          if ShowFileTagsList(Slot142[FileFlag + 1].v)<>0 then begin
            inc(FileFlag);
            Slot113[FileFlag].v := Arg;
          end;
          DrawFileTags;
        end;
      end;
      83: begin
        if (KeysPosn>0) and ((POctetAt210(DialTotalBuffer[KeysPosn])^.v)<>0) then begin
          ImpoFlag8Text := PhonArea2+PText255At210(DialTotalBuffer[KeysPosn])^.v+'.NOT';
        end else begin
          ImpoFlag8Text := UtilFlag13View+'TERMINAT.TAG';
        end;
        if ShowTermUtil3(ImpoFlag8Text, ' Tag filename ', 0)<>0 then begin
          assign(PhonStream, ImpoFlag8Text);
          reset(PhonStream);
          FidoNum3 := ioresult;
          FileFlag32 := 0;
          if FidoNum3<>0 then begin
            rewrite(PhonStream);
            FidoNum3 := ioresult;
          end else begin
            FidoNum3 := 99;
            FileFlag32 := ShowDialogs2('File exists, select action', 'Append', 'Overwrite', 'Cancel', 3, 1);
            if FileFlag32<3 then begin
              if FileFlag32=1 then begin
                append(PhonStream);
              end else begin
                rewrite(PhonStream);
              end;
              FidoNum3 := ioresult;
            end;
          end;
          if FidoNum3=0 then begin
            for Idx8 := 1 to FileFlag do begin
              {$I+}writeln(PhonStream, FileBufBuffer[Idx8]); {$I-}
            end;
            {$I+}close(PhonStream); {$I-}
          end else begin
            if FidoNum3<>99 then begin
              ShowErrorMessage('Could not write tagfile', 1);
            end;
          end;
        end;
      end;
      286, 65: begin
        if (KeysPosn>0) and ((POctetAt210(DialTotalBuffer[KeysPosn])^.v)<>0) then begin
          ImpoFlag8Text := PhonArea2+PText255At210(DialTotalBuffer[KeysPosn])^.v+'.NOT';
        end else begin
          ImpoFlag8Text := UtilFlag13View+'TERMINAT.TAG';
        end;
        if (ShowTermUtil3(ImpoFlag8Text, ' Tag filename ', 0)<>0) and (ReportDialogsEditor(ImpoFlag8Text)<>0) then begin
          DrawFileTags;
        end;
      end;
      76: begin
        if (KeysPosn>0) and ((POctetAt210(DialTotalBuffer[KeysPosn])^.v)<>0) then begin
          ImpoFlag8Text := PhonArea2+PText255At210(DialTotalBuffer[KeysPosn])^.v+'.NOT';
        end else begin
          ImpoFlag8Text := UtilFlag13View+'TERMINAT.TAG';
        end;
        if ShowTermUtil3(ImpoFlag8Text, ' Tag filename ', 0)<>0 then begin
          assign(PhonStream, ImpoFlag8Text);
          reset(PhonStream);
          if ioresult=0 then begin
            {$I+}while ((byte(eof(PhonStream)))=0) and (FileFlag<92) do begin{$I-}
              {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
              if (ImpoFlag8<>0) and (ImpoFlag9>32) and (not (ImpoFlag9 in [37, 59])) then begin
                inc(FileFlag);
                Idx8 := 1;
                while (ImpoFlag8Buffer[Idx8]<>32) and (Slot141[FileFlag].v<12) and (ImpoFlag8>=Idx8) do begin
                  Slot142[FileFlag].v := FileBufBuffer[FileFlag]+chr(ImpoFlag8Buffer[Idx8]);
                  inc(Idx8);
                end;
              end;
            end;
            {$I+}close(PhonStream); {$I-}
            DrawFileTags;
          end else begin
            ShowErrorMessage('Could not read tagfile', 1);
          end;
        end;
      end;
      339: begin
        if FileFlag>0 then begin
          Idx8 := (((FileFlag2Index - 21) div 15) * 23) + FilePosn;
          if Slot141[Idx8].v<>0 then begin
            for Idx9 := Idx8 to FileFlag - 1 do begin
              FileBufBuffer2[Idx9] := FileBufBuffer2[Idx9 + 1];
            end;
            Slot141[FileFlag].v := 0;
            Slot113[FileFlag].v := 0;
            Slot143[FileFlag].v := 0;
            dec(FileFlag);
            DrawFileTags;
          end;
        end;
      end;
      73: begin
        ImpoFlag8Text := FileFlag17View+'*.*';
        UserFlag := 1;
        Idx9 := ShowTermUtil2(ImpoFlag8Text, 'Enter path+filename, wildcards allowed (*,?)', 70, ConfBuf2View);
        UserFlag := 0;
        if Idx9<>27 then begin
          if (ImpoFlag8=0) or (ImpoFlag8Buffer[ImpoFlag8] in [58, 92]) then begin
            ImpoFlag8Text := ImpoFlag8Text+'*.*';
          end;
          findfirst(ImpoFlag8Text, 32, SearchRec(ConfBuf9View));        { Start the directory search. }
          if DosStatus=0 then begin
            while (DosStatus=0) and (FileFlag<92) do begin
              inc(FileFlag);
              Slot142[FileFlag].v := FidoFlag28Text;
              Slot113[FileFlag].v := 0;
              findnext(SearchRec(ConfBuf9View));
            end;
          end else begin
            ShowErrorMessage(FormatDialogsError(DosStatus), 1);
          end;
          DrawFileTags;
        end;
      end;
      71: begin
        UserFlag := 1;
        Idx9 := ShowTermUtil2(FileArea4, 'Tagfile generator', 40, ConfBuf2View-ConfBuf3View);
        UserFlag := 0;
        if Idx9=13 then begin
          RunExternalProgram(FileArea4, '', 1, 0, 1);
        end;
      end;
      70: begin
        FileTagsUpdate(Arg);
      end;
    end;
  until (LastKey=27) or (LastKey=301) or ((Arg<>0) and (LastKey=13));
  CloseWindow;
  RunWindows3;
  EngFlag33 := Val30;
end;
end.
