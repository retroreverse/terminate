{ File tagging. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit FileTags;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure ShowFileTagsScreen;
procedure RunFileTags5(Arg: byte);
implementation
uses HostMode, TermHelp, Dialogs, TermUI, TermUtil, WinPick, KeyInput, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil,
  OpCrt;
type
  TBlock13=record case byte of 0: (f: byte); 1: (x: array[1..13] of byte) end;
  TBlock14=record case byte of 0: (f: byte); 1: (x: array[1..14] of byte) end;
  TBlock142=record case byte of 0: (f: boolean); 1: (x: array[1..14] of byte) end;
  TBlock143=record case byte of 0: (f: TStr12); 1: (x: array[1..14] of byte) end;
  TBlock17=record case byte of 0: (f: byte); 1: (x: array[1..17] of byte) end;
  TBlock172=record case byte of 0: (f: boolean); 1: (x: array[1..17] of byte) end;
  TBlock173=record case byte of 0: (f: TStr12); 1: (x: array[1..17] of byte) end;
  TBlock47=record case byte of 0: (f: byte); 1: (x: array[1..47] of byte) end;
  TBlock82=record case byte of 0: (f: byte); 1: (x: array[1..82] of byte) end;
  TBlock822=record case byte of 0: (f: boolean); 1: (x: array[1..82] of byte) end;
  TBlock823=record case byte of 0: (f: TStr80); 1: (x: array[1..82] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Buf2: array[1..792] of TBlock82);
    1: (Buf3: array[1..792] of TBlock822);
    2: (Filler: array[1..1] of byte; Buf4: array[1..792] of TBlock82);
    3: (Filler2: array[1..1] of byte; Buf5: array[1..792] of TBlock823);
    4: (Filler3: array[1..1] of byte; Temp: string);
    5: (Filler4: array[1..210] of byte; Temp2: string);
    6: (Filler5: array[1..210] of byte; Val: byte) end;
  TVariantFieldRec=record case word of 0: (Temp3: TByteArray1020);
    1: (Buf6: array[1..1020] of byte);
    2: (Buf7: array[1..60] of TBlock17);
    3: (Buf8: array[1..60] of TBlock173);
    4: (Filler6: array[1..14] of byte; Buf9: array[1..59] of TBlock17);
    5: (Filler7: array[1..15] of byte; Buf10: array[1..59] of TBlock17) end;
  TVariantFieldRec2=record case word of 0: (Val2: byte);
    1: (Buf11: array[1..16] of byte);
    2: (Filler8: array[1..1] of byte; Val3: byte);
    3: (Filler9: array[1..1] of byte; Buf12: array[0..14] of byte) end;
  POctet=^byte;
  PString=^string;
  PDataView=^TDataView;
var
  FileBufBuffer: array[0..4679] of TBlock14 absolute FileBuf;
  FileBuf2Buffer: array[0..4679] of TBlock14 absolute FileBuf2;
  FileBuf2Buffer2: array[0..4679] of TBlock142 absolute FileBuf2;
  FileBufBuffer2: array[0..4679] of TBlock143 absolute FileBuf;
  FileBufBuffer3: array[0..4679] of TByteArray14 absolute FileBuf;
  FileFlag15Buffer: array[0..65519] of byte absolute FileFlag15;
  FileFlag16Buffer: array[0..65519] of byte absolute FileFlag16;
  FileFlag15Buffer2: array[0..65519] of char absolute FileFlag15;
  ConfBuf8Buffer: array[0..1393] of TBlock47 absolute ConfBuf8;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  InfoFlagValue: byte absolute InfoFlag;
  HelpFlagValue: byte absolute HelpFlag;
  ConfFlag2Value: byte absolute ConfFlag2;
  FileBuf2Value: byte absolute FileBuf2;
  FileBuf3Value: byte absolute FileBuf3;
  FileNum4Value: byte absolute FileNum4;
  FileNum5Value: byte absolute FileNum5;
  UtilBuf6Value: byte absolute UtilBuf6;
  UINum16Value: byte absolute UINum16;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  FileFlag8Value: byte absolute FileFlag8;
  InfoFlag6Value: byte absolute InfoFlag6;
  HelpFlag2Value: byte absolute HelpFlag2;
  HelpFlag3Value: byte absolute HelpFlag3;
  MainFlag9Value: byte absolute MainFlag9;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoFlag36Value: byte absolute InfoFlag36;
  FileBuf11Value: byte absolute FileBuf11;
  HelpBuf8Value: byte absolute HelpBuf8;
  ConfNum7Value: byte absolute ConfNum7;
  ConfNum8Value: byte absolute ConfNum8;
  ConfFlag48Value: byte absolute ConfFlag48;
  ConfFlag49Value: byte absolute ConfFlag49;
  StarFlag16Value: byte absolute StarFlag16;
  StarFlag17Value: byte absolute StarFlag17;
  InfoFlag169Value: byte absolute InfoFlag169;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag43Value: byte absolute UIFlag43;
  FileFlag16Value: byte absolute FileFlag16;
  FileBuf14Value: byte absolute FileBuf14;
  FidoBuf11Value: byte absolute FidoBuf11;
  KeysFlag21Value: byte absolute KeysFlag21;
  DialFlag38Value: byte absolute DialFlag38;
  DialFlag39Value: byte absolute DialFlag39;
  ConfFlag52Value: byte absolute ConfFlag52;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag3Ch: char absolute ConfFlag3;
  ConfFlag4Ch: char absolute ConfFlag4;
  SetuFlag17Ch: char absolute SetuFlag17;
  AllCharsView: TSB absolute AllChars;
  LastKeyIndex: integer absolute LastKey;
  FileNum4Index: integer absolute FileNum4;
  FileNum5Index: integer absolute FileNum5;
  ConfNum2Index: integer absolute ConfNum2;
  ConfNum3Index: integer absolute ConfNum3;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UINum17Index: integer absolute UINum17;
  FidoNum7Index: integer absolute FidoNum7;
  DosStatus: integer absolute DosError;                           { DOS result code }
  HostNum2Count: longint absolute HostNum2;
  InfoFlag169Flag: boolean absolute InfoFlag169;
  SetuFlag29Text: string absolute SetuFlag29;
  InfoBuf64Text: string absolute InfoBuf64;
  InfoFlag71Text: string absolute InfoFlag71;
  FidoBuf11View2: TStr79 absolute FidoBuf11;
  FileBuf11Text: string absolute FileBuf11;
  UserBuf36Text: string absolute UserBuf36;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  FidoBuf11Text: string absolute FidoBuf11;
  FidoFlag14Text: string absolute FidoFlag14;
  DialBuf39File: text absolute DialBuf39;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
{$F+}
procedure DrawFileTags; forward;
procedure RunFileTags3(Arg: byte); forward;
{ Display the text with its screen attribute. }
procedure DrawFileTags;
begin
  MainFlag18Value := ConfFlag36Value;
  WriteAt(15, 22, NumberField(FileBuf2Value, 3));
  for ConfNum7Index := 1 to 23 do
  begin
    MainFlag18Value := ConfFlag36Value;
    WriteAt(21, ConfNum7Value, PadRight(PString(@FileBufBuffer[(ConfNum7Index + 0)].f)^, 12));
    WriteAt(36, ConfNum7Value, PadRight(PString(@FileBufBuffer[(ConfNum7Index + 23)].f)^, 12));
    WriteAt(51, ConfNum7Value, PadRight(PString(@FileBufBuffer[(ConfNum7Index + 46)].f)^, 12));
    WriteAt(66, ConfNum7Value, PadRight(PString(@FileBufBuffer[(ConfNum7Index + 69)].f)^, 12));
    if (FileBuf2Buffer[(ConfNum7Index + 0)].f<>0) then
      WriteColourAt(20, ConfNum7Value, ConfFlag37Value, SetuFlag17Ch)
    else
      WriteColourAt(20, ConfNum7Value, ConfFlag35Value, ' ');
    if (FileBuf2Buffer[(ConfNum7Index + 23)].f<>0) then
      WriteColourAt(35, ConfNum7Value, ConfFlag37Value, SetuFlag17Ch)
    else
      WriteColourAt(35, ConfNum7Value, ConfFlag35Value, ' ');
    if (FileBuf2Buffer[(ConfNum7Index + 46)].f<>0) then
      WriteColourAt(50, ConfNum7Value, ConfFlag37Value, SetuFlag17Ch)
    else
      WriteColourAt(50, ConfNum7Value, ConfFlag35Value, ' ');
    if (FileBuf2Buffer[(ConfNum7Index + 69)].f<>0) then
      WriteColourAt(65, ConfNum7Value, ConfFlag37Value, SetuFlag17Ch)
    else
      WriteColourAt(65, ConfNum7Value, ConfFlag35Value, ' ');
  end;
end;
{ Run file tags. }
procedure RunFileTags3(Arg: byte);
var Buf13: array[1..22] of byte;
  Val4: byte absolute Buf13;
  Temp4: string absolute Buf13;
  Val5: byte;
  Idx: integer;
  Num7: word absolute Idx;
  Addr: pointer;
  { Run file tags. }
  procedure RunFileTags2(Temp5: byte);
  var Val6: byte;
    Idx2: integer;
    Val7: byte absolute Idx2;
    Idx3: integer;
    { Write the text in the active window. }
    procedure DrawFileTags2(RA: integer; Idx4: integer);
    var bRA: byte absolute RA;
    begin
      if (PDataView(Addr)^.Buf2[Idx4].f<>0) then
        MainFlag18Value := ConfFlag36Value
      else
        MainFlag18Value := ConfFlag35Value;
      WriteAt(1, bRA, PadRight(PString(@PDataView(Addr)^.Buf4[Idx4].f)^, 80));
    end;
    { Process file tags. }
    procedure ProcessFileTags;
    begin
      MainFlag18Value := ConfFlag35Value;
      if (Idx3<1) then
        Idx3 := 1
      else
      begin
        if (longint(Idx3)>Num7) then
          Idx3 := Idx;
      end;
      if (Idx2>Idx3) then
        Idx2 := Idx3
      else
      begin
        if (Val6<Idx2) then
          Idx2 := Val6;
      end;
      if (Idx2<1) then
        Idx2 := 1;
      for ConfNum7Word := 1 to Val6 do
      begin
        if (Num7>=(longint((Idx3 - Idx2)) + ConfNum7Word)) then
          DrawFileTags2(ConfNum7Index, integer((longint((Idx3 - Idx2)) + ConfNum7Word)))
        else
          ProcessWindows2(1, (ConfNum7Index + 1), 80, ConfNum7Value, ConfFlag35Value, 32);
      end;
    end;
    { Run file tags. }
    procedure RunFileTags(RA: integer; Idx4: integer);
    var Idx5: integer;
      Idx6: integer;
      Idx7: integer;
      Idx8: integer;
      { Fold the text to upper case. }
      procedure UpperFileTags(SA: integer; Idx9: integer);
      begin
        FileFlag15Text := PString(@PDataView(Addr)^.Buf4[SA].f)^;
        PDataView(Addr)^.Buf5[SA].f := PString(@PDataView(Addr)^.Buf4[Idx9].f)^;
        PDataView(Addr)^.Buf5[Idx9].f := FileFlag15Text;
      end;
    begin
      Idx5 := ((Idx4 - RA) div 2);
      Idx4 := ((Idx4 - RA) + 1);
      while (Idx5>0) do
      begin
        for Idx6 := (Idx5 + 1) to Idx4 do
        begin
          Idx7 := (Idx6 - Idx5);
          while (Idx7>0) do
          begin
            Idx8 := (Idx7 + Idx5);
            if (UpperString(WordAt(PString(@PDataView(Addr)^.Buf4[((Idx7 + RA) - 1)].f)^, 1))<=UpperString(WordAt(PString(
  @PDataView(
  Addr)^.Buf4[((Idx8 + RA) - 1)].f)^, 1))) then
              Idx7 := 0
            else
            begin
              UpperFileTags(((Idx7 + RA) - 1), ((Idx8 + RA) - 1));
              Idx7 := (Idx7 - Idx5);
            end;
          end;
        end;
        Idx5 := (Idx5 div 2);
      end;
    end;
    { T   Filelist settings and help. }
    procedure FileTagsAllocBufferFiles;
    begin
      if (longint(Idx3)<Num7) then
      begin
        if (Val6>Idx2) then
        begin
          inc(Idx2);
          inc(Idx3);
        end
        else
        begin
          DispatchWindows(1, 1, 1, 80, Val6, 1, ConfFlag35Value);
          inc(Idx3);
          DrawFileTags2(Idx2, Idx3);
        end;
      end;
    end;
  begin
    if ((Num7>1) and (ConfirmChoice('Sort list', 0, 1)<>0)) then
    begin
      ShowTermUtil('Sorting');
      StartClock(6);
      RunFileTags(1, Idx);
      CloseWindow;
    end;
    Val6 := (ScreenRowsValue - 1);
    Idx2 := 1;
    Idx3 := 1;
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), ScreenRowsValue, ConfFlag33Value, ConfFlag35Value, 0, 0,
  ConfFlag34Value, '');
    WriteColourAt(1, ScreenRowsValue, HelpFlag3Value, PadRight(
  ' Space to choose,  Esc to Exit, +-* Tag.All, Total found: '+LongStr(Num7),
  80));
    ProcessFileTags;
    repeat
      MainFlag18Value := ConfFlag35Value;
      ColourRect(1, Val7, length(WordAt(PString(@PDataView(Addr)^.Buf4[Idx3].f)^, 1)), Val7, ConfFlag39Value);
      MoveCursor(1, Val7);
      LastKeyIndex := ReadKeyCode;
      SetHelpTopic('FILETAGG.HLP', '^hT   Filelist^n');                 { Select help for this screen. }
      DrawFileTags2(Idx2, Idx3);
      if (LastKeyIndex<>27) then
      begin
        case LastKeyIndex of
          315:
            ShowContextHelp;
          328:
          begin
            if (Idx2>1) then
            begin
              dec(Idx2);
              dec(Idx3);
            end
            else
            begin
              if (Idx3>1) then
              begin
                DispatchWindows(2, 1, 1, 80, Val6, 1, ConfFlag35Value);
                dec(Idx3);
                DrawFileTags2(Idx2, Idx3);
              end;
            end;
          end;
          336:
            FileTagsAllocBufferFiles;
          327:
          begin
            if (Idx3>1) then
            begin
              Idx2 := 1;
              Idx3 := 1;
              ProcessFileTags;
            end;
          end;
          335:
          begin
            if (longint(Idx3)<Num7) then
            begin
              if (Val6<Num7) then
                Idx2 := Val6
              else
                Idx2 := Idx;
              Idx3 := Idx;
              ProcessFileTags;
            end;
          end;
          329:
          begin
            if (Idx3>1) then
            begin
              dec(Idx3, Val6);
              Idx2 := 1;
              ProcessFileTags;
            end;
          end;
          337:
          begin
            if (longint(Idx3)<Num7) then
            begin
              Idx2 := Val6;
              inc(Idx3, Val6);
              ProcessFileTags;
            end;
          end;
          43:
          begin
            if (Num7>0) then
            begin
              for ConfNum7Word := 1 to Num7 do
                PDataView(Addr)^.Buf2[ConfNum7Index].f := 1;
              ProcessFileTags;
            end;
          end;
          45:
          begin
            if (Num7>0) then
            begin
              for ConfNum7Word := 1 to Num7 do
                PDataView(Addr)^.Buf2[ConfNum7Index].f := 0;
              ProcessFileTags;
            end;
          end;
          42:
          begin
            if (Num7>0) then
            begin
              for ConfNum7Word := 1 to Num7 do
                PDataView(Addr)^.Buf3[ConfNum7Index].f := (PDataView(Addr)^.Buf2[ConfNum7Index].f=0);
              ProcessFileTags;
            end;
          end;
          13, 32:
          begin
            PDataView(Addr)^.Buf3[Idx3].f := (PDataView(Addr)^.Buf2[Idx3].f=0);
            DrawFileTags2(Idx2, Idx3);
            if (InfoFlag36Value<>0) then
              FileTagsAllocBufferFiles;
          end;
        end;
      end;
    until ((LastKeyIndex=27) or (LastKeyIndex=301));
    if (Temp5<>0) then
      FileFlag15Text := UserBuf36Text
    else
      FileFlag15Text := PString(@ConfBuf8Buffer[DialFlag39Value].f)^;
    InfoFlag169Flag := TermUtilAssignFile2(FileFlag15Text+'FILES.BBS', 1);
    for ConfNum7Word := 1 to Num7 do
    begin
      if (PDataView(Addr)^.Buf2[ConfNum7Index].f<>0) then
      begin
        inc(FileBuf2Value);
        if (InfoFlag169Value<>0) then
          writeln(DialBuf39File, PString(@PDataView(Addr)^.Buf4[ConfNum7Index].f)^);
        StrUtilCopyText(FileBufBuffer2[FileBuf2Value].f, WordAt(PString(@PDataView(Addr)^.Buf4[ConfNum7Index].f)^, 1),
  12);
        if (Temp5<>0) then
          FileBuf2Buffer[FileBuf2Value].f := 1
        else
          FileBuf2Buffer[FileBuf2Value].f := 0;
      end;
      if (FileBuf2Value=92) then
        ConfNum7Index := Idx;
    end;
    if (InfoFlag169Value<>0) then
      close(DialBuf39File);
    if (FileBuf2Value=92) then
      ShowErrorMessage('Menu is full', 1);
    CloseWindow;
  end;
begin
  if (maxavail<50000) then
    ShowErrorMessage('Need more memory', 1)
  else
  begin
    if ShowTermUtil3(FileBuf11Value, ' Filelist directory or filename, wildcards allowed (*,?)', 0) then
    begin
      FidoBuf11View2 := FileBuf11Text;
      if RunTermUI5(FidoBuf11Value, 80, 1, 1) then
      begin
        Val4 := 0;
        HelpFlagValue := 1;
        ConfNum8Index := ShowTermUtil2(Val4, 'Keyword or wildcard', 21, AllCharsView);
        HelpFlagValue := 0;
        if ((ConfNum8Index<>27) and (word(ConfNum8Index)<>65535)) then
        begin
          getmem(Addr, 41000);                                          { Allocate the work area. }
          fillchar(POctet(Addr)^, 41000, 0);
          if ((pos('*', Temp4)=0) and (pos('?', Temp4)=0)) then
            Val5 := 0
          else
            Val5 := 1;
          HostNum2Count := 0;
          Idx := 0;
          assign(DialBuf39File, FidoBuf11Text);
          {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
          reset(DialBuf39File);
          if (ioresult=0) then
          begin
            OpenWindow((CentreColValue - 39), 4, (CentreColValue + 40), 10, HelpFlag2Value, HelpFlag2Value, 3, 0,
  HelpFlag3Value, ' Searching list, any key to stop ');
            MainFlag18Value := HelpFlag2Value;
            for ConfNum7Index := 1 to 5 do
              WriteAt(11, ConfNum7Value, '³');
            WriteAt(11, 0, 'Ñ');
            WriteAt(11, 6, 'Ï');
            WriteAt(2, 1, 'Filelist');
            if (Val5<>0) then
              WriteAt(2, 2, 'Wildcard')
            else
              WriteAt(2, 2, 'Keyword');
            WriteAt(2, 3, 'Lines');
            WriteAt(2, 4, 'Found');
            WriteAt(2, 5, 'Last');
            MainFlag18Value := HelpFlag3Value;
            WriteAt(13, 1, FileBuf11Text);
            WriteAt(13, 2, Temp4);
            InfoFlag169Value := 0;
{$I+}            while ((not eof(DialBuf39File)) and ((InfoFlag169Value=0) and (Num7<500))) do{$I-}
            begin
              inc(HostNum2Count, 1);
              if ((HostNum2Count mod 500)=0) then
              begin
                WriteAt(13, 3, LongStr(HostNum2Count));
                WriteAt(13, 4, LongStr(Num7));
                InfoFlag169Value := KeyReady;
              end;
              {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
              if (((WordAt(FileFlag15Text, 1)<>'') and ((Val5<>0) and RunStrUtil2(copy(WordAt(FileFlag15Text, 1), 1, 12),
  Temp4))) or ((
  Val5=0) and (pos(Temp4, UpperString(FileFlag15Text))<>0))) then
              begin
                inc(Idx);
                StrUtilCopyText(PDataView(Addr)^.Buf5[Idx].f, TrimLeft(FileFlag15Text), 80);
                WriteAt(13, 5, PadRight(copy(FileFlag15Text, 1, 64), 64));
              end;
            end;
            {$I+}close(DialBuf39File); {$I-}
            if (Idx=500) then
              ShowErrorMessage('Maximum was reached ('+LongStr(500)+')', 1);
            CloseWindow;
            if (Idx=1) then
            begin
              inc(FileBuf2Value);
              StrUtilCopyText(FileBufBuffer2[FileBuf2Value].f, WordAt(PDataView(Addr)^.Temp, 1), 13);
              FileBuf2Buffer[FileBuf2Value].f := 0;
            end
            else
            begin
              if (Idx<>0) then
                RunFileTags2(Arg)
              else
                ShowErrorMessage('No files was found', 1);
            end;
          end;
          freemem(Addr, 41000);                                         { Return the work area to the heap. }
        end;
      end;
    end;
  end;
  DrawFileTags;
  LastKeyIndex := 0;
end;
{ Save the screen for the dialogue. }
procedure ShowFileTagsScreen;
var Temp6: TVariantFieldRec;
  Val8: byte;
  Idx10: integer;
  Temp7: TVariantFieldRec2;
  Buf14: array[0..1926] of TBlock17 absolute Val8;
  Buf15: array[0..1926] of TBlock17 absolute Idx10;
  Buf16: array[0..1926] of TBlock172 absolute Val8;
begin
  Temp7.Val2 := UINum16Value;
  Idx10 := 1;
  Val8 := 0;
  fillchar(Temp6.Temp3, 1020, 0);
  Temp7.Val3 := (ScreenRowsValue - 1);
  if (Temp7.Val3>60) then
    Temp7.Val3 := 60;
  for ConfNum8Word := 1 to Temp7.Val3 do
  begin
    FileFlag15Value := 0;
    for ConfNum7Word := (DialFlag38Value + 1) to ((ScreenColsValue - DialFlag38Value) - 15) do
      FileFlag15Text := FileFlag15Text+chr(ReadCellChar(ConfNum7Value, ConfNum8Value));
    for ConfNum7Word := 1 to FileFlag15Value do
    begin
      if (FileFlag15Buffer[ConfNum7Index]<32) then
        FileFlag15Buffer[ConfNum7Index] := 0;
    end;
    ConfFlag48Value := pos('.', FileFlag15Text);
    if (ConfFlag48Value<>0) then
    begin
      ConfFlag49Value := ConfFlag48Value;
      while ((not (FileFlag15Buffer[ConfFlag48Value] in [32, 42])) and (ConfFlag48Value>0)) do
        dec(ConfFlag48Value);
      while ((not (FileFlag15Buffer[ConfFlag49Value] in [32, 42])) and (ConfFlag49Value<FileFlag15Value)) do
        inc(ConfFlag49Value);
      FileFlag16Text := copy(FileFlag15Text, (ConfFlag48Value + 1), ((ConfFlag49Value - ConfFlag48Value) - 1));
      if ((pos('.', FileFlag16Text)<10) and ((pos('.', FileFlag16Text)>1) and ((FileFlag16Value<=13) and ((pos(#0,
  FileFlag16Text)=0) and (((FileFlag16Value - pos('.',
  FileFlag16Text))<=4) and (pos('..', FileFlag16Text)=0)))))) then
      begin
        inc(Val8);
        Temp6.Buf8[Val8].f := copy(TrimChars(FileFlag16Text, [32, 42..43, 63]), 1, 12);
        Buf15[Val8].f := ConfNum8Value;
        Temp6.Buf9[Val8].f := ((ConfFlag48Value + 1) + DialFlag38Value);
        Temp6.Buf10[Val8].f := ((ConfFlag49Value - 1) + DialFlag38Value);
      end
      else
      begin
        ConfFlag48Value := pos('.', FileFlag15Text);
        ConfFlag49Value := 1;
        while ((ConfFlag49Value<4) and (FileFlag15Buffer[(ConfFlag48Value + ConfFlag49Value)]<>32)) do
          inc(ConfFlag49Value);
        if (ConfFlag49Value<=4) then
        begin
          ConfFlag49Value := ((ConfFlag48Value + ConfFlag49Value) - 1);
          while ((ConfFlag48Value>0) and (FileFlag15Buffer[(ConfFlag48Value - 1)]=32)) do
            dec(ConfFlag48Value);
          while ((ConfFlag48Value>0) and (FileFlag15Buffer[(ConfFlag48Value - 1)]<>32)) do
            dec(ConfFlag48Value);
          if (ConfFlag48Value=0) then
            ConfFlag48Value := 1;
          FileFlag16Text := copy(FileFlag15Text, ConfFlag48Value, ((ConfFlag49Value - ConfFlag48Value) + 1));
          if (FileFlag16Value<=13) then
          begin
            inc(Val8);
            Temp6.Buf8[Val8].f := TrimChars(FileFlag16Text, [32, 42..43, 63]);
            Buf15[Val8].f := ConfNum8Value;
            Temp6.Buf9[Val8].f := (ConfFlag48Value + DialFlag38Value);
            Temp6.Buf10[Val8].f := (ConfFlag49Value + DialFlag38Value);
          end;
        end;
      end;
    end
    else
    begin
      if ((UIFlag43Value<>32) and (FileFlag15Value<>0)) then
      begin
        FileFlag16Text := PadRight(copy(FileFlag15Text, 1, 9), 9);
        if (FileBuf14Value=32) then
        begin
          ConfFlag48Value := 1;
          while ((ConfFlag48Value<9) and (FileFlag16Buffer[ConfFlag48Value]<>32)) do
            inc(ConfFlag48Value);
          if (pos(#0, FileFlag16Text)=0) then
          begin
            inc(Val8);
            Temp6.Buf8[Val8].f := copy(FileFlag16Text, 1, (ConfFlag48Value - 1));
            Buf15[Val8].f := ConfNum8Value;
            Temp6.Buf9[Val8].f := (DialFlag38Value + 1);
            Temp6.Buf10[Val8].f := ((ConfFlag48Value - 1) + DialFlag38Value);
          end;
        end;
      end;
    end;
  end;
  if (Val8>0) then
  begin
    OpenWindow(1, ScreenRowsValue, ScreenColsValue, ScreenRowsValue, ConfFlag33Value, ConfFlag35Value, 0, 0,
  ConfFlag34Value, '');
    WriteColourAt(1, 1, MainFlag9Value, PadRight(' File tagger: Space Tag/Untag +/- Tag/Untag Tag.All  E Edit',
  ScreenColsValue));
    OpenWindow((ScreenColsValue - 14), 1, ScreenColsValue, (ScreenRowsValue - 1), ConfFlag33Value, ConfFlag35Value, 0, 0,
  ConfFlag34Value, '');
    MainFlag18Value := ConfFlag33Value;
    for ConfNum7Word := 1 to (ScreenRowsValue - 1) do
      WriteAt(1, ConfNum7Value, '³             ³');
    UINum16Value := 0;
    RunWindows4;
    for ConfNum7Word := 1 to Val8 do
    begin
      for ConfNum8Word := 1 to FileBuf2Value do
      begin
        if (PString(@Temp6.Buf7[ConfNum7Index].f)^=PString(@FileBufBuffer[ConfNum8Index].f)^) then
          Buf14[ConfNum7Index].f := 1;
      end;
    end;
    MainFlag18Value := ConfFlag35Value;
    for ConfNum7Word := 1 to Val8 do
    begin
      if (Buf14[ConfNum7Index].f<>0) then
        WriteAt((ScreenColsValue - 12), Buf15[ConfNum7Index].f, PString(@Temp6.Buf7[ConfNum7Index].f)^);
    end;
    repeat
      SetHelpTopic('FILETAGG.HLP', '');                                 { Select help for this screen. }
      for ConfNum7Word := 1 to ((Temp6.Buf10[Idx10].f - Temp6.Buf9[Idx10].f) + 1) do
      begin
        Temp7.Buf12[ConfNum7Index] := ReadCellAttr(((Temp6.Buf9[Idx10].f + ConfNum7Index) - 1), Buf15[Idx10].f);
        PutCellAttr(((Temp6.Buf9[Idx10].f + ConfNum7Index) - 1), Buf15[Idx10].f, ConfFlag39Value);
      end;
      MoveCursor((Temp6.Buf9[Idx10].f + 2), Buf15[Idx10].f);
      MainFlag18Value := ConfFlag37Value;
      WriteAt((ScreenColsValue - 13), Buf15[Idx10].f, #26);
      if (InfoFlagValue<>0) then
        RunMouseDrv;
      while (not GetMouseDrv3) do
        RunTaskEnv2;
      if (KeyReady<>0) then
        LastKeyIndex := ReadKeyCode
      else
        LastKeyIndex := GetMouseDrv2;
      if (word(LastKeyIndex)=60928) then
        LastKeyIndex := 27;
      RunMouseDrv2;
      for ConfNum7Word := 1 to ((Temp6.Buf10[Idx10].f - Temp6.Buf9[Idx10].f) + 1) do
        PutCellAttr(((Temp6.Buf9[Idx10].f + ConfNum7Index) - 1), Buf15[Idx10].f, Temp7.Buf12[ConfNum7Index]);
      MainFlag18Value := ConfFlag35Value;
      WriteAt((ScreenColsValue - 13), Buf15[Idx10].f, ' ');
      case LastKeyIndex of
        315:
          ShowContextHelp;
        328:
        begin
          dec(Idx10);
          if (Idx10<1) then
            Idx10 := Val8;
        end;
        336:
        begin
          inc(Idx10);
          if (Val8<Idx10) then
            Idx10 := 1;
        end;
        327:
          Idx10 := 1;
        335:
          Idx10 := Val8;
        329:
        begin
          dec(Idx10, (word(ScreenRowsValue) div 2));
          if (Idx10<1) then
            Idx10 := 1;
        end;
        337:
        begin
          inc(Idx10, (word(ScreenRowsValue) div 2));
          if (Val8<Idx10) then
            Idx10 := Val8;
        end;
        69, 101:
        begin
          UINum16Value := 1;
          ConfNum8Index := RunWinPick4(3, Buf15[Idx10].f, ConfFlag35Value, ConfFlag36Value, 12, Temp6.Buf8[Idx10].f,
  AllCharsView);
          LastKeyIndex := 0;
          Buf16[Idx10].f := (Temp6.Buf7[Idx10].f<>0);
          UINum16Value := 0;
        end;
        -4352, 13, 32:
        begin
          InfoFlag169Value := 0;
          if (word(LastKeyIndex)=61184) then
          begin
            for ConfNum7Word := 1 to Val8 do
            begin
              if (Buf15[ConfNum7Index].f=FileFlag8Value) then
              begin
                Idx10 := ConfNum7Index;
                InfoFlag169Value := 1;
              end;
            end;
          end
          else
            InfoFlag169Value := 1;
          if (InfoFlag169Value<>0) then
          begin
            Buf16[Idx10].f := (Buf14[Idx10].f=0);
            MainFlag18Value := ConfFlag35Value;
            if (Buf14[Idx10].f<>0) then
              WriteAt((ScreenColsValue - 12), Buf15[Idx10].f, PString(@Temp6.Buf7[Idx10].f)^)
            else
              WriteAt((ScreenColsValue - 12), Buf15[Idx10].f, '            ');
            if ((InfoFlag36Value<>0) and (word(LastKeyIndex)<>61184)) then
            begin
              inc(Idx10);
              if (Val8<Idx10) then
                Idx10 := 1;
            end;
          end;
        end;
        43:
        begin
          for ConfNum7Word := 1 to Val8 do
          begin
            Buf14[ConfNum7Index].f := 1;
            WriteAt((ScreenColsValue - 12), Buf15[ConfNum7Index].f, PString(@Temp6.Buf7[ConfNum7Index].f)^);
          end;
        end;
        45:
        begin
          for ConfNum7Word := 1 to Val8 do
          begin
            Buf14[ConfNum7Index].f := 0;
            WriteAt((ScreenColsValue - 12), Buf15[ConfNum7Index].f, '            ');
          end;
        end;
      end;
    until ((LastKeyIndex=27) or (LastKeyIndex=301));
    for ConfNum7Word := 1 to Val8 do
    begin
      if ((Buf14[ConfNum7Index].f<>0) and (FileBuf2Value<92)) then
      begin
        Temp6.Buf8[ConfNum7Index].f := TrimChars(PString(@Temp6.Buf7[ConfNum7Index].f)^, [32]);
        InfoFlag169Value := 1;
        for ConfNum8Word := 1 to FileBuf2Value do
        begin
          if (UpperString(PString(@Temp6.Buf7[ConfNum7Index].f)^)=UpperString(PString(@FileBufBuffer[ConfNum8Index].f)^))
  then
            InfoFlag169Value := 0;
        end;
        if (InfoFlag169Value<>0) then
        begin
          inc(FileBuf2Value);
          FileBufBuffer2[FileBuf2Value].f := PString(@Temp6.Buf7[ConfNum7Index].f)^;
        end;
      end;
    end;
    CloseWindow;
    CloseWindow;
  end
  else
    ShowErrorMessage('No filenames identified on screen', 1);
  UtilBuf6Value := 0;
  RunTermUtil5(StarFlag16Value, StarFlag17Value);
  UINum16Value := Temp7.Val2;
end;
{ Run file tags. }
procedure RunFileTags5(Arg: byte);
var Val9: byte;
  Idx11: integer;
  Val10: byte absolute Idx11;
  Idx12: integer;
  { Window for Magic list. }
  function ShowFileTagsList(var Temp5: openstring): boolean;
  var Temp8: TByteArray260;
    Val11: byte;
    Buf17: array[1..2519] of TBlock13 absolute Temp8;
    Buf18: array[1..2519] of TStr12 absolute Temp8;
  begin
    ShowFileTagsList := false;
    fillchar(Temp8, 260, 0);
    Val11 := 0;
    if TermUtilAssignFile('MAGIC.TXT') then
    begin
  {$I+}    while ((Val11<20) and (not eof(DialBuf39File))) do{$I-}
      begin
        {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
        if ((FileFlag15Value<>0) and (UIFlag43Value<>37)) then
        begin
          inc(Val11);
          Buf18[Val11] := copy(WordAt(FileFlag15Text, 1), 1, 12);
        end;
      end;
      {$I+}close(DialBuf39File); {$I-}
      OpenWindow((CentreColValue + 20), 3, (CentreColValue + 35), (Val11 + 4), ConfFlag33Value, ConfFlag35Value, 1, 0,
  ConfFlag34Value, ' Magic list ');
      WriteColourAt(3, (Val11 + 1), ConfFlag33Value, '´ E Edit Ã');
      ColourRect(4, (Val11 + 1), 11, (Val11 + 1), ConfFlag34Value);
      MainFlag18Value := ConfFlag35Value;
      for ConfNum7Word := 1 to Val11 do
        WriteAt(2, ConfNum7Value, PString(@Buf17[ConfNum7Index].f)^);
      ConfFlag52Value := 1;
      ConfFlag2Value := 1;
      ConfNum2Index := 69;
      ConfNum3Index := 101;
      LastKeyIndex := PickItem(1, Val11, ConfFlag52Value, ConfFlag39Value, 1, 14, 0);
      if (LastKeyIndex=13) then
      begin
        ShowFileTagsList := true;
        Temp5 := PString(@Buf17[ConfFlag52Value].f)^;
      end
      else
      begin
        if ((LastKeyIndex=69) or (LastKeyIndex=101)) then
          ReportDialogsEditor(InfoFlag71Text+'MAGIC.TXT');
      end;
      LastKeyIndex := 0;
      CloseWindow;
    end
    else
    begin
      if (ConfirmChoice('Create MAGIC.TXT in utility path', 0, 1)<>0) then
        ReportDialogsEditor(InfoFlag71Text+'MAGIC.TXT');
    end;
  end;
  { Run file tags. }
  procedure RunFileTags4;
  var Idx13: integer;
    Idx2: integer;
    { Tag menu settings and help. }
    procedure FileTagsFindFileEntry(var RC; var Idx4);
    var Temp9: TByteArray14;
    begin
      Temp9 := TByteArray14(RC);
      TByteArray14(RC) := TByteArray14(Idx4);
      TByteArray14(Idx4) := Temp9;
    end;
  begin
    for Idx13 := 2 to FileBuf2Value do
    begin
      for Idx2 := FileBuf2Value downto Idx13 do
      begin
        if (PString(@FileBufBuffer[(Idx2 - 1)].f)^>PString(@FileBufBuffer[Idx2].f)^) then
          FileTagsFindFileEntry(FileBufBuffer[Idx2].f, FileBufBuffer[(Idx2 - 1)].f);
      end;
    end;
  end;
begin
  Val9 := KeysFlag21Value;
  OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 25, ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value,
  ' Tag menu ');
  RunWindows4;
  MainFlag18Value := ConfFlag33Value;
  WriteAt(19, 0, ConfFlag3Ch);
  WriteAt(34, 0, ConfFlag3Ch);
  WriteAt(49, 0, ConfFlag3Ch);
  WriteAt(64, 0, ConfFlag3Ch);
  for Idx11 := 1 to 23 do
    WriteAt(19, Val10, '³              ³              ³              ³');
  WriteAt(19, 24, ConfFlag4Ch);
  WriteAt(34, 24, ConfFlag4Ch);
  WriteAt(49, 24, ConfFlag4Ch);
  WriteAt(64, 24, ConfFlag4Ch);
  WriteAt(0, 2, 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(4, 1, 'Tag options');
  WriteAt(2, 3, 'A Edit tagfile');
  WriteAt(2, 4, 'C Clear Tag.All');
  WriteAt(2, 5, 'D Delete ('+SetuFlag17Ch+')');
  WriteAt(2, 6, 'L Load tagfile');
  WriteAt(2, 7, 'S Save tagfile');
  WriteAt(2, 8, 'E Edit entry');
  WriteAt(2, 9, 'I Import dir');
  WriteAt(2, 10, 'T Filelist');
  WriteAt(2, 11, 'M Magic');
  WriteAt(2, 12, 'B Sort  U Unmark');
  ColourRect(2, 3, 2, 12, ConfFlag37Value);
  PutCellAttr(10, 12, ConfFlag37Value);
  WriteAt(2, 13, 'Del Remove entry');
  ColourRect(2, 13, 4, 13, ConfFlag37Value);
  WriteAt(2, 15, 'Space');
  ColourRect(2, 15, 6, 15, ConfFlag37Value);
  WriteAt(2, 17, 'Return');
  ColourRect(2, 17, 7, 17, ConfFlag37Value);
  if (Arg<>0) then
  begin
    WriteAt(2, 14, SetuFlag17Ch+'=Request');
    PutCellAttr(2, 14, ConfFlag37Value);
    WriteAt(2, 16, 'Toggle request');
    WriteAt(2, 18, 'Accept request');
    WriteAt(2, 19, '+-* Toggle Tag.All');
    ColourRect(2, 19, 4, 19, ConfFlag37Value);
    WriteAt(2, 20, 'Esc to abort');
  end
  else
  begin
    WriteAt(2, 14, SetuFlag17Ch+'=Sent');
    ColourRect(2, 14, 2, 14, ConfFlag37Value);
    WriteAt(2, 16, 'Send name+Space');
    WriteAt(2, 18, 'Send name+Return');
    WriteAt(2, 19, '+ Tag+13 - Tag+32');
    PutCellAttr(2, 19, ConfFlag37Value);
    PutCellAttr(11, 19, ConfFlag37Value);
    WriteAt(2, 20, 'Esc to exit');
  end;
  ColourRect(2, 20, 4, 20, ConfFlag37Value);
  WriteAt(2, 22, 'Tagged files');
  DrawFileTags;
  ScanWinPick;
  repeat
    for Idx11 := 0 to 11 do
      PutCellAttr((FileNum4Index + Idx11), FileNum5Value, ConfFlag39Value);
    MoveCursor(FileNum4Value, FileNum5Value);
    LastKeyIndex := ReadKeyCode;
    SetHelpTopic('FILETAGG.HLP', '^hTag menu^n');                       { Select help for this screen. }
    for Idx11 := 0 to 11 do
      PutCellAttr((FileNum4Index + Idx11), FileNum5Value, ConfFlag36Value);
    case LastKeyIndex of
      315:
        ShowContextHelp;
      328:
      begin
        dec(FileNum5Index);
        if (FileNum5Index<1) then
          FileNum5Index := 23;
      end;
      336:
      begin
        inc(FileNum5Index);
        if (FileNum5Index>23) then
          FileNum5Index := 1;
      end;
      327:
      begin
        if (FileNum5Index=1) then
          FileNum4Index := 21
        else
          FileNum5Index := 1;
      end;
      335:
      begin
        if (FileNum5Index=23) then
          FileNum4Index := 66
        else
          FileNum5Index := 23;
      end;
      329:
      begin
        dec(FileNum5Index, 5);
        if (FileNum5Index<1) then
          FileNum5Index := 1;
      end;
      337:
      begin
        inc(FileNum5Index, 5);
        if (FileNum5Index>23) then
          FileNum5Index := 23;
      end;
      331:
      begin
        dec(FileNum4Index, 15);
        if (FileNum4Index<21) then
          FileNum4Index := 66;
      end;
      333:
      begin
        inc(FileNum4Index, 15);
        if (FileNum4Index>66) then
          FileNum4Index := 21;
      end;
      13, 32:
      begin
        if ((Arg=0) or (LastKeyIndex=32)) then
        begin
          Idx11 := (((FileNum4Index - 21) div 15) * 23);
          if (FileBufBuffer[(Idx11 + FileNum5Index)].f<>0) then
          begin
            if (Arg=0) then
            begin
              if (LastKeyIndex=13) then
                UpperTermUtilDial(PString(@FileBufBuffer[(Idx11 + FileNum5Index)].f)^+#13, 0)
              else
                UpperTermUtilDial(PString(@FileBufBuffer[(Idx11 + FileNum5Index)].f)^+' ', 0);
              FileBuf2Buffer[(Idx11 + FileNum5Index)].f := 1;
            end
            else
              FileBuf2Buffer2[(Idx11 + FileNum5Index)].f := (FileBuf2Buffer[(Idx11 + FileNum5Index)].f=0);
            MainFlag18Value := ConfFlag37Value;
            if (FileBuf2Buffer[(Idx11 + FileNum5Index)].f<>0) then
              WriteAt((FileNum4Index - 1), FileNum5Value, SetuFlag17Ch)
            else
              WriteAt((FileNum4Index - 1), FileNum5Value, ' ');
          end;
          if (InfoFlag36Value<>0) then
          begin
            inc(FileNum5Index);
            if (FileNum5Index>23) then
            begin
              FileNum5Index := 1;
              inc(FileNum4Index, 15);
              if (FileNum4Index>66) then
                FileNum4Index := 21;
            end;
          end;
        end;
      end;
      85, 117:
      begin
        Idx11 := (((FileNum4Index - 21) div 15) * 23);
        FileBuf2Buffer[(Idx11 + FileNum5Index)].f := 0;
        MainFlag18Value := ConfFlag37Value;
        WriteAt((FileNum4Index - 1), FileNum5Value, ' ');
      end;
      67, 99:
      begin
        FileBuf2Value := 0;
        fillchar(FileBuf2Value, 1289, 0);
        DrawFileTags;
      end;
      42, 43, 45:
      begin
        if (Arg<>0) then
        begin
          case LastKeyIndex of
            42:
            begin
              for Idx11 := 1 to FileBuf2Value do
                FileBuf2Buffer2[Idx11].f := (FileBuf2Buffer[Idx11].f=0);
            end;
            43:
            begin
              for Idx11 := 1 to FileBuf2Value do
                FileBuf2Buffer[Idx11].f := 1;
            end;
            45:
            begin
              for Idx11 := 1 to FileBuf2Value do
                FileBuf2Buffer[Idx11].f := 0;
            end;
          end;
          DrawFileTags;
        end
        else
        begin
          if (LastKeyIndex<>42) then
          begin
            ShowTermUtil('  ');
            for Idx11 := 1 to FileBuf2Value do
            begin
              WriteAt(3, 2, NumberField(Idx11, 2));
              if (LastKeyIndex=43) then
                UpperTermUtilDial(PString(@FileBufBuffer[Idx11].f)^+#13, 0)
              else
                UpperTermUtilDial(PString(@FileBufBuffer[Idx11].f)^+' ', 0);
              FileBuf2Buffer[Idx11].f := 1;
              WaitTicks(10);
              if (KeyReady<>0) then
                Idx11 := FileBuf2Value;
            end;
            CloseWindow;
            DrawFileTags;
            ScanWinPick;
          end;
        end;
      end;
      66, 98:
      begin
        RunFileTags4;
        DrawFileTags;
      end;
      68, 100:
      begin
        for Idx11 := 92 downto 1 do
        begin
          if (FileBuf2Buffer[Idx11].f<>0) then
          begin
            for Idx12 := Idx11 to 91 do
              FileBufBuffer3[Idx12] := FileBufBuffer3[(Idx12 + 1)];
            fillchar(FileBuf3Value, 14, 0);
            dec(FileBuf2Value);
          end;
        end;
        if (FileNum5Index=1) then
          FileNum4Index := 21
        else
          FileNum5Index := 1;
        DrawFileTags;
      end;
      69, 101:
      begin
        Idx11 := (((FileNum4Index - 21) div 15) * 23);
        if ((Idx11 + FileNum5Index)>FileBuf2Value) then
        begin
          if ShowTermUtil3(FileBufBuffer[(FileBuf2Value + 1)].f, 'Edit entry', 1) then
          begin
            inc(FileBuf2Value);
            FileBuf2Buffer[FileBuf2Value].f := Arg;
          end;
        end
        else
        begin
          if ShowTermUtil3(FileBufBuffer[(Idx11 + FileNum5Index)].f, 'Edit entry', 1) then;
          FileBuf2Buffer[(Idx11 + FileNum5Index)].f := Arg;
        end;
        DrawFileTags;
      end;
      77, 109:
      begin
        if (FileBuf2Value>=92) then
          ShowErrorMessage('Menu is full', 1)
        else
        begin
          if ShowFileTagsList(FileBufBuffer2[(FileBuf2Value + 1)].f) then
          begin
            inc(FileBuf2Value);
            FileBuf2Buffer[FileBuf2Value].f := Arg;
          end;
          DrawFileTags;
        end;
      end;
      83, 115:
      begin
        if ((FidoNum7Index>0) and (PDataView(PhonBuf9Buffer[FidoNum7Index])^.Val<>0)) then
          FileFlag15Text := InfoBuf64Text+PDataView(PhonBuf9Buffer[FidoNum7Index])^.Temp2+'.NOT'
        else
          FileFlag15Text := InfoFlag71Text+'TERMINAT.TAG';
        if ShowTermUtil3(FileFlag15Value, ' Tag filename ', 0) then
        begin
          assign(DialBuf39File, FileFlag15Text);
          reset(DialBuf39File);
          UINum17Index := ioresult;
          ConfFlag48Value := 0;
          if (UINum17Index<>0) then
          begin
            rewrite(DialBuf39File);
            UINum17Index := ioresult;
          end
          else
          begin
            UINum17Index := 99;
            ConfFlag48Value := ShowDialogs2('File exists, select action', 'Append', 'Overwrite', 'Cancel', 3, 1);
            if (ConfFlag48Value<3) then
            begin
              if (ConfFlag48Value=1) then
                append(DialBuf39File)
              else
                rewrite(DialBuf39File);
              UINum17Index := ioresult;
            end;
          end;
          if (UINum17Index=0) then
          begin
            for Idx11 := 1 to FileBuf2Value do
            begin
              {$I+}writeln(DialBuf39File, PString(@FileBufBuffer[Idx11].f)^); {$I-}
            end;
            {$I+}close(DialBuf39File); {$I-}
          end
          else
          begin
            if (UINum17Index<>99) then
              ShowErrorMessage('Could not write tagfile', 1);
          end;
        end;
      end;
      286, 65, 97:
      begin
        if ((FidoNum7Index>0) and (PDataView(PhonBuf9Buffer[FidoNum7Index])^.Val<>0)) then
          FileFlag15Text := InfoBuf64Text+PDataView(PhonBuf9Buffer[FidoNum7Index])^.Temp2+'.NOT'
        else
          FileFlag15Text := InfoFlag71Text+'TERMINAT.TAG';
        if (ShowTermUtil3(FileFlag15Value, ' Tag filename ', 0) and ReportDialogsEditor(FileFlag15Text)) then
          DrawFileTags;
      end;
      76, 108:
      begin
        if ((FidoNum7Index>0) and (PDataView(PhonBuf9Buffer[FidoNum7Index])^.Val<>0)) then
          FileFlag15Text := InfoBuf64Text+PDataView(PhonBuf9Buffer[FidoNum7Index])^.Temp2+'.NOT'
        else
          FileFlag15Text := InfoFlag71Text+'TERMINAT.TAG';
        if ShowTermUtil3(FileFlag15Value, ' Tag filename ', 0) then
        begin
          assign(DialBuf39File, FileFlag15Text);
          reset(DialBuf39File);
          if (ioresult=0) then
          begin
{$I+}            while ((not eof(DialBuf39File)) and (FileBuf2Value<92)) do{$I-}
            begin
              {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
              if ((FileFlag15Value<>0) and ((UIFlag43Value>32) and (not (UIFlag43Value in [37, 59])))) then
              begin
                inc(FileBuf2Value);
                Idx11 := 1;
                while ((FileFlag15Buffer[Idx11]<>32) and ((FileBufBuffer[FileBuf2Value].f<12) and (FileFlag15Value>=
  Idx11))) do
                begin
                  FileBufBuffer2[FileBuf2Value].f := PString(@FileBufBuffer[FileBuf2Value].f)^+FileFlag15Buffer2[Idx11];
                  inc(Idx11);
                end;
              end;
            end;
            {$I+}close(DialBuf39File); {$I-}
            DrawFileTags;
          end
          else
            ShowErrorMessage('Could not read tagfile', 1);
        end;
      end;
      84, 116:
      begin
        if (InfoFlag6Value<>0) then
          ShowDialogsConfiguration
        else
          RunFileTags3(Arg);
      end;
      339:
      begin
        if (FileBuf2Value>0) then
        begin
          Idx11 := ((((FileNum4Index - 21) div 15) * 23) + FileNum5Index);
          for Idx12 := Idx11 to (FileBuf2Value - 1) do
            FileBufBuffer3[Idx12] := FileBufBuffer3[(Idx12 + 1)];
          FileBufBuffer[FileBuf2Value].f := 0;
          FileBuf2Buffer[FileBuf2Value].f := 0;
          dec(FileBuf2Value);
          DrawFileTags;
        end;
      end;
      73, 105:
      begin
        FileFlag15Text := SetuFlag29Text+'*.*';
        HelpFlagValue := 1;
        Idx12 := ShowTermUtil2(FileFlag15Value, 'Enter path+filename, wildcards allowed (*,?)', 70, AllCharsView);
        HelpFlagValue := 0;
        if (Idx12<>27) then
        begin
          if ((FileFlag15Value=0) or (FileFlag15Buffer[FileFlag15Value] in [58, 92])) then
            FileFlag15Text := FileFlag15Text+'*.*';
          findfirst(FileFlag15Text, 32, SearchRec(ConfBuf11View));      { Start the directory search. }
          if (DosStatus=0) then
          begin
            while ((DosStatus=0) and (FileBuf2Value<92)) do
            begin
              inc(FileBuf2Value);
              FileBufBuffer2[FileBuf2Value].f := FidoFlag14Text;
              FileBuf2Buffer[FileBuf2Value].f := 0;
              findnext(SearchRec(ConfBuf11View));
            end;
          end
          else
            ShowErrorMessage(FormatDialogsError(DosStatus), 1);
          DrawFileTags;
        end;
      end;
    end;
  until ((LastKeyIndex=27) or ((LastKeyIndex=301) or ((Arg<>0) and (LastKeyIndex=13))));
  CloseWindow;
  RunWindows3;
  KeysFlag21Value := Val9;
end;
begin
  FileNum4Index := 21;
  FileNum5Index := 1;
  FileBuf2Value := 0;
  fillchar(FileBuf2Value, 1289, 0);
end.
