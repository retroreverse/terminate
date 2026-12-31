{ File manager, external tools. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit FileMgr;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure FileMgrShowHelp(Arg: byte);
implementation
uses FileAttr, TermMain, TermHelp, Dialogs, TermUI, TermUtil, NumFmt, ApAbsPcl, LoginMac, FileUtil, StrCase, WinPick,
  KeyInput, TaskEnv, Windows, MenuFmt, StrUtil, OpCrt;
type
  TBlock14=record case byte of 0: (f: byte); 1: (x: array[1..14] of byte) end;
  TBlock142=record case byte of 0: (f: TStr12); 1: (x: array[1..14] of byte) end;
  TBlock23=record case byte of 0: (f: byte); 1: (x: array[1..23] of byte) end;
  TBlock232=record case byte of 0: (f: longint); 1: (x: array[1..23] of byte) end;
  TBlock233=record case byte of 0: (f: boolean); 1: (x: array[1..23] of byte) end;
  TBlock234=record case byte of 0: (f: TStr12); 1: (x: array[1..23] of byte) end;
  TBlock263=record case byte of 0: (f: byte); 1: (x: array[1..263] of byte) end;
  TBlock4=record case byte of 0: (f: byte); 1: (x: array[1..4] of byte) end;
  TBlock65=record case byte of 0: (f: byte); 1: (x: array[1..65] of byte) end;
  TBlock652=record case byte of 0: (f: TStr3); 1: (x: array[1..65] of byte) end;
  TBlock653=record case byte of 0: (f: TStr60); 1: (x: array[1..65] of byte) end;
  TBlock66=record case byte of 0: (f: byte); 1: (x: array[1..66] of byte) end;
  TDataFile=file of byte;
  Temp=array[1..3] of char;
  TDataView=record case word of 0: (Buf2: array[1..2826] of TByteArray23);
    1: (Buf3: array[1..2826] of TBlock23);
    2: (Buf4: array[1..1000] of TBlock65);
    3: (Buf5: array[1..1000] of TBlock652);
    4: (Buf6: array[1..2826] of TBlock233);
    5: (Filler: array[1..1] of byte; Buf7: array[1..2826] of TBlock23);
    6: (Filler2: array[1..2] of byte; Buf8: array[1..2826] of TBlock232);
    7: (Filler3: array[1..4] of byte; Buf9: array[1..999] of TBlock653);
    8: (Filler4: array[1..4] of byte; Buf10: array[1..999] of TBlock65);
    9: (Filler5: array[1..6] of byte; Buf11: array[1..2825] of TBlock232);
    10: (Filler6: array[1..10] of byte; Buf12: array[1..2825] of TBlock23);
    11: (Filler7: array[1..10] of byte; Buf13: array[1..2825] of TBlock234);
    12: (Filler8: array[1..11] of byte; Buf14: array[1..2825] of TBlock23) end;
  TVariantFieldRec=record case word of 0: (Temp2: TByteArray13);
    1: (Temp3: Temp);
    2: (Buf15: array[1..13] of byte);
    3: (Filler9: array[1..3] of byte; Temp4: Temp);
    4: (Filler10: array[1..6] of byte; Num7: word);
    5: (Filler11: array[1..8] of byte; Num8: word);
    6: (Filler12: array[1..10] of byte; Val: byte) end;
  TVariantFieldRec2=record case word of 0: (Temp5: TByteArray26);
    1: (Val2: byte);
    2: (Buf16: array[1..27] of byte);
    3: (Filler13: array[1..1] of byte; Val3: byte) end;
  TVariantFieldRec3=record case word of 0: (Temp6: TByteArray12);
    1: (Num9: word);
    2: (Buf17: array[1..12] of byte);
    3: (Filler14: array[1..2] of byte; Idx: integer);
    4: (Filler15: array[1..2] of byte; Num10: word);
    5: (Filler16: array[1..4] of byte; Num11: word);
    6: (Filler17: array[1..6] of byte; Num12: word);
    7: (Filler18: array[1..8] of byte; Num13: word) end;
  TVariantFieldRec4=record case word of 0: (Val4: byte);
    1: (Buf18: array[1..4] of byte);
    2: (Filler19: array[1..1] of byte; Val5: byte) end;
  TVariantFieldRec5=record case word of 0: (Val4: byte);
    1: (Buf19: array[1..4] of byte);
    2: (Filler20: array[1..1] of byte; Val5: byte) end;
  TVariantFieldRec6=record case word of 0: (Temp7: TByteArray43);
    1: (Buf20: array[1..44] of byte);
    2: (Filler21: array[1..21] of byte; Val6: byte);
    3: (Filler22: array[1..30] of byte; Temp8: TStr13) end;
  TVariantFieldRec7=record case word of 0: (Temp7: TByteArray43);
    1: (Buf21: array[1..44] of byte);
    2: (Filler23: array[1..21] of byte; Val6: byte);
    3: (Filler24: array[1..30] of byte; Temp8: TStr13) end;
  PString=^string;
  PDataView=^TDataView;
var
  FileFlagBuffer: array[0..4679] of TBlock14 absolute FileFlag;
  FileFlag2Buffer: array[0..4679] of TBlock14 absolute FileFlag2;
  FileFlag2Buffer2: array[0..4679] of TBlock142 absolute FileFlag2;
  FileFlagBuffer2: array[0..4679] of TByteArray14 absolute FileFlag;
  FileBuf5Buffer: array[0..4679] of TByteArray14 absolute FileBuf5;
  LetterScansBuffer: array[0..65519] of byte absolute LetterScans;
  FileFlag12Buffer: array[0..65519] of byte absolute FileFlag12;
  DialFlag29Buffer: array[0..248] of TBlock263 absolute DialFlag29;
  MonthAbbrevBuffer: array[0..16379] of TBlock4 absolute MonthAbbrev;
  SetuBuf13Buffer: array[0..991] of TBlock66 absolute SetuBuf13;
  FileNumValue: byte absolute FileNum;
  HostNumValue: byte absolute HostNum;
  KeysFlag4Value: byte absolute KeysFlag4;
  LastKeyValue: byte absolute LastKey;
  HelpFlagValue: byte absolute HelpFlag;
  FileBuf4Value: byte absolute FileBuf4;
  FileBuf6Value: byte absolute FileBuf6;
  FileFlag3Value: byte absolute FileFlag3;
  FileFlag4Value: byte absolute FileFlag4;
  FileNum8Value: byte absolute FileNum8;
  HostLongValue: byte absolute HostLong;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  InfoFlag6Value: byte absolute InfoFlag6;
  HelpFlag2Value: byte absolute HelpFlag2;
  HelpFlag3Value: byte absolute HelpFlag3;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoFlag36Value: byte absolute InfoFlag36;
  InfoFlag62Value: byte absolute InfoFlag62;
  SetuFlag29Value: byte absolute SetuFlag29;
  FileFlag9Value: byte absolute FileFlag9;
  FileBuf10Value: byte absolute FileBuf10;
  UtilBuf17Value: byte absolute UtilBuf17;
  InfoFlag126Value: byte absolute InfoFlag126;
  InfoFlag127Value: byte absolute InfoFlag127;
  FileFlag10Value: byte absolute FileFlag10;
  FileFlag11Value: byte absolute FileFlag11;
  FileFlag12Value: byte absolute FileFlag12;
  FileFlag13Value: byte absolute FileFlag13;
  FileBuf12Value: byte absolute FileBuf12;
  FileBuf13Value: byte absolute FileBuf13;
  HelpBuf8Value: byte absolute HelpBuf8;
  ConfNum7Value: byte absolute ConfNum7;
  ConfNum8Value: byte absolute ConfNum8;
  UILong4Value: byte absolute UILong4;
  ProgBufValue: byte absolute ProgBuf;
  ConfFlag48Value: byte absolute ConfFlag48;
  EmsiFlagValue: byte absolute EmsiFlag;
  HostNum2Value: byte absolute HostNum2;
  StarFlag16Value: byte absolute StarFlag16;
  StarFlag17Value: byte absolute StarFlag17;
  DialFlag34Value: byte absolute DialFlag34;
  InfoFlag169Value: byte absolute InfoFlag169;
  IrqPFlag2Value: byte absolute IrqPFlag2;
  NodeNum2Value: byte absolute NodeNum2;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag43Value: byte absolute UIFlag43;
  UIFlag44Value: byte absolute UIFlag44;
  NodeFlag7Value: byte absolute NodeFlag7;
  FileBuf15Value: byte absolute FileBuf15;
  DialFlag35Value: byte absolute DialFlag35;
  DialFlag36Value: byte absolute DialFlag36;
  FileNum16Value: byte absolute FileNum16;
  ProtFlag22Value: byte absolute ProtFlag22;
  HostFlag2Value: byte absolute HostFlag2;
  FileBuf16Value: byte absolute FileBuf16;
  ConfFlag52Value: byte absolute ConfFlag52;
  MainNum3Value: byte absolute MainNum3;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag5Ch: char absolute ConfFlag5;
  ConfFlag6Ch: char absolute ConfFlag6;
  SetuFlag17Ch: char absolute SetuFlag17;
  FileFlag13Ch: char absolute FileFlag13;
  FileBuf13Ch: char absolute FileBuf13;
  ConfigCharsView: TSB absolute ConfigChars;
  AllCharsView: TSB absolute AllChars;
  ConfBuf10View: file absolute ConfBuf10;
  UIBuf11View: file absolute UIBuf11;
  FileFlag3View: shortint absolute FileFlag3;
  FileFlag4View: shortint absolute FileFlag4;
  FileNum2Index: integer absolute FileNum2;
  FileNum3Index: integer absolute FileNum3;
  LastKeyIndex: integer absolute LastKey;
  FileNum6Index: integer absolute FileNum6;
  FileNum7Index: integer absolute FileNum7;
  FileNum8Index: integer absolute FileNum8;
  FileNum9Index: integer absolute FileNum9;
  InfoNum23Index: integer absolute InfoNum23;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  EmsiFlagIndex: integer absolute EmsiFlag;
  HostNum2Index: integer absolute HostNum2;
  UtilNum8Index: integer absolute UtilNum8;
  FileNum16Index: integer absolute FileNum16;
  StarFlag25Index: integer absolute StarFlag25;
  DosStatus: integer absolute DosError;                           { DOS result code }
  InfoLong5Count: longint absolute InfoLong5;
  InfoNum21Count: longint absolute InfoNum21;
  HostNum2Count: longint absolute HostNum2;
  PhonLong17Count: longint absolute PhonLong17;
  DialLongCount: longint absolute DialLong;
  HostLong2Count: longint absolute HostLong2;
  DialLong2Count: longint absolute DialLong2;
  HelpLong2Count: longint absolute HelpLong2;
  FileFlag10Flag: boolean absolute FileFlag10;
  FileFlag11Flag: boolean absolute FileFlag11;
  InfoFlag169Flag: boolean absolute InfoFlag169;
  HostLongPtr: pointer absolute HostLong;
  FidoLong3Ptr: pointer absolute FidoLong3;
  FileBuf7View: TStr12 absolute FileBuf7;
  FileBuf8View: TStr12 absolute FileBuf8;
  FileBuf7Text: string absolute FileBuf7;
  FileBuf8Text: string absolute FileBuf8;
  FileFlag12View: TStr60 absolute FileFlag12;
  FileFlag14View: TStr60 absolute FileFlag14;
  SetuFlag29Text: string absolute SetuFlag29;
  InfoFlag71Text: string absolute InfoFlag71;
  InfoBuf213View: TStr79 absolute InfoBuf213;
  FileBuf15View2: TStr79 absolute FileBuf15;
  FidoBuf11View2: TStr79 absolute FidoBuf11;
  NodeFlag9View: TStr79 absolute NodeFlag9;
  FidoBuf12View: TStr79 absolute FidoBuf12;
  KeysBuf3View: TStr80 absolute KeysBuf3;
  FileFlag12Text: string absolute FileFlag12;
  FileFlag14Text: string absolute FileFlag14;
  ShellDirectoryText: string absolute ShellDirectory;
  ProgBufText: string absolute ProgBuf;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  InfoBuf213Text: string absolute InfoBuf213;
  FileBuf15Text: string absolute FileBuf15;
  FidoFlag14Text: string absolute FidoFlag14;
  ProgBuf2Text: string absolute ProgBuf2;
  DialBuf39File: text absolute DialBuf39;
  FileNum3Word: word absolute FileNum3;
  LastKeyWord: word absolute LastKey;
  SetuNum5Word: word absolute SetuNum5;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  FileNum16Word: word absolute FileNum16;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
{$F+}
procedure RunFileMgr7(Arg: byte); forward;
{ Call the file selection. }
procedure RunFileMgr7(Arg: byte);
var Temp9: TByteArray14;
  Num14: word;
  Idx2: integer absolute Num14;
  Idx3: integer;
  Num15: word absolute Idx3;
  Total: longint;
  Total2: longint;
  Temp10: TStr12;
  Temp11: string absolute Temp10;
  Val7: byte absolute Temp10;
  Temp12: TStr12;
  Temp13: string absolute Temp12;
  Addr: pointer;
  Addr2: pointer;
  Temp14: TByteArray23;
  Total3: longint;
  Total4: longint;
  Total5: longint;
  Total6: longint;
  Idx4: integer;
  Num16: word absolute Idx4;
  Idx5: integer;
  Num17: word absolute Idx5;
  Addr3: pointer;
  Val8: byte;
  Temp15: TVariantFieldRec;
  Idx6: integer;
  Num18: word absolute Idx6;
  Val9: byte;
  Temp16: TVariantFieldRec2;
  Val10: byte;
  Temp17: char absolute Val10;
  Buf22: array[0..32759] of byte absolute Val10;
  { Process the file selection. }
  procedure ProcessFileMgr;
  begin
    ConfFlag48Value := InfoFlag126Value;
    InfoFlag126Value := InfoFlag127Value;
    InfoFlag127Value := ConfFlag48Value;
    FileFlag15Text := FileFlag12Text;
    FileFlag12View := FileFlag14Text;
    FileFlag14View := FileFlag15Text;
    FileFlag15Text := FileBuf7Text;
    FileBuf7View := FileBuf8Text;
    FileBuf8View := FileFlag15Text;
    FileFlag15Text := Temp11;
    Temp10 := Temp13;
    Temp12 := FileFlag15Text;
    UtilNum8Index := FileNum6Index;
    FileNum6Index := FileNum7Index;
    FileNum7Index := UtilNum8Index;
    UtilNum8Index := FileNum8Index;
    FileNum8Index := FileNum9Index;
    FileNum9Index := UtilNum8Index;
    HostNum2Count := Total3;
    Total3 := Total4;
    Total4 := HostNum2Count;
    HostNum2Count := Total5;
    Total5 := Total6;
    Total6 := HostNum2Count;
    HostNum2Count := Num14;
    Idx2 := Idx3;
    Idx3 := HostNum2Index;
    HostNum2Count := Total;
    Total := Total2;
    Total2 := HostNum2Count;
    ConfNum7Index := Idx4;
    Idx4 := Idx5;
    Idx5 := ConfNum7Index;
    if (Num17>=Num16) then
      ConfNum7Index := Idx5
    else
      ConfNum7Index := Idx4;
    for ConfNum8Word := 1 to ConfNum7Word do
    begin
      Temp14 := PDataView(Addr2)^.Buf2[ConfNum8Index];
      PDataView(Addr2)^.Buf2[ConfNum8Index] := PDataView(Addr)^.Buf2[ConfNum8Index];
      PDataView(Addr)^.Buf2[ConfNum8Index] := Temp14;
    end;
    ConfNum7Index := FileFlag4View;
    FileFlag4Value := FileFlag3Value;
    FileFlag3Value := ConfNum7Value;
    for ConfNum7Index := 1 to 8 do
    begin
      Temp9 := FileBuf5Buffer[ConfNum7Index];
      FileBuf5Buffer[ConfNum7Index] := FileFlagBuffer2[ConfNum7Index];
      FileFlagBuffer2[ConfNum7Index] := Temp9;
    end;
  end;
  { Call the file selection. }
  procedure RunFileMgr;
    { Allow for the width of the current screen. }
    procedure FileMgrAssignFileFiles(Temp18: TStr79);
    var Temp19: TStr79;
      Temp20: string absolute Temp19;
    begin
      ApAbsPclSetStatus3(FidoLong3Ptr, HostLongPtr, Temp18);
      if ((FileNum2Index=0) and ((InfoFlag62Value<>0) and ((Num14 + Num15)<=16))) then
      begin
        assign(DialBuf39File, AddBackslash(StrCaseCopyText5(Temp18))+'FILES.BBS');
        reset(DialBuf39File);
        FileNum2Index := ioresult;
        if (FileNum2Index<>0) then
        begin
          assign(DialBuf39File, AddBackslash(StrCaseCopyText5(Temp18))+'DESCRIPT.ION');
          reset(DialBuf39File);
          FileNum2Index := ioresult;
        end;
        if (FileNum2Index=0) then
        begin
          {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
          Temp19 := StrCaseCopyText3(Temp18);
          InfoFlag169Value := 0;
          repeat
            {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
            if (pos(Temp20, UpperString(FileFlag15Text))=1) then
            begin
              InfoFlag169Value := 1;
              WinPickCopyText(copy(FileFlag15Text, 1, ScreenColsValue));
            end;
    {$I+}      until ((InfoFlag169Value<>0) or eof(DialBuf39File)); {$I-}
          close(DialBuf39File);
          FileNum2Index := ioresult;
        end;
      end;
    end;
  begin
    FileNum3Index := ((Idx2 + Idx3) * 60);
    if ((memavail - FileNum3Word)<40000) then
      ShowErrorMessage('Not enough memory', 1)
    else
    begin
      if (FileNum3Index=0) then
        FileNum3Index := 79;
      ApAbsPclSetStatus2(FidoLong3Ptr, HostLongValue, FileNum3Index);
      if (((Idx2 + Idx3)=0) or (not GetDialogs2(ProtFlag22Value))) then
        FileMgrAssignFileFiles(FileFlag12Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^)
      else
      begin
        for ConfNum7Word := 1 to Num16 do
        begin
          if (PDataView(Addr)^.Buf3[ConfNum7Index].f<>0) then
            FileMgrAssignFileFiles(FileFlag12Text+PString(@PDataView(Addr)^.Buf12[ConfNum7Index].f)^);
        end;
        for ConfNum7Word := 1 to Num17 do
        begin
          if (PDataView(Addr2)^.Buf3[ConfNum7Index].f<>0) then
            FileMgrAssignFileFiles(FileFlag14Text+PString(@PDataView(Addr2)^.Buf12[ConfNum7Index].f)^);
        end;
      end;
    end;
  end;
  { Read the next block. }
  function FileMgrReadBlock(Temp21: string): boolean;
  begin
    FileMgrReadBlock := false;
    assign(ConfBuf10View, Temp21);
    reset(ConfBuf10View, 1);
    if (ioresult=0) then
    begin
      blockread(ConfBuf10View, Temp15.Temp2, 13);
      if (ioresult=0) then
      begin
        close(ConfBuf10View);
        UINum17Index := ioresult;
        Idx6 := (1 shl ((Temp15.Val and 7) + 1));
        if ((Temp15.Num8<10000) and (Temp15.Num7<10000)) then
          FileMgrReadBlock := true;
      end;
    end;
  end;
  { Call the file selection. }
  procedure RunFileMgr2(QC: integer; QA: integer; Temp21: integer);
  var Val11: byte;
    Val12: byte;
    Temp22: TStr3;
    Temp23: string absolute Temp22;
    Temp24: TStr3;
    Temp25: string absolute Temp24;
    Idx7: integer;
    Idx8: integer;
    Idx9: integer;
    Idx10: integer;
    { Locate the text in the string. }
    procedure PadFileMgr(RA: integer; Temp18: integer);
    begin
      Temp14 := PDataView(Addr)^.Buf2[RA];
      PDataView(Addr)^.Buf2[RA] := PDataView(Addr)^.Buf2[Temp18];
      PDataView(Addr)^.Buf2[Temp18] := Temp14;
    end;
  begin
    Idx7 := ((QA - QC) div 2);
    QA := ((QA - QC) + 1);
    while (Idx7>0) do
    begin
      for Idx8 := (Idx7 + 1) to QA do
      begin
        Idx9 := (Idx8 - Idx7);
        while (Idx9>0) do
        begin
          Idx10 := (Idx9 + Idx7);
          case Temp21 of
            1:
            begin
              if (PString(@PDataView(Addr)^.Buf12[((Idx9 + QC) - 1)].f)^<=PString(@PDataView(Addr)^.Buf12[((Idx10 + QC) -
  1)].f)^) then
                Idx9 := 0
              else
              begin
                PadFileMgr(((Idx9 + QC) - 1), ((Idx10 + QC) - 1));
                Idx9 := (Idx9 - Idx7);
              end;
            end;
            2:
            begin
              Temp22 := '   ';
              Temp24 := '   ';
              Val11 := pos('.', PString(@PDataView(Addr)^.Buf12[((Idx9 + QC) - 1)].f)^);
              Val12 := pos('.', PString(@PDataView(Addr)^.Buf12[((Idx10 + QC) - 1)].f)^);
              if (Val11<>0) then
                Temp22 := PadRight(copy(PString(@PDataView(Addr)^.Buf12[((Idx9 + QC) - 1)].f)^, (Val11 + 1), 3), 3);
              if (Val12<>0) then
                Temp24 := PadRight(copy(PString(@PDataView(Addr)^.Buf12[((Idx10 + QC) - 1)].f)^, (Val12 + 1), 3), 3);
              if (Temp23+copy(PString(@PDataView(Addr)^.Buf12[((Idx9 + QC) - 1)].f)^, 1, (Val11 - 1))<Temp25+copy(PString(
  @PDataView(Addr)^.Buf12[((
  Idx10 + QC) - 1)].f)^, 1, (Val12 - 1))) then
                Idx9 := 0
              else
              begin
                PadFileMgr(((Idx9 + QC) - 1), ((Idx10 + QC) - 1));
                Idx9 := (Idx9 - Idx7);
              end;
            end;
            3:
            begin
              if (PDataView(Addr)^.Buf8[((Idx9 + QC) - 1)].f>=PDataView(Addr)^.Buf8[((Idx10 + QC) - 1)].f) then
                Idx9 := 0
              else
              begin
                PadFileMgr(((Idx9 + QC) - 1), ((Idx10 + QC) - 1));
                Idx9 := (Idx9 - Idx7);
              end;
            end;
            4:
            begin
              if (PDataView(Addr)^.Buf11[((Idx9 + QC) - 1)].f>=PDataView(Addr)^.Buf11[((Idx10 + QC) - 1)].f) then
                Idx9 := 0
              else
              begin
                PadFileMgr(((Idx9 + QC) - 1), ((Idx10 + QC) - 1));
                Idx9 := (Idx9 - Idx7);
              end;
            end;
          end;
        end;
      end;
      Idx7 := (Idx7 div 2);
    end;
  end;
  { Scan the file selection. }
  procedure ScanFileMgr;
  begin
    UILong4Index := 0;
    while ((PDataView(Addr)^.Buf7[(UILong4Index + 1)].f and 16)=16) do
      inc(UILong4Index);
    if (InfoFlag126Value=3) then
      RunFileMgr2(1, UILong4Index, 3)
    else
      RunFileMgr2(1, UILong4Index, 1);
    if (InfoFlag126Value<>5) then
      RunFileMgr2((UILong4Index + 1), Idx4, InfoFlag126Value);
  end;
  { Write the text in the active window. }
  procedure FileMgrUnpackDate(QA: integer; Temp21: integer);
  var Temp26: TVariantFieldRec3;
    Num19: word;
    Idx8: integer absolute Num19;
    Idx9: integer;
  begin
    if ((PDataView(Addr)^.Buf7[Temp21].f and 16)=16) then
      MainFlag18Value := ConfFlag36Value
    else
      MainFlag18Value := ConfFlag35Value;
    if (FileFlag10Value<>0) then
      ConfNum8Index := 26
    else
      ConfNum8Index := 0;
    if (Num16>0) then
    begin
      Idx9 := pos('.', PString(@PDataView(Addr)^.Buf12[Temp21].f)^);
      if (Idx9<>0) then
      begin
        Idx9 := 0;
        FileFlag15Text := copy(PString(@PDataView(Addr)^.Buf12[Temp21].f)^, (pos('.', PString(@PDataView(
  Addr)^.Buf12[Temp21].f)^) + 1), 12);
        for Num19 := 1 to Val8 do
        begin
          if (FileFlag15Text=PString(@PDataView(Addr3)^.Buf4[Idx8].f)^) then
          begin
            Idx9 := Idx8;
            Idx8 := Val8;
          end;
        end;
      end;
      if (Idx9<>0) then
        FileFlag16Text := 'ú'
      else
        FileFlag16Text := ' ';
      unpacktime(PDataView(Addr)^.Buf8[Temp21].f, DateTime(Temp26.Temp6));
      if (PDataView(Addr)^.Buf3[Temp21].f<>0) then
        FileFlag15Text := SetuFlag17Ch
      else
        FileFlag15Text := ' ';
      FileFlag15Text := FileFlag15Text+PadRight(PString(@PDataView(Addr)^.Buf12[Temp21].f)^, 13);
      if (FileFlag11Value<>0) then
      begin
        if ((PDataView(Addr)^.Buf7[Temp21].f and 16)=16) then
          FileFlag15Text := FileFlag15Text+'   <DIR>  '
        else
          FileFlag15Text := FileFlag15Text+NumberField(PDataView(Addr)^.Buf11[Temp21].f, 9)+FileFlag16Text;
        WriteAt((ConfNum8Index + 29), (QA + 5), FileFlag15Text);
        if (PDataView(Addr)^.Buf3[Temp21].f<>0) then
          PutCellAttr((ConfNum8Index + 29), (QA + 5), ConfFlag37Value);
      end
      else
      begin
        FileFlag15Text := FileFlag15Text+' ';
        if ((Temp26.Num10>=1) and (Temp26.Num10<=12)) then
          FileFlag15Text := FileFlag15Text+NumberField(Temp26.Num11, 2)+'-'+PString(@MonthAbbrevBuffer[Temp26.Idx].f)^+'-'+
  copy(LongStr(Temp26.Num9), 3, 2)+' '+
  NumberField(Temp26.Num12, 2)+':'+ZeroPad(Temp26.Num13, 2)
        else
          FileFlag15Text := FileFlag15Text+'               ';
        if ((PDataView(Addr)^.Buf7[Temp21].f and 16)=16) then
          FileFlag15Text := FileFlag15Text+'  <DIR>  '
        else
          FileFlag15Text := FileFlag15Text+NumberField(PDataView(Addr)^.Buf11[Temp21].f, 8)+' ';
        if ((PDataView(Addr)^.Buf7[Temp21].f and 1)=1) then
          FileFlag15Text := FileFlag15Text+'R'
        else
          FileFlag15Text := FileFlag15Text+'-';
        if ((PDataView(Addr)^.Buf7[Temp21].f and 2)=2) then
          FileFlag15Text := FileFlag15Text+'H'
        else
          FileFlag15Text := FileFlag15Text+'-';
        if ((PDataView(Addr)^.Buf7[Temp21].f and 4)=4) then
          FileFlag15Text := FileFlag15Text+'S'
        else
          FileFlag15Text := FileFlag15Text+'-';
        if ((PDataView(Addr)^.Buf7[Temp21].f and 32)=32) then
          FileFlag15Text := FileFlag15Text+'A '
        else
          FileFlag15Text := FileFlag15Text+'- ';
        if (((PDataView(Addr)^.Buf7[Temp21].f and 16)<>16) and (FileNum16Index=0)) then
          FileNum16Index := 1;
        FileFlag15Text := FileFlag15Text+NumberField(((PDataView(Addr)^.Buf11[Temp21].f div FileNum16Word) div 60), 2)+
  ':'+ZeroPad(((PDataView(
  Addr)^.Buf11[Temp21].f div FileNum16Word) mod 60), 2)+FileFlag16Text;
        WriteAt(29, (QA + 5), PadRight(FileFlag15Text, 50));
        if (PDataView(Addr)^.Buf3[Temp21].f<>0) then
          PutCellAttr(29, (QA + 5), ConfFlag37Value);
      end;
    end
    else
    begin
      if (FileFlag11Value<>0) then
        WriteAt((ConfNum8Index + 29), (QA + 5), RepeatChar(32, 24))
      else
        WriteAt(29, (QA + 5), RepeatChar(32, 50));
    end;
  end;
  { Position the cursor in the window. }
  procedure PositionFileMgr(Temp21: byte);
  var Val11: byte;
  begin
    if (Temp21=0) then
      FileMgrUnpackDate(FileNum8Index, FileNum6Index)
    else
    begin
      if (Idx4=0) then
        Val11 := 1
      else
        Val11 := FileNum8Value;
      if (FileFlag11Value<>0) then
      begin
        if (FileFlag10Value=0) then
        begin
          ColourRect(29, (Val11 + 5), 52, (Val11 + 5), ConfFlag39Value);
          MoveCursor(30, (Val11 + 5));
        end
        else
        begin
          ColourRect(55, (Val11 + 5), 78, (Val11 + 5), ConfFlag39Value);
          MoveCursor(56, (Val11 + 5));
        end;
      end
      else
      begin
        ColourRect(29, (Val11 + 5), 78, (Val11 + 5), ConfFlag39Value);
        MoveCursor(30, (Val11 + 5));
      end;
    end;
  end;
  { Write the text in the active window. }
  procedure DrawFileMgr;
  begin
    Idx2 := 0;
    Total := 0;
    for ConfNum7Word := 1 to Num16 do
    begin
      if (PDataView(Addr)^.Buf3[ConfNum7Index].f<>0) then
      begin
        inc(Idx2);
        inc(Total, PDataView(Addr)^.Buf11[ConfNum7Index].f);
      end;
    end;
    if (Arg<>0) then
    begin
      for ConfNum7Word := 1 to Num17 do
      begin
        if (PDataView(Addr2)^.Buf3[ConfNum7Index].f<>0) then
        begin
          inc(Idx2);
          inc(Total, PDataView(Addr2)^.Buf11[ConfNum7Index].f);
        end;
      end;
    end;
    MainFlag18Value := ConfFlag36Value;
    WriteAt(13, 6, StrUtilCopyText3(Num14, 14));
    WriteAt(13, 7, StrUtilCopyText3(Total, 14));
    if (FileNum16Index=0) then
      FileNum16Index := 1;
    HostNum2Count := (Total div FileNum16Word);
    WriteAt(18, 8, PadTermUtil(HostNum2Count));
    WriteAt(8, 2, PadRight(FileBuf7Text, 12));
    WriteAt(27, 2, PadRight(copy(FileFlag12Text, 1, 51), 51));
    WriteAt(22, 14, NumberField(FileNum16Word, 5));
  end;
  { Write the text in the active window. }
  procedure DrawFileMgr2;
  begin
    MainFlag18Value := ConfFlag37Value;
    if (FileFlag10Value=0) then
    begin
      WriteAt(26, 13, '2');
      if (FileFlag11Value<>0) then
      begin
        WriteAt(30, 5, FileFlag13Ch);
        WriteAt(77, 5, FileBuf13Ch);
      end
      else
        WriteAt(77, 5, FileFlag13Ch);
    end
    else
    begin
      WriteAt(26, 13, '1');
      if (FileFlag11Value<>0) then
      begin
        WriteAt(30, 5, FileBuf13Ch);
        WriteAt(77, 5, FileFlag13Ch);
      end
      else
        WriteAt(77, 5, FileFlag13Ch);
    end;
  end;
  { Allow for the current screen height. }
  procedure DrawFileMgr3;
  var Val11: byte;
    Num20: word;
    Idx11: integer absolute Num20;
  begin
    DrawFileMgr2;
    if (longint(FileNum6Index)>Num16) then
      FileNum6Index := Idx4;
    if (FileNum6Index<1) then
      FileNum6Index := 1;
    if (FileNum8Index>FileNum6Index) then
      FileNum8Index := FileNum6Index
    else
    begin
      if (Val9<FileNum8Index) then
        FileNum8Index := Val9;
    end;
    if (FileNum8Index<1) then
      FileNum8Index := 1;
    DrawFileMgr;
    if (FileFlag10Value<>0) then
      Val11 := 26
    else
      Val11 := 0;
    for Num20 := 1 to Val9 do
    begin
      if (Num16>=(longint((FileNum6Index - FileNum8Index)) + Num20)) then
        FileMgrUnpackDate(Idx11, integer((longint((FileNum6Index - FileNum8Index)) + Num20)))
      else
      begin
        if (FileFlag11Value=0) then
          ProcessWindows2(29, (Idx11 + 5), 78, (Idx11 + 5), ConfFlag36Value, 32)
        else
          ProcessWindows2((Val11 + 29), (Idx11 + 5), (Val11 + 52), (Idx11 + 5), ConfFlag36Value, 32);
      end;
    end;
    if (FileFlag11Value=0) then
    begin
      WriteColourAt(30, (ScreenRowsValue - 2), ConfFlag33Value, RepeatChar(196, 48));
      if (Val7<>0) then
        WriteColourAt((76 - Val7), (ScreenRowsValue - 2), ConfFlag37Value, ' '+Temp11+' ');
    end;
    PositionFileMgr(1);
  end;
  { Write the text in the active window. }
  procedure DrawFileMgr4;
  begin
    MainFlag18Value := ConfFlag35Value;
    for ConfNum7Index := 1 to 26 do
    begin
      if (not NumFmtCallDos2(ConfNum7Value)) then
        WriteAt(((ConfNum7Index*2) + 22), 1, ' '+chr((ConfNum7Index + 64))+' ')
      else
        WriteAt(((ConfNum7Index*2) + 22), 1, ' '+chr((ConfNum7Index + 96))+' ');
    end;
    for ConfNum7Index := 1 to 26 do
    begin
      if (Buf22[ConfNum7Index]<>0) then
        PutCellAttr(((ConfNum7Index*2) + 23), 1, ConfFlag36Value);
    end;
    Val10 := 0;
    if ((pos(':', FileFlag12Text)=2) and (FileFlag13Value in [65..90])) then
    begin
      PutCellAttr((((FileFlag13Value - 65)*2) + 25), 1, ConfFlag37Value);
      Val10 := FileFlag13Value;
    end;
    if ((pos(':', FileFlag14Text)=2) and (FileBuf13Value in [65..90])) then
    begin
      MainFlag18Value := ConfFlag37Value;
      WriteAt((((FileBuf13Value - 65)*2) + 24), 1, 'ú');
      WriteAt((((FileBuf13Value - 65)*2) + 26), 1, 'ú');
    end;
  end;
  { Write the text in the active window. }
  procedure DrawFileMgr5;
  var Temp27: TVariantFieldRec4;
  begin
    if (not NumFmtCallDos2((Val10 - 64))) then
    begin
      Total3 := DriveCapacity((Val10 - 64));
      Total5 := DriveFree((Val10 - 64));
      if (Total3<>(-1)) then
      begin
        MainFlag18Value := ConfFlag36Value;
        if (Total3<>1) then
          WriteAt(13, 4, StrUtilCopyText3(Total3, 14))
        else
          WriteAt(13, 4, '      > 1 Giga');
        if (Total5<>1) then
          WriteAt(13, 5, StrUtilCopyText3(Total5, 14))
        else
          WriteAt(13, 5, '      > 1 Giga');
      end;
    end
    else
    begin
      MainFlag18Value := ConfFlag36Value;
      HostNumValue := (Val10 - 65);
      SetNumFmt(NumFmtCallDos6, Temp27.Val4);
      HostNum2Count := (((Temp27.Val5 + (longint(Temp27.Val4) * 60)) * 75) * word(NumFmtCallDos5(0)));
      WriteAt(13, 4, ' App.  '+NumberField((HostNum2Count div 1000000), 4)+' MB');
      WriteAt(13, 5, '        CD-ROM');
    end;
  end;
  { Start the directory search. }
  function FileMgrFindFileFiles(Temp21: byte): boolean;
  begin
    FileMgrFindFileFiles := false;
    if (((FileFlag12Value>1) and (not (FileBuf12Value in [58, 92]))) or (FileFlag12Value=0)) then
    begin
      if (FileFlag13Value=92) then
        delete(FileFlag12Text, 1, 1);
      if (Val10<>0) then
        FileFlag12View := Temp17+':\'+FileFlag12Text
      else
        FileFlag12View := copy(ProgBufText, 1, 3)+FileFlag12Text;
    end
    else
    begin
      if ((FileFlag12Value=2) and (FileBuf12Value=58)) then
        FileFlag12View := FileFlag12Text+'\';
    end;
    FileFlag12View := fexpand(FileFlag12Text);
    if ChangeDirectory(FileFlag12Text) then;
    MainFlag18Value := ConfFlag35Value;
    WriteAt(45, 3, ' Reading/Sorting ');
    for ConfNum7Index := 1 to 1024 do
      fillchar(PDataView(Addr)^.Buf3[ConfNum7Index].f, 23, 0);
    Idx4 := 0;
    findfirst(FileFlag12Text+'*.*', 8, SearchRec(ConfBuf11View));
    if (DosStatus=0) then
      Temp10 := TrimChars(FidoFlag14Text, [46])
    else
      Val7 := 0;
    findfirst(FileFlag12Text+'*.*', 55, SearchRec(ConfBuf11View));      { Start the directory search. }
    if ((DosStatus=0) or (DosStatus=18)) then
    begin
      while ((DosStatus=0) and (Num16<1024)) do
      begin
        if ((FileBuf16Value<>46) and ((HostFlag2Value and 16)=16)) then
        begin
          inc(Idx4);
          PDataView(Addr)^.Buf7[Idx4].f := HostFlag2Value;
          PDataView(Addr)^.Buf8[Idx4].f := DialLong2Count;
          PDataView(Addr)^.Buf11[Idx4].f := HelpLong2Count;
          PDataView(Addr)^.Buf13[Idx4].f := FidoFlag14Text;
        end;
        findnext(SearchRec(ConfBuf11View));
      end;
      findfirst(FileFlag12Text+FileBuf7Text, 39, SearchRec(ConfBuf11View));
      while ((DosStatus=0) and (Num16<1024)) do
      begin
        inc(Idx4);
        PDataView(Addr)^.Buf7[Idx4].f := HostFlag2Value;
        PDataView(Addr)^.Buf8[Idx4].f := DialLong2Count;
        PDataView(Addr)^.Buf11[Idx4].f := HelpLong2Count;
        PDataView(Addr)^.Buf13[Idx4].f := FidoFlag14Text;
        findnext(SearchRec(ConfBuf11View));
      end;
      if (Idx4=1024) then
        ShowErrorMessage('Maximum '+LongStr(1024)+' files was reached', 1);
      ScanFileMgr;
      WriteColourAt(45, 3, ConfFlag33Value, RepeatChar(196, 17));
      if (Temp21<>0) then
      begin
        DrawFileMgr4;
        DrawFileMgr5;
        DrawFileMgr3;
      end;
      FileMgrFindFileFiles := true;
    end
    else
    begin
      if (DosStatus<>18) then
        ShowErrorMessage(FormatDialogsError(DosStatus), 1);
    end;
  end;
  { Set the file selection. }
  procedure SetFileMgr(Temp21: byte);
  begin
    if (not FileMgrFindFileFiles(Temp21)) then
    begin
      FileFlag12View := AddBackslash(ShellDirectoryText);
      if (not FileMgrFindFileFiles(Temp21)) then;
    end;
    DrawFileMgr4;
  end;
  { Allow for the current screen height. }
  procedure RunFileMgr3;
  begin
    if (FileNum8Index>1) then
    begin
      FileMgrUnpackDate(FileNum8Index, FileNum6Index);
      dec(FileNum8Index);
      dec(FileNum6Index);
      PositionFileMgr(1);
    end
    else
    begin
      if (FileNum6Index>1) then
      begin
        FileMgrUnpackDate(FileNum8Index, FileNum6Index);
        if (FileFlag11Value<>0) then
        begin
          if (FileFlag10Value=0) then
            DispatchWindows(2, 29, 6, 52, (ScreenRowsValue - 3), 1, ConfFlag35Value)
          else
            DispatchWindows(2, 55, 6, 78, (ScreenRowsValue - 3), 1, ConfFlag35Value);
        end
        else
          DispatchWindows(2, 29, 6, 78, (ScreenRowsValue - 3), 1, ConfFlag35Value);
        dec(FileNum6Index);
        FileMgrUnpackDate(FileNum8Index, FileNum6Index);
        PositionFileMgr(1);
      end;
    end;
  end;
  { Allow for the current screen height. }
  procedure RunFileMgr4;
  begin
    if (longint(FileNum6Index)<Num16) then
    begin
      if (Val9>FileNum8Index) then
      begin
        FileMgrUnpackDate(FileNum8Index, FileNum6Index);
        inc(FileNum8Index);
        inc(FileNum6Index);
        PositionFileMgr(1);
      end
      else
      begin
        FileMgrUnpackDate(FileNum8Index, FileNum6Index);
        if (FileFlag11Value<>0) then
        begin
          if (FileFlag10Value=0) then
            DispatchWindows(1, 29, 6, 52, (ScreenRowsValue - 3), 1, ConfFlag35Value)
          else
            DispatchWindows(1, 55, 6, 78, (ScreenRowsValue - 3), 1, ConfFlag35Value);
        end
        else
          DispatchWindows(1, 29, 6, 78, (ScreenRowsValue - 3), 1, ConfFlag35Value);
        inc(FileNum6Index);
        FileMgrUnpackDate(FileNum8Index, FileNum6Index);
        PositionFileMgr(1);
      end;
    end;
  end;
  { Paint file mgr. }
  procedure PaintFileMgr;
  begin
    ColourRect(8, 15, 26, 15, ConfFlag35Value);
    case InfoFlag126Value of
      1:
        ColourRect(8, 15, 10, 15, ConfFlag37Value);
      2:
        ColourRect(12, 15, 14, 15, ConfFlag37Value);
      3:
        ColourRect(16, 15, 19, 15, ConfFlag37Value);
      4:
        ColourRect(21, 15, 23, 15, ConfFlag37Value);
      5:
        ColourRect(25, 15, 26, 15, ConfFlag37Value);
    end;
  end;
  { Check the file operation. }
  procedure FileMgrAssignFile(Temp21: integer);
  var padL: array[1..2] of byte;
  begin
    assign(ConfBuf10View, FileFlag12Text+PString(@PDataView(Addr)^.Buf12[Temp21].f)^);
    erase(ConfBuf10View);
    if (ioresult<>0) then
      ShowErrorMessage('Could not delete: '+PString(@PDataView(Addr)^.Buf12[Temp21].f)^, 1);
    if (longint(FileNum6Index)>Num16) then
      FileNum6Index := Idx4;
    if (longint(FileNum8Index)>Num16) then
      FileNum8Index := Idx4;
    if (FileNum8Index=0) then
      FileNum8Index := 1;
    if (FileNum6Index=0) then
      FileNum6Index := 1;
  end;
  { Save the screen for the dialogue. }
  procedure FileMgrGetDirectoryDrive;
  var Temp27: TVariantFieldRec5;
    Val13: byte;
  begin
    FileFlag15Text := LongStr(InfoNum21Count);
    ConfNum8Index := ShowTermUtil2(FileFlag15Value, 'Warn below value', 18, ConfigCharsView);
    if ((ConfNum8Index<>27) and (word(ConfNum8Index)<>65535)) then
      InfoNum21Count := StrUtilParseNumber(FileFlag15Text)
    else
      exit;
    FileFlag15Text := '30';
    ConfNum8Index := ShowTermUtil2(FileFlag15Value, 'Delay seconds', 16, ConfigCharsView);
    if ((ConfNum8Index<>27) and (word(ConfNum8Index)<>65535)) then
      Val13 := StrUtilParseNumber(FileFlag15Text)
    else
      exit;
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), ScreenRowsValue, HelpFlag2Value, HelpFlag2Value, 0, 0,
  HelpFlag3Value, '');
    for ConfNum7Index := 2 to 25 do
    begin
      WriteAt(1, ConfNum7Value, '³');
      WriteAt(80, ConfNum7Value, '³');
    end;
    WriteAt(1, 1, 'Õ');
    WriteAt(80, 1, '¸');
    WriteAt(2, 1, 'Drive  Size          Free  Current dir  Total             Free');
    repeat
      InfoFlag169Value := 0;
      IrqPFlag2Value := 0;
      NodeNum2Value := 0;
      MainFlag18Value := HelpFlag3Value;
      for ConfNum7Index := 3 to 26 do
      begin
        WriteAt(4, (ConfNum7Index - 1), chr((ConfNum7Index + 64)));
        if NumFmtCallDos2(ConfNum7Value) then
        begin
          HostNumValue := (ConfNum7Index - 1);
          SetNumFmt(NumFmtCallDos6, Temp27.Val4);
          HostNum2Count := (((Temp27.Val5 + (longint(Temp27.Val4) * 60)) * 75) * word(NumFmtCallDos5(0)));
          WriteColourAt(7, (ConfNum7Index - 1), HelpFlag3Value, 'CD-ROM  App. '+NumberField((HostNum2Count div 1000000),
  4)+' MB');
          getdir(ConfNum7Value, FileFlag15Text);
          WriteAt(29, (ConfNum7Index - 1), FileFlag15Text);
        end
        else
        begin
          if ((Buf22[ConfNum7Index]<>0) and (DriveCapacity(ConfNum7Value)<>(-1))) then
          begin
            if (DriveCapacity(ConfNum7Value)=1) then
            begin
              WriteAt(6, (ConfNum7Index - 1), '>1 Giga');
              IrqPFlag2Value := 1;
            end
            else
              WriteAt(8, (ConfNum7Index - 1), NumberField((DriveCapacity(ConfNum7Value) div 1000000), 4)+'M');
            DialLongCount := DriveFree(ConfNum7Value);
            if (DialLongCount<InfoNum21Count) then
            begin
              MainFlag18Value := (HelpFlag3Value or 128);
              InfoFlag169Value := 1;
            end
            else
              MainFlag18Value := HelpFlag3Value;
            if (DialLongCount=0) then
            begin
              WriteAt(20, (ConfNum7Index - 1), '>1 Giga');
              NodeNum2Value := 1;
            end
            else
              WriteAt(13, (ConfNum7Index - 1), StrUtilCopyText3(DialLongCount, 14));
            MainFlag18Value := HelpFlag3Value;
            getdir(ConfNum7Value, FileFlag15Text);
            FileFlag16Text := AddBackslash(FileFlag15Text)+'.';
            if CanonicalPath(FileFlag16Text) then
              FileFlag15Text := FileFlag16Text;
            WriteAt(29, (ConfNum7Index - 1), FileFlag15Text);
          end;
        end;
      end;
      HostNum2Count := 0;
      PhonLong17Count := 0;
      for ConfNum7Index := 3 to 26 do
      begin
        if (Buf22[ConfNum7Index]<>0) then
        begin
          DialLongCount := DriveCapacity(ConfNum7Value);
          HostLong2Count := DriveFree(ConfNum7Value);
          inc(HostNum2Count, DialLongCount);
          inc(PhonLong17Count, HostLong2Count);
          Buf22[ConfNum7Index] := 0;
          for ConfNum8Index := 3 to 26 do
          begin
            if ((Buf22[ConfNum8Index]<>0) and (DriveFree(ConfNum8Value)=HostLong2Count)) then
              Buf22[ConfNum8Index] := 0;
          end;
        end;
      end;
      if (IrqPFlag2Value<>0) then
        WriteAt(49, 1, '>1 Giga')
      else
        WriteAt(49, 1, NumberField((HostNum2Count div 1000000), 5)+'M');
      if (NodeNum2Value<>0) then
        WriteAt(65, 1, '>1 Giga')
      else
        WriteAt(65, 1, StrUtilCopyText3(PhonLong17Count, 14));
      if ((ScreenRowsValue>25) and ((IrqPFlag2Value<>0) or (NodeNum2Value<>0))) then
        WriteColourAt(22, 26, HelpFlag2Value, '(OS fails to report larger than 1 Giga)');
      if (InfoFlag169Value<>0) then
      begin
        for ConfNum7Index := 1 to 3 do
          ShowTermUtilTransfer(3);
      end;
      MainFlag18Value := HelpFlag2Value;
      StartClock(7);                                                    { Mark the start of the interval. }
      while ((Val13>ElapsedSecs(7)) and (KeyReady=0)) do
        RunTaskEnv2;
      for ConfNum7Index := 3 to 26 do
      begin
        if (DriveCapacity(ConfNum7Value)<>(-1)) then
          Buf22[ConfNum7Index] := 1
        else
          Buf22[ConfNum7Index] := 0;
      end;
    until (KeyReady<>0);
    ScanWinPick;
    CloseWindow;
  end;
  { Allocate the work area. }
  procedure FileMgrAllocBuffer;
  begin
    FileNumValue := 0;
    if (maxavail>8548) then
    begin
      getmem(Addr3, 6500);
      Val8 := 0;
      if TermUtilAssignFile('TERMINAT.EXT') then
      begin
  {$I+}      while ((not eof(DialBuf39File)) and (Val8<100)) do{$I-}
        begin
          {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
          if ((FileFlag15Value<>0) and ((UIFlag43Value<>37) and (NodeFlag7Value=58))) then
          begin
            inc(Val8);
            PDataView(Addr3)^.Buf5[Val8].f := UpperString(TrimRight(copy(FileFlag15Text, 1, 3)));
            PDataView(Addr3)^.Buf9[Val8].f := StrUtilCopyText6(FileFlag15Text, 5);
            FileFlag15Text := WordAt(PString(@PDataView(Addr3)^.Buf10[Val8].f)^, 1);
            if ((FileFlag15Value<>0) and ((UIFlag43Value<>92) and ((UIFlag44Value<>58) and (pos('\',
  FileFlag15Text)<>0)))) then
              PDataView(Addr3)^.Buf9[Val8].f := ProgBuf2Text+PString(@PDataView(Addr3)^.Buf10[Val8].f)^;
          end;
        end;
        close(DialBuf39File);
        UINum17Index := ioresult;
        FileNumValue := 1;
      end;
    end;
  end;
  { Allow for the current screen height. }
  procedure DrawFileMgrName;
  begin
    MainFlag18Value := ConfFlag33Value;
    if (FileFlag11Value<>0) then
    begin
      WriteAt(28, 5, 'Ã´ Ã'+RepeatChar(196, 21)+'ÂÂ'+RepeatChar(196, 21)+'´ Ã´');
      for ConfNum7Word := 6 to (ScreenRowsValue - 3) do
        WriteAt(53, ConfNum7Value, '³³');
      WriteAt(30, (ScreenRowsValue - 2), RepeatChar(196, 48));
      WriteAt(53, (ScreenRowsValue - 2), 'ÁÁ');
      PutCellAttr(30, 5, ConfFlag36Value);
      PutCellAttr(77, 5, ConfFlag36Value);
      WriteColourAt(30, 4, ConfFlag35Value, 'Name              Size    Name              Size');
    end
    else
    begin
      WriteAt(28, 5, 'Ã'+RepeatChar(196, 50)+'´');
      WriteAt(76, 5, '´ Ã');
      WriteAt(53, (ScreenRowsValue - 2), 'ÄÄ');
      WriteColourAt(30, 4, ConfFlag35Value, 'Name          Date      Time     Size Attr  -=> ');
    end;
    DrawFileMgr2;
  end;
  { Set the file selection. }
  procedure SetFileMgr2;
  begin
    if (FileFlag11Value<>0) then
    begin
      FileFlag10Flag := (FileFlag10Value=0);
      ProcessFileMgr;
      SetFileMgr(1);
      PositionFileMgr(0);
      FileFlag10Flag := (FileFlag10Value=0);
      ProcessFileMgr;
      SetFileMgr(1);
    end
    else
    begin
      ProcessFileMgr;
      SetFileMgr(0);
      ProcessFileMgr;
      SetFileMgr(1);
    end;
  end;
  { Call the file selection. }
  procedure RunFileMgr5;
  var Total7: longint;
    Total8: longint;
    Total9: longint;
    { Start the directory search. }
    procedure FileMgrFindFileDirectory(Temp18: TStr79);
    var Temp28: TVariantFieldRec6;
      Total10: longint;
      Total11: longint;
    begin
      inc(Total7, 1);
      {$I+}write('                       '+StripBackslash(fexpand(Temp18))); {$I-}
      findfirst(Temp18+'*.*', 63, SearchRec(ConfBuf11View));
      Total10 := 0;
      Total11 := 0;
      while ((DosStatus=0) and (KeyReady=0)) do
      begin
        if ((HostFlag2Value and 16)<>16) then
        begin
          inc(Total10, HelpLong2Count);
          inc(Total11, 1);
        end;
        findnext(SearchRec(ConfBuf11View));
      end;
      {$I+}writeln(chr(13), StrUtilCopyText3(Total10, 14)+' '+NumberField(Total11, 5)); {$I-}
      inc(Total8, Total10);
      inc(Total9, Total11);
      findfirst(Temp18+'*.*', 63, SearchRec(Temp28.Temp7));
      while ((DosStatus=0) and (KeyReady=0)) do
      begin
        if ((Temp28.Temp8<>'.') and ((Temp28.Temp8<>'..') and ((Temp28.Val6 and 16)=16))) then
          FileMgrFindFileDirectory(Temp18+Temp28.Temp8+'\');
        findnext(SearchRec(Temp28.Temp7));
      end;
    end;
  begin
    StartClock(6);                                                      { Mark the start of the interval. }
    OpenWindow(1, 1, ScreenColsValue, ScreenRowsValue, ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value,
  ' Size of directory and sub directories (Preorder) ');
    Total9 := 0;
    Total8 := 0;
    Total7 := 0;
    WriteColourAt(0, 2, ConfFlag33Value, 'Ã'+RepeatChar(196, (ScreenColsValue - 2))+'´');
    WriteColourAt(11, 1, ConfFlag37Value, 'Size Files   Path');
    WriteColourAt(30, 1, ConfFlag36Value, FileFlag12Text);
    inc(StarFlag25Index, 512);
    MoveCursor(1, 1);
    MainFlag18Value := ConfFlag35Value;
    FileMgrFindFileDirectory(FileFlag12Text);
    MainFlag18Value := (ConfFlag37Value or 128);
    if (KeyReady<>0) then
    begin
      {$I+}writeln('    Terminated'); {$I-}
    end;
    MainFlag18Value := ConfFlag36Value;
    {$I+}writeln(#10+StrUtilCopyText3(Total8, 14)+' '+NumberField(Total9, 5)+'   ', (Total8 div 1048576),
  ' mb (1048k)   ', (Total8 div
  1024000), ' mb (1024k)   ', (Total8 div 1000000), ' mb (1000k)'); {$I-}
    {$I+}writeln('                       Searched ', Total7, ' directories in ', ElapsedSecs(6), ' seconds'); {$I-}
    if (FileNum16Index=0) then
      FileNum16Index := 1;
    {$I+}writeln('                       Transfer time '+PadTermUtil((Total8 div FileNum16Word))+' with '+LongStr(
  FileNum16Word)+
  ' Characters Per Second'); {$I-}
    ScanWinPick;
    LastKeyIndex := ReadKeyCode;
    CloseWindow;
  end;
  { Call the file selection. }
  procedure RunFileMgr6;
  var Temp29: file;
    Total12: longint;
    Total13: longint;
    Total14: longint;
    { Start the directory search. }
    procedure FileMgrFindFileDirectory2(Temp18: TStr79);
    var Temp28: TVariantFieldRec7;
      Total10: longint;
      Total11: longint;
    begin
      findfirst(Temp18+'*.*', 63, SearchRec(Temp28.Temp7));
      while ((DosStatus=0) and (KeyReady=0)) do
      begin
        if ((Temp28.Temp8<>'.') and ((Temp28.Temp8<>'..') and ((Temp28.Val6 and 16)=16))) then
          FileMgrFindFileDirectory2(Temp18+Temp28.Temp8+'\');
        findnext(SearchRec(Temp28.Temp7));
      end;
      inc(Total12, 1);
      {$I+}write(RepeatChar(32, 23)+StripBackslash(fexpand(Temp18))); {$I-}
      Total10 := 0;
      Total11 := 0;
      findfirst(Temp18+'*.*', 63, SearchRec(ConfBuf11View));
      while ((DosStatus=0) and (KeyReady=0)) do
      begin
        assign(Temp29, Temp18+FidoFlag14Text);
        setfattr(Temp29, 32);
        if (ioresult<>0) then;
        if ((HostFlag2Value and 16)<>16) then
        begin
          inc(Total10, HelpLong2Count);
          inc(Total11, 1);
          erase(Temp29);
          if (ioresult<>0) then;
        end
        else
        begin
          if ((FidoFlag14Text<>'.') and ((FidoFlag14Text<>'..') and ((HostFlag2Value and 16)=16))) then
          begin
            rmdir(Temp18+FidoFlag14Text);
            if (ioresult<>0) then;
          end;
        end;
        findnext(SearchRec(ConfBuf11View));
      end;
      {$I+}writeln(chr(13), StrUtilCopyText3(Total10, 14)+' '+NumberField(Total11, 5)); {$I-}
      inc(Total13, Total10);
      inc(Total14, Total11);
    end;
  begin
    InfoFlag169Value := 0;
    ConfNum7Index := 0;
    findfirst(FileFlag12Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^+'\*.*', 63, SearchRec(ConfBuf11View));
    while (DosStatus=0) do
    begin
      if ((FidoFlag14Text<>'.') and (FidoFlag14Text<>'..')) then
        inc(ConfNum7Index);
      findnext(SearchRec(ConfBuf11View));
    end;
    if (ConfNum7Index=0) then
    begin
      if (ConfirmChoice('Remove empty directory ?', 0, 1)<>0) then
      begin
        rmdir(FileFlag12Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^);
        UINum17Index := ioresult;
        if (UINum17Index<>0) then
          ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
      end;
    end
    else
    begin
      InfoFlag169Value := ConfirmChoice(PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^+
  ' has entries, kill all sub-directories ?', 0, 0);
      if (InfoFlag169Value<>0) then
        InfoFlag169Value := ConfirmChoice('Are you sure ?', 0, 0);
      if (InfoFlag169Value<>0) then
      begin
        StartClock(6);                                                  { Mark the start of the interval. }
        OpenWindow(1, 1, ScreenColsValue, ScreenRowsValue, ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value,
  ' Size of directory and sub directories (Postorder) ');
        Total14 := 0;
        Total13 := 0;
        Total12 := 0;
        WriteColourAt(0, 2, ConfFlag33Value, 'Ã'+RepeatChar(196, (ScreenColsValue - 2))+'´');
        WriteColourAt(11, 1, ConfFlag37Value, 'Size Files   Path');
        WriteColourAt(30, 1, ConfFlag36Value, FileFlag12Text);
        inc(StarFlag25Index, 512);
        MoveCursor(1, 1);
        MainFlag18Value := ConfFlag35Value;
        FileMgrFindFileDirectory2(FileFlag12Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^+'\');
        MainFlag18Value := (ConfFlag37Value or 128);
        if (KeyReady<>0) then
        begin
          {$I+}writeln('    Terminated'); {$I-}
        end
        else
        begin
          rmdir(FileFlag12Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^);
          UINum17Index := ioresult;
          if (UINum17Index<>0) then
            ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
        end;
        MainFlag18Value := ConfFlag36Value;
        {$I+}writeln(#10+StrUtilCopyText3(Total13, 14)+' '+NumberField(Total14, 5)+'   ', (Total13 div 1048576),
  ' mb (1048k)   ', (Total13 div
  1024000), ' mb (1024k)   ', (Total13 div 1000000), ' mb (1000k)'); {$I-}
        {$I+}writeln('                       Killed ', Total12, ' directories in ', ElapsedSecs(6), ' seconds'); {$I-}
        ScanWinPick;
        LastKeyIndex := ReadKeyCode;
        CloseWindow;
      end;
    end;
  end;
  { Confirm Delete. }
  function FileMgrAllocBufferFiles(Temp21: string): byte;
  var Val14: byte;
    Val15: byte;
    Temp30: TStr3;
    Temp31: string absolute Temp30;
    Temp32: TStr3;
    Temp33: string absolute Temp32;
    Buf23: array[0..32759] of byte absolute Temp30;
    Buf24: array[0..32759] of byte absolute Temp32;
  begin
    FileMgrAllocBufferFiles := 0;
    Temp21 := Temp21+'  ';
    Temp21 := copy(Temp21, 1, 3);
    for Val14 := 1 to Val8 do
    begin
      Temp30 := PadRight(PString(@PDataView(Addr3)^.Buf4[Val14].f)^, 3);
      Temp32 := Temp21;
      for Val15 := 1 to 3 do
      begin
        if (Buf23[Val15]=63) then
          Buf24[Val15] := 63;
      end;
      if (Temp33=Temp31) then
      begin
        FileMgrAllocBufferFiles := Val14;
        exit;
      end;
    end;
  end;
begin
  Idx2 := 0;
  Total := 0;
  Total3 := 0;
  Total5 := 0;
  Idx4 := 0;
  Idx3 := 0;
  Total2 := 0;
  Total4 := 0;
  Total6 := 0;
  Idx5 := 0;
  LastKeyIndex := 0;
  if (maxavail>63488) then
  begin
    getmem(Addr, 23552);                                                { Allocate the work area. }
    getmem(Addr2, 23552);
  end
  else
  begin
    ShowErrorMessage('Need more memory for filemanager', 1);
    exit;
  end;
  OpenWindow(1, 1, ScreenColsValue, ScreenRowsValue, ConfFlag33Value, ConfFlag35Value, 0, 0, ConfFlag34Value, '');
  if (Arg<>0) then
    FileFlag15Text := ' Select files to upload '
  else
    FileFlag15Text := ' File manager ';
  OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), ScreenRowsValue, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, FileFlag15Text);
  WriteColourAt(1, 0, ConfFlag34Value, ConfFlag6Ch+' Terminate (C) 1992-94 by Bo Bendtsen '+ConfFlag5Ch);
  PutCellAttr(1, 0, ConfFlag33Value);
  PutCellAttr(40, 0, ConfFlag33Value);
  RunWindows4;
  DrawTermUtil(0, (ScreenRowsValue - 1));
  MainFlag18Value := ConfFlag33Value;
  WriteAt(28, (ScreenRowsValue - 2), 'À'+RepeatChar(196, 50)+'Ù');
  WriteAt(0, 3, 'Ã'+RepeatChar(196, 78)+'´');
  for ConfNum7Word := 4 to (ScreenRowsValue - 3) do
    WriteAt(28, ConfNum7Value, '³');
  WriteAt(28, 3, 'Â');
  WriteAt(0, 9, 'Ã'+RepeatChar(196, 27)+'´');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Ctrl+drive to change:');
  ColourRect(2, 1, 11, 1, ConfFlag37Value);
  WriteAt(2, 2, 'Mask:              Path:');
  PutCellAttr(5, 2, ConfFlag37Value);
  PutCellAttr(21, 2, ConfFlag37Value);
  WriteAt(2, 4, 'Disk size');
  WriteAt(2, 5, 'Disk free');
  WriteAt(2, 6, 'Selected');
  WriteAt(2, 7, 'Bytes');
  WriteAt(2, 8, 'Transfer time =>');
  if (Arg<>0) then
  begin
    WriteAt(2, 10, 'Enter Start uploading');
    ColourRect(2, 10, 6, 10, ConfFlag37Value);
  end;
  WriteAt(2, 11, #27#26'.\  Directory commands');
  ColourRect(3, 11, 5, 11, ConfFlag37Value);
  WriteAt(2, 12, '+-*   All  Space (Un)Tag');
  ColourRect(13, 12, 17, 13, ConfFlag37Value);
  ColourRect(3, 12, 4, 12, ConfFlag37Value);
  WriteAt(2, 13, 'TAB   Change to window');
  ColourRect(3, 13, 4, 13, ConfFlag37Value);
  WriteAt(2, 14, 'T     CPS estimate');
  WriteAt(2, 15, 'Sort  Nam/Ext/Date/Siz/No ');
  ColourRect(2, 11, 2, 15, ConfFlag37Value);
  PutCellAttr(14, 14, ConfFlag37Value);
  WriteAt(2, 16, 'Copy');
  WriteAt(2, 17, 'Move');
  WriteAt(2, 18, 'Rename');
  WriteAt(2, 19, 'Delete');
  WriteAt(2, 20, 'Attributes');
  WriteAt(2, 21, 'Jump to DOS');
  ColourRect(2, 16, 2, 21, ConfFlag37Value);
  WriteAt(2, 22, 'Compare menu');
  PutCellAttr(13, 22, ConfFlag37Value);
  if (MainNum3Value=0) then
  begin
    WriteAt(2, 23, 'Send name');
    PutCellAttr(7, 23, ConfFlag37Value);
  end;
  ConfNum7Index := 16;
  ConfNum8Index := 16;
  if (ScreenRowsValue>=34) then
  begin
    ConfNum7Index := 2;
    ConfNum8Index := 24;
  end;
  WriteAt(ConfNum7Value, ConfNum8Value, 'Dir size');
  WriteAt(ConfNum7Value, (ConfNum8Index + 1), 'View');
  WriteAt(ConfNum7Value, (ConfNum8Index + 2), 'Edit');
  WriteAt(ConfNum7Value, (ConfNum8Index + 3), 'File Find');
  WriteAt(ConfNum7Value, (ConfNum8Index + 4), 'Windows');
  WriteAt(ConfNum7Value, (ConfNum8Index + 5), 'Disk info');
  WriteAt(ConfNum7Value, (ConfNum8Index + 6), 'Extensions');
  WriteAt(ConfNum7Value, (ConfNum8Index + 7), 'DOS command');
  PutCellAttr((ConfNum7Index + 6), ConfNum8Value, ConfFlag37Value);
  ColourRect(ConfNum7Value, (ConfNum8Index + 1), ConfNum7Value, (ConfNum8Index + 4), ConfFlag37Value);
  ColourRect((ConfNum7Index + 1), (ConfNum8Index + 5), (ConfNum7Index + 1), (ConfNum8Index + 7), ConfFlag37Value);
  PaintFileMgr;
  DrawFileMgrName;
  Val9 := (ScreenRowsValue - 8);
  FileNum16Index := InfoNum23Index;
  FileMgrAllocBuffer;
  if (MainNum3Value<>0) then
    FileFlag12View := AddBackslash(ShellDirectoryText);
  if (Arg<>0) then
  begin
    if (FileFlag10Value<>0) then
      ProcessFileMgr;
    FileFlag10Value := 0;
    if (SetuFlag29Value=0) then
      FileFlag12View := AddBackslash(ShellDirectoryText)
    else
    begin
      if ((FileFlag9Value<>92) and (FileBuf10Value<>58)) then
        FileFlag12View := ProgBuf2Text+SetuFlag29Text
      else
        FileFlag12View := SetuFlag29Text;
    end;
  end;
  SetFileMgr2;
  fillchar(Temp16.Temp5, 26, 0);
  Temp16.Val2 := 1;
  Temp16.Val3 := 1;
  for HostNum2Count := 3 to 26 do
  begin
    PhonLong17Count := (longint(1) shl HostNum2Count);
    if ((InfoLong5Count and PhonLong17Count)<>0) then
    begin
      if (DriveCapacity(HostNum2Value)<>(-1)) then
        Buf22[HostNum2Index] := 1
      else
        Buf22[HostNum2Index] := 0;
    end;
  end;
  DrawFileMgr4;
  repeat
    StartClock(6);                                                      { Mark the start of the interval. }
    HelpFlagValue := 1;
    while (KeyReady=0) do
    begin
      if ((SetuNum5Word>0) and (SetuNum5Word<ElapsedSecs(6))) then
        RunTermUI7;
      RunTaskEnv2;
    end;
    LastKeyIndex := ReadKeyCode;
    if ((LastKeyWord>=1) and ((LastKeyWord<=26) and GetWinPick3)) then
    begin
      getdir(LastKeyValue, FileFlag12View);
      FileFlag12View := AddBackslash(FileFlag12Text);
      FileFlag3Value := 0;
      FileNum6Index := 1;
      FileNum8Index := 1;
      SetFileMgr(1);
      LastKeyIndex := 0;
    end
    else
    begin
      if ((Arg<>0) and ((LastKeyIndex=13) and ((PDataView(Addr)^.Buf7[FileNum6Index].f and 16)=16))) then
      begin
        ConfNum7Index := 0;
        for ConfNum8Word := 1 to Num16 do
        begin
          if (PDataView(Addr)^.Buf3[ConfNum8Index].f<>0) then
            inc(ConfNum7Index);
        end;
        if (ConfNum7Index=0) then
          LastKeyIndex := 0;
      end
      else
      begin
        if ((Val8>0) and ((Arg=0) and ((LastKeyIndex=13) and ((PDataView(Addr)^.Buf7[FileNum6Index].f and 16)<>16)))) then
        begin
          ConfNum7Index := pos('.', PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^);
          if (ConfNum7Index<>0) then
          begin
            FileFlag15Text := copy(PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^, (ConfNum7Index + 1), 3);
            ConfNum8Index := FileMgrAllocBufferFiles(FileFlag15Text);
            if (ConfNum8Index<>0) then
            begin
              FileFlag15Text := PString(@PDataView(Addr3)^.Buf10[ConfNum8Index].f)^;
              FileBuf15View2 := PString(@PDataView(Addr2)^.Buf12[FileNum7Index].f)^;
              FidoBuf11View2 := PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^;
              NodeFlag9View := StripBackslash(FileFlag14Text);
              FidoBuf12View := StripBackslash(FileFlag12Text);
              KeysBuf3View := FileFlag12Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^;
              ChangeDirectory(FileFlag12Text);
              if RunExternalProgram('', PString(@PDataView(Addr3)^.Buf10[ConfNum8Index].f)^, 0, 0, 0) then;
              getdir(0, FileFlag12View);
              FileFlag12View := AddBackslash(FileFlag12Text);
              SetFileMgr2;
            end;
          end;
        end
        else
        begin
          if ((LastKeyIndex<>27) and (LastKeyIndex<>13)) then
          begin
            if ((Num16>0) and (LastKeyWord>256)) then
            begin
              for ConfNum7Index := 1 to 26 do
              begin
                if (LetterScansBuffer[ConfNum7Index]=(LastKeyIndex - 256)) then
                begin
                  DialFlag34Value := (ConfNum7Index + 64);
                  ConfNum8Index := (FileNum6Index + 1);
                  while ((PDataView(Addr)^.Buf14[ConfNum8Index].f<>DialFlag34Value) and (ConfNum8Word<=Num16)) do
                    inc(ConfNum8Index);
                  if (ConfNum8Word>Num16) then
                  begin
                    ConfNum8Index := 1;
                    while ((PDataView(Addr)^.Buf14[ConfNum8Index].f<>DialFlag34Value) and (ConfNum8Word<=Num16)) do
                      inc(ConfNum8Index);
                  end;
                  if ((Idx4 + 1)<>ConfNum8Index) then
                  begin
                    FileNum6Index := ConfNum8Index;
                    DrawFileMgr3;
                  end;
                  ConfNum7Index := 26;
                  LastKeyIndex := 0;
                end;
              end;
            end;
            case LastKeyWord of
              328:
                RunFileMgr3;
              336:
                RunFileMgr4;
              329:
              begin
                if (FileNum6Index>1) then
                begin
                  dec(FileNum6Index, Val9);
                  if (FileNum6Index<1) then
                    FileNum6Index := 1;
                  FileNum8Index := 1;
                  DrawFileMgr3;
                end;
              end;
              337:
              begin
                if (longint(FileNum6Index)<Num16) then
                begin
                  inc(FileNum6Index, Val9);
                  if (longint(FileNum6Index)>Num16) then
                    FileNum6Index := Idx4;
                  if (Val9<Num16) then
                    FileNum8Index := Val9
                  else
                    FileNum8Index := Idx4;
                  DrawFileMgr3;
                end;
              end;
              327:
              begin
                if (FileNum6Index>1) then
                begin
                  FileNum6Index := 1;
                  FileNum8Index := 1;
                  DrawFileMgr3;
                end;
              end;
              335:
              begin
                if (longint(FileNum6Index)<Num16) then
                begin
                  if (Val9<Num16) then
                    FileNum8Index := Val9
                  else
                    FileNum8Index := Idx4;
                  FileNum6Index := Idx4;
                  DrawFileMgr3;
                end;
              end;
              331:
              begin
                if ((FileFlag12Value>3) or ((FileFlag12Value<>0) and (FileBuf12Value<>58))) then
                begin
                  ConfNum7Index := (FileFlag12Value - 1);
                  while ((ConfNum7Word>1) and (not (FileFlag12Buffer[(ConfNum7Index - 1)] in [58, 92]))) do
                    dec(ConfNum7Index);
                  FileFlag15Text := StripBackslash(copy(FileFlag12Text, ConfNum7Index, 255));
                  delete(FileFlag12Text, ConfNum7Index, 255);
                  FileFlag12View := AddBackslash(FileFlag12Text);
                  FileNum6Index := 1;
                  FileNum8Index := 1;
                  SetFileMgr(0);
                  for ConfNum7Word := 1 to Num16 do
                  begin
                    if (PString(@PDataView(Addr)^.Buf12[ConfNum7Index].f)^=FileFlag15Text) then
                    begin
                      FileNum6Index := ConfNum7Index;
                      for ConfNum7Index := 1 to 8 do
                      begin
                        if (PString(@FileFlag2Buffer[ConfNum7Index].f)^=FileFlag15Text) then
                        begin
                          FileNum8Index := FileFlagBuffer[ConfNum7Index].f;
                          FileFlag2Buffer[ConfNum7Index].f := 0;
                        end;
                      end;
                      ConfNum7Index := Idx4;
                    end;
                  end;
                  DrawFileMgr3;
                end;
              end;
              333:
              begin
                if ((PDataView(Addr)^.Buf7[FileNum6Index].f and 16)=16) then
                begin
                  FileFlag12View := FileFlag12Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^+'\';
                  inc(FileFlag3Value);
                  if (FileFlag3View>8) then
                    FileFlag3Value := 1;
                  FileFlag2Buffer2[FileFlag3View].f := PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^;
                  FileFlagBuffer[FileFlag3View].f := FileNum8Value;
                  FileNum6Index := 1;
                  FileNum8Index := 1;
                  SetFileMgr(1);
                end;
              end;
              92:
              begin
                FileFlag3Value := 0;
                FileFlag12View := copy(FileFlag12Text, 1, 2)+'\';
                SetFileMgr(1);
              end;
              42:
              begin
                if (Num16>0) then
                begin
                  for ConfNum7Word := 1 to Num16 do
                  begin
                    if ((PDataView(Addr)^.Buf7[ConfNum7Index].f and 16)<>16) then
                      PDataView(Addr)^.Buf6[ConfNum7Index].f := (PDataView(Addr)^.Buf3[ConfNum7Index].f=0);
                  end;
                  DrawFileMgr3;
                end;
              end;
              43:
              begin
                if (Num16>0) then
                begin
                  for ConfNum7Word := 1 to Num16 do
                  begin
                    if ((PDataView(Addr)^.Buf7[ConfNum7Index].f and 16)<>16) then
                      PDataView(Addr)^.Buf3[ConfNum7Index].f := 1;
                  end;
                  DrawFileMgr3;
                end;
              end;
              45:
              begin
                if (Num16>0) then
                begin
                  for ConfNum7Word := 1 to Num16 do
                  begin
                    if ((PDataView(Addr)^.Buf7[ConfNum7Index].f and 16)<>16) then
                      PDataView(Addr)^.Buf3[ConfNum7Index].f := 0;
                  end;
                  DrawFileMgr3;
                end;
              end;
              271, 9:
              begin
                PositionFileMgr(0);
                FileFlag10Flag := (FileFlag10Value=0);
                ProcessFileMgr;
                DrawFileMgrName;
                PaintFileMgr;
                DrawFileMgr4;
                DrawFileMgr5;
                if (FileFlag11Value<>0) then
                begin
                  DrawFileMgr;
                  case FileFlag13Value of
                    65..66:
                      SetFileMgr(1);
                  else
                    PositionFileMgr(1);
                  end;
                end
                else
                begin
                  case FileFlag13Value of
                    65..66:
                      SetFileMgr(1);
                  else
                    DrawFileMgr3;
                  end;
                end;
                ChangeDirectory(FileFlag12Text);
              end;
              338, 32:
              begin
                if (InfoFlag6Value<>0) then
                  ShowDialogsConfiguration
                else
                begin
                  if ((Num16>0) and ((GetDialogs2(ProtFlag22Value) and (Arg<>0)) or (Arg=0))) then
                  begin
                    if ((PDataView(Addr)^.Buf7[FileNum6Index].f and 16)<>16) then
                    begin
                      PDataView(Addr)^.Buf6[FileNum6Index].f := (PDataView(Addr)^.Buf3[FileNum6Index].f=0);
                      DrawFileMgr;
                      FileMgrUnpackDate(FileNum8Index, FileNum6Index);
                      PositionFileMgr(1);
                    end;
                    if ((PDataView(Addr)^.Buf3[FileNum6Index].f<>0) and (pos('.GIF', PString(@PDataView(
  Addr)^.Buf12[FileNum6Index].f)^)<>0)) then
                      FileBuf15View2 := PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^
                    else
                      FileBuf15Value := 0;
                    if (InfoFlag36Value<>0) then
                      RunFileMgr4;
                    if ((KeyReady=0) and ((FileBuf15Value<>0) and FileMgrReadBlock(FileBuf15Text))) then
                    begin
                      if ((FileFlag11Value<>0) and (FileFlag10Value<>0)) then
                        ConfNum7Index := 56
                      else
                        ConfNum7Index := 30;
                      WriteColourAt(ConfNum7Value, (ScreenRowsValue - 2), ConfFlag36Value, ' '+Temp15.Temp3+Temp15.Temp4+
  ' '+LongStr(Temp15.Num7)+'x'+
  LongStr(Temp15.Num8)+'x'+LongStr(Num18)+' ');
                      while (KeyReady=0) do
                        RunTaskEnv2;
                      WriteColourAt(ConfNum7Value, (ScreenRowsValue - 2), ConfFlag33Value, RepeatChar(196, 23));
                    end;
                  end;
                end;
              end;
              83, 115:
              begin
                inc(InfoFlag126Value);
                if (InfoFlag126Value>5) then
                  InfoFlag126Value := 1;
                PaintFileMgr;
                if (InfoFlag126Value=5) then
                  SetFileMgr(1)
                else
                begin
                  ScanFileMgr;
                  DrawFileMgr3;
                end;
              end;
              84, 116:
              begin
                ConfNum8Index := DrawWinPick4(22, 14, ConfFlag36Value, ConfFlag38Value, 5, (-1), FileNum16Value);
                if (FileNum16Word<1) then
                  FileNum16Index := 1;
                InfoNum23Index := FileNum16Index;
                WriteAt(22, 14, NumberField(FileNum16Word, 5));
                DrawFileMgr3;
              end;
              75, 107:
              begin
                FileFlag15Text := FileBuf7Text;
                ConfNum8Index := GetTermUtil(8, 2, 12, FileFlag15Text);
                if (FileBuf7Text<>FileFlag15Text) then
                begin
                  FileBuf7View := FileFlag15Text;
                  FileNum8Index := 1;
                  FileNum6Index := 1;
                  SetFileMgr(1);
                end;
                PositionFileMgr(1);
              end;
              80, 112:
              begin
                repeat
                  FileFlag15Text := FileFlag12Text;
                  ConfNum8Index := GetTermUtil(27, 2, 51, FileFlag15Text);
                until TermUIFindFileDirectory(AddBackslash(fexpand(FileFlag15Text)));
                if (FileFlag12Text<>FileFlag15Text) then
                begin
                  FileFlag3Value := 0;
                  FileFlag12View := AddBackslash(FileFlag15Text);
                  FileNum8Index := 1;
                  FileNum6Index := 1;
                  SetFileMgr2;
                end;
                PositionFileMgr(1);
              end;
              65, 97:
              begin
                if (Num16>0) then
                begin
                  OpenWindow((CentreColValue - 10), 6, (CentreColValue + 10), 11, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' '+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^+
  ' ');
                  MainFlag18Value := ConfFlag35Value;
                  WriteAt(2, 1, 'Read only :');
                  WriteAt(2, 2, 'Hidden    :');
                  WriteAt(2, 3, 'System    :');
                  WriteAt(2, 4, 'Archive   :');
                  MainFlag18Value := ConfFlag36Value;
                  ConfFlag48Value := PDataView(Addr)^.Buf7[FileNum6Index].f;
                  ConfFlag52Value := 1;
                  repeat
                    WriteAt(14, 1, OnOff(byte(((ConfFlag48Value and 1)=1))));
                    WriteAt(14, 2, OnOff(byte(((ConfFlag48Value and 2)=2))));
                    WriteAt(14, 3, OnOff(byte(((ConfFlag48Value and 4)=4))));
                    WriteAt(14, 4, OnOff(byte(((ConfFlag48Value and 32)=32))));
                    LastKeyIndex := PickItem(1, 4, ConfFlag52Value, ConfFlag39Value, 1, 11, 0);
                    if (LastKeyIndex<>27) then
                    begin
                      case ConfFlag52Value of
                        1:
                        begin
                          if ((ConfFlag48Value and 1)=1) then
                            ConfFlag48Value := (ConfFlag48Value and 254)
                          else
                            ConfFlag48Value := (ConfFlag48Value or 1);
                        end;
                        2:
                        begin
                          if ((ConfFlag48Value and 2)=2) then
                            ConfFlag48Value := (ConfFlag48Value and 253)
                          else
                            ConfFlag48Value := (ConfFlag48Value or 2);
                        end;
                        3:
                        begin
                          if ((ConfFlag48Value and 4)=4) then
                            ConfFlag48Value := (ConfFlag48Value and 251)
                          else
                            ConfFlag48Value := (ConfFlag48Value or 4);
                        end;
                        4:
                        begin
                          if ((ConfFlag48Value and 32)=32) then
                            ConfFlag48Value := (ConfFlag48Value and 223)
                          else
                            ConfFlag48Value := (ConfFlag48Value or 32);
                        end;
                      end;
                    end;
                  until (LastKeyIndex=27);
                  CloseWindow;
                  if (PDataView(Addr)^.Buf7[FileNum6Index].f<>ConfFlag48Value) then
                  begin
                    assign(ConfBuf10View, FileFlag12Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^);
                    setfattr(ConfBuf10View, (ConfFlag48Value and 239));
                    SetFileMgr(1);
                  end;
                end;
              end;
              67, 99, 77, 109:
              begin
                if (((Num16>0) and ((PDataView(Addr)^.Buf7[FileNum6Index].f and 16)<>16)) or (Num14>0)) then
                begin
                  UILong4Index := LastKeyIndex;
                  if ((UILong4Index=77) or (UILong4Index=109)) then
                    IrqPFlag2Value := 1
                  else
                    IrqPFlag2Value := 0;
                  if (Idx2=0) then
                  begin
                    FileFlag15Text := FileFlag14Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^;
                    if ShowTermUtil3(FileFlag15Value, ' Enter filename or path to copy file to (PRN) ', 0) then
                    begin
                      DialFlag35Value := 0;
                      DialFlag36Value := 0;
                      findfirst(AddBackslash(FileFlag15Text)+'*.*', 32, SearchRec(ConfBuf11View));
                      if ((DosStatus=0) or (DosStatus=18)) then
                        FileFlag15Text := AddBackslash(FileFlag15Text)+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^;
                      if ((IrqPFlag2Value<>0) and (((DosStatus=0) or ((DosStatus=18) or (DosStatus=3))) and ((not
  FileAttrAssignFile2(FileFlag12Text+PString(@PDataView(
  Addr)^.Buf12[FileNum6Index].f)^, FileFlag15Text, UILong4Value)) and (FileFlag13Ch=copy(fexpand(FileFlag15Text), 1,
  1))))) then
                      begin
                        assign(ConfBuf10View, FileFlag12Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^);
                        findfirst(FileFlag15Text, 32, SearchRec(ConfBuf11View));
                        if (DosStatus=0) then
                        begin
                          if (ConfirmChoice('Overwrite: '+FileFlag15Text, 0, 1)<>0) then
                          begin
                            assign(UIBuf11View, FileFlag15Text);
                            erase(UIBuf11View);
                            rename(ConfBuf10View, FileFlag15Text);
                          end;
                        end
                        else
                          rename(ConfBuf10View, FileFlag15Text);
                        UINum17Index := ioresult;
                        if (UINum17Index<>0) then
                          ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
                      end
                      else
                      begin
                        if (RunDialogs(FileFlag12Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^, FileFlag15Text,
  PDataView(Addr)^.Buf11[FileNum6Index].f, 1) and (
  IrqPFlag2Value<>0)) then
                          FileMgrAssignFile(FileNum6Index);
                        CloseWindow;
                      end;
                      SetFileMgr2;
                    end;
                  end
                  else
                  begin
                    FileFlag15Text := FileFlag14Text;
                    UILong4Index := LastKeyIndex;
                    if ShowTermUtil3(FileFlag15Value, ' Enter path to copy/move tagged files to ', 0) then
                    begin
                      FileFlag15Text := AddBackslash(fexpand(FileFlag15Text));
                      ConfNum7Index := Idx4;
                      LastKeyIndex := 0;
                      DialFlag35Value := 0;
                      DialFlag36Value := 0;
                      NodeNum2Value := 1;
                      while ((LastKeyIndex<>27) and (ConfNum7Word>=1)) do
                      begin
                        if (PDataView(Addr)^.Buf3[ConfNum7Index].f<>0) then
                        begin
                          if ((IrqPFlag2Value<>0) and ((FileFlag12Text<>FileFlag15Text) and ((not FileAttrAssignFile2(
  FileFlag12Text+PString(@PDataView(
  Addr)^.Buf12[ConfNum7Index].f)^, FileFlag15Text+PString(@PDataView(Addr)^.Buf12[ConfNum7Index].f)^, EmsiFlagValue)) and
  (FileFlag13Ch=copy(fexpand(FileFlag15Text), 1, 1))))) then
                          begin
                            assign(ConfBuf10View, FileFlag12Text+PString(@PDataView(Addr)^.Buf12[ConfNum7Index].f)^);
                            rename(ConfBuf10View, FileFlag15Text+PString(@PDataView(Addr)^.Buf12[ConfNum7Index].f)^);
                            UINum17Index := ioresult;
                            if (UINum17Index<>0) then
                            begin
                              assign(UIBuf11View, FileFlag15Text+PString(@PDataView(Addr)^.Buf12[ConfNum7Index].f)^);
                              if (DialFlag35Value<>0) then
                              begin
                                erase(UIBuf11View);
                                rename(ConfBuf10View, FileFlag15Text+PString(@PDataView(Addr)^.Buf12[ConfNum7Index].f)^);
                                UINum17Index := ioresult;
                              end
                              else
                              begin
                                UINum17Index := 0;
                                ConfFlag48Value := ShowDialogs2(FileFlag15Text+PString(@PDataView(
  Addr)^.Buf12[ConfNum7Index].f)^+' exists', 'Overwrite',
  'Overwrite all', 'Skip', 0, 1);
                                if (ConfFlag48Value=0) then
                                  LastKeyIndex := 27
                                else
                                begin
                                  if (ConfFlag48Value=2) then
                                  begin
                                    DialFlag35Value := 1;
                                    erase(UIBuf11View);
                                    rename(ConfBuf10View, FileFlag15Text+PString(@PDataView(
  Addr)^.Buf12[ConfNum7Index].f)^);
                                    UINum17Index := ioresult;
                                  end
                                  else
                                  begin
                                    if (ConfFlag48Value=3) then
                                      LastKeyIndex := 0;
                                  end;
                                end;
                              end;
                            end;
                            if (UINum17Index<>0) then
                              ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
                          end
                          else
                          begin
                            InfoFlag169Flag := RunDialogs(FileFlag12Text+PString(@PDataView(
  Addr)^.Buf12[ConfNum7Index].f)^, FileFlag15Text+PString(@PDataView(
  Addr)^.Buf12[ConfNum7Index].f)^, PDataView(Addr)^.Buf11[ConfNum7Index].f, NodeNum2Value);
                            NodeNum2Value := 0;
                            if ((InfoFlag169Value<>0) and ((LastKeyIndex<>27) and ((IrqPFlag2Value<>0) and ((UILong4Index=
  77) or (UILong4Index=109))))) then
                              FileMgrAssignFile(ConfNum7Index);
                          end;
                        end;
                        dec(ConfNum7Index);
                      end;
                      if (NodeNum2Value=0) then
                        CloseWindow;
                      SetFileMgr2;
                    end;
                  end;
                end;
              end;
              82, 114:
              begin
                if (Num16>0) then
                begin
                  FileFlag15Text := PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^;
                  if (ShowTermUtil3(FileFlag15Value, 'Rename', 1) and (FileFlag15Text<>PString(@PDataView(
  Addr)^.Buf12[FileNum6Index].f)^)) then
                  begin
                    assign(ConfBuf10View, FileFlag12Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^);
                    rename(ConfBuf10View, FileFlag12Text+FileFlag15Text);
                    if (ioresult<>0) then
                      ShowErrorMessage('Could not rename', 1);
                    SetFileMgr(1);
                  end;
                end;
              end;
              87, 119:
              begin
                PositionFileMgr(0);
                FileFlag11Flag := (FileFlag11Value=0);
                DrawFileMgrName;
                if (FileFlag11Value<>0) then
                begin
                  ProcessFileMgr;
                  FileFlag10Flag := (FileFlag10Value=0);
                  DrawFileMgr3;
                  PositionFileMgr(0);
                  ProcessFileMgr;
                  FileFlag10Flag := (FileFlag10Value=0);
                end;
                DrawFileMgr3;
              end;
              339, 68, 100:
              begin
                if (Num16>0) then
                begin
                  if (Idx2=0) then
                  begin
                    if ((PDataView(Addr)^.Buf7[FileNum6Index].f and 16)<>16) then
                    begin
                      if (ConfirmChoice('Delete '+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^, 0, 1)<>0) then
                      begin
                        FileMgrAssignFile(FileNum6Index);
                        if (FileFlag12Text=FileFlag14Text) then
                          SetFileMgr2
                        else
                          SetFileMgr(1);
                      end;
                    end
                    else
                    begin
                      RunFileMgr6;
                      SetFileMgr2;
                    end;
                  end
                  else
                  begin
                    if ((ConfirmChoice('Do you want to delete all '+LongStr(Num14)+' files', 0, 0)<>0) and (ConfirmChoice(
  'Are you sure', 0, 1)<>0)) then
                    begin
                      ConfNum7Index := Idx4;
                      LastKeyIndex := 0;
                      while ((LastKeyIndex<>27) and (ConfNum7Word>=1)) do
                      begin
                        if (PDataView(Addr)^.Buf3[ConfNum7Index].f<>0) then
                          FileMgrAssignFile(ConfNum7Index);
                        dec(ConfNum7Index);
                      end;
                      if (FileFlag12Text=FileFlag14Text) then
                        SetFileMgr2
                      else
                        SetFileMgr(1);
                    end;
                  end;
                end;
              end;
              86, 118:
              begin
                if ((Num16>0) and (((PDataView(Addr)^.Buf7[FileNum6Index].f and 16)<>16) and ReportDialogsList(
  FileFlag12Text+PString(@PDataView(
  Addr)^.Buf12[FileNum6Index].f)^))) then
                  SetFileMgr(1);
              end;
              69, 101:
              begin
                if ((Num16>0) and (((PDataView(Addr)^.Buf7[FileNum6Index].f and 16)<>16) and ReportDialogsEditor(
  FileFlag12Text+PString(@PDataView(
  Addr)^.Buf12[FileNum6Index].f)^))) then
                  SetFileMgr2;
              end;
              88, 120:
              begin
                if TermUtilFindFile('TERMINAT.EXT') then
                begin
                  FileFlag15Value := 0;
                  if (UtilBuf17Value<>58) then
                    FileFlag15Text := ProgBuf2Text;
                  if ReportDialogsEditor(FileFlag15Text+InfoFlag71Text+'TERMINAT.EXT') then;
                end
                else
                begin
                  if ReportDialogsEditor(ProgBufText+'EXT') then;
                end;
                FileMgrAllocBuffer;
                SetFileMgr2;
              end;
              70, 102:
              begin
                FileFlag15Value := 0;
                if ShowTermUtil3(FileFlag15Value, ' Enter filename or wildcard (Q.*, D:*.GIF, C:\AUTOEXEC.*) ', 0) then
                begin
                  if ((FileFlag15Value>1) and (UIFlag44Value<>58)) then
                    FileFlag15Text := FileFlag12Text+FileFlag15Text;
                  if RunTermUI5(FileFlag15Value, 61, 0, 1) then
                  begin
                    FileFlag12View := FileFlag15Text;
                    ConfNum7Index := FileFlag12Value;
                    while ((ConfNum7Word>1) and (not (FileFlag12Buffer[(ConfNum7Index - 1)] in [58, 92]))) do
                      dec(ConfNum7Index);
                    InfoBuf213View := copy(FileFlag12Text, ConfNum7Index, 255);
                    delete(FileFlag12Text, ConfNum7Index, 255);
                    FileFlag12View := AddBackslash(FileFlag12Text);
                    FileNum8Index := 1;
                    FileNum6Index := 1;
                    SetFileMgr(1);
                    for ConfNum7Word := 1 to Num16 do
                    begin
                      if (InfoBuf213Text=PString(@PDataView(Addr)^.Buf12[ConfNum7Index].f)^) then
                      begin
                        if (Arg=0) then
                          PDataView(Addr)^.Buf3[ConfNum7Index].f := 1
                        else
                        begin
                          if ((Arg<>0) and (DialFlag29Buffer[ProtFlag22Value].f<>0)) then
                            PDataView(Addr)^.Buf3[ConfNum7Index].f := 1;
                        end;
                        FileNum6Index := ConfNum7Index;
                        if (Val9>=Num16) then
                          FileNum8Index := FileNum6Index
                        else
                        begin
                          if (Val9<=(longint(Num16) - FileNum6Index)) then
                            FileNum8Index := 1
                          else
                            FileNum8Index := (Val9 - (longint(Num16) - FileNum6Index));
                        end;
                        DrawFileMgr3;
                        ConfNum7Index := Idx4;
                        FileFlag3Value := 0;
                      end;
                    end;
                  end;
                end;
                LastKeyIndex := 0;
              end;
              73, 105:
                FileMgrGetDirectoryDrive;
              292, 74, 106:
              begin
                ShellInDirectory(FileFlag12Text);
                SetFileMgr2;
              end;
              78, 110:
              begin
                if (MainNum3Value=0) then
                begin
                  ShowTermUtil('Sending '+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^+'+Space');
                  UpperTermUtilDial(PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^+' ', 0);
                  WaitTicks(15);
                  CloseWindow;
                end;
              end;
              79, 111, 303:
              begin
                FileFlag15Text := PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^;
                HelpFlagValue := 0;
                if (ShowTermUtil2(FileFlag15Value, ' DOS command, !M=Swap,!F,!F2=File,!D,!D2=Dir ', 73, AllCharsView)=13)
  then
                begin
                  FileBuf15View2 := PString(@PDataView(Addr2)^.Buf12[FileNum7Index].f)^;
                  FidoBuf11View2 := PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^;
                  NodeFlag9View := StripBackslash(FileFlag14Text);
                  FidoBuf12View := StripBackslash(FileFlag12Text);
                  KeysBuf3View := FileFlag12Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^;
                  if RunExternalProgram('', FileFlag15Text, 0, 1, 0) then
                  begin
                    getdir(0, FileFlag12View);
                    FileFlag12View := AddBackslash(FileFlag12Text);
                    SetFileMgr2;
                  end;
                end;
                HelpFlagValue := 1;
              end;
              315..324, 350..359, 389..390, 393..394:
              begin
                if (LastKeyWord<=324) then
                  inc(LastKeyIndex, 35)
                else
                begin
                  if (LastKeyWord>=393) then
                    dec(LastKeyIndex, 33)
                  else
                  begin
                    if (LastKeyWord>=389) then
                      dec(LastKeyIndex, 29);
                  end;
                end;
                if (SetuBuf13Buffer[(LastKeyIndex - 349)].f<>0) then
                begin
                  if (UpperString(PString(@SetuBuf13Buffer[(LastKeyIndex - 349)].f)^)='@HELP') then
                    ShowContextHelp
                  else
                  begin
                    FileBuf15View2 := PString(@PDataView(Addr2)^.Buf12[FileNum7Index].f)^;
                    FidoBuf11View2 := PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^;
                    NodeFlag9View := StripBackslash(FileFlag14Text);
                    FidoBuf12View := StripBackslash(FileFlag12Text);
                    KeysBuf3View := FileFlag12Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^;
                    if (not ChangeDirectory(FileFlag12Text)) then
                      ShowErrorMessage('Could not change to directory', 1);
                    if RunExternalProgram('', PString(@SetuBuf13Buffer[(LastKeyIndex - 349)].f)^, 0, 0, 0) then;
                    getdir(0, FileFlag12View);
                    FileFlag12View := AddBackslash(FileFlag12Text);
                    SetFileMgr2;
                  end;
                end;
              end;
              46:
              begin
                for ConfNum7Index := 3 to 26 do
                begin
                  if (DriveCapacity(ConfNum7Value)<>(-1)) then
                    Buf22[ConfNum7Index] := 1
                  else
                    Buf22[ConfNum7Index] := 0;
                end;
                DrawFileMgr4;
                SetFileMgr2;
              end;
              85, 117:
              begin
                EmsiFlagIndex := ShowDialogs('How to compary the windows', 'Tag files in other window',
  'Tag files not in other window', 3, 1);
                if (EmsiFlagIndex<>3) then
                begin
                  for ConfNum7Word := 1 to Num16 do
                    PDataView(Addr)^.Buf3[ConfNum7Index].f := 0;
                  for ConfNum7Word := 1 to Num17 do
                    PDataView(Addr2)^.Buf3[ConfNum7Index].f := 0;
                  if (EmsiFlagIndex=2) then
                  begin
                    for ConfNum7Word := 1 to Num16 do
                    begin
                      if ((PDataView(Addr)^.Buf7[ConfNum7Index].f and 16)<>16) then
                        PDataView(Addr)^.Buf3[ConfNum7Index].f := 1;
                    end;
                    for ConfNum7Word := 1 to Num17 do
                    begin
                      if ((PDataView(Addr2)^.Buf7[ConfNum7Index].f and 16)<>16) then
                        PDataView(Addr2)^.Buf3[ConfNum7Index].f := 1;
                    end;
                    for ConfNum7Word := 1 to Num16 do
                    begin
                      if (PDataView(Addr)^.Buf3[ConfNum7Index].f<>0) then
                      begin
                        for ConfNum8Word := 1 to Num17 do
                        begin
                          if (PString(@PDataView(Addr)^.Buf12[ConfNum7Index].f)^=PString(@PDataView(
  Addr2)^.Buf12[ConfNum8Index].f)^) then
                            PDataView(Addr)^.Buf3[ConfNum7Index].f := 0;
                        end;
                      end;
                    end;
                    for ConfNum7Word := 1 to Num17 do
                    begin
                      if (PDataView(Addr2)^.Buf3[ConfNum7Index].f<>0) then
                      begin
                        for ConfNum8Word := 1 to Num16 do
                        begin
                          if (PString(@PDataView(Addr2)^.Buf12[ConfNum7Index].f)^=PString(@PDataView(
  Addr)^.Buf12[ConfNum8Index].f)^) then
                            PDataView(Addr2)^.Buf3[ConfNum7Index].f := 0;
                        end;
                      end;
                    end;
                  end
                  else
                  begin
                    for ConfNum7Word := 1 to Num16 do
                    begin
                      if ((PDataView(Addr)^.Buf7[ConfNum7Index].f and 16)<>16) then
                      begin
                        for ConfNum8Word := 1 to Num17 do
                        begin
                          if (PString(@PDataView(Addr)^.Buf12[ConfNum7Index].f)^=PString(@PDataView(
  Addr2)^.Buf12[ConfNum8Index].f)^) then
                            PDataView(Addr)^.Buf3[ConfNum7Index].f := 1;
                        end;
                      end;
                    end;
                    for ConfNum7Word := 1 to Num17 do
                    begin
                      if ((PDataView(Addr2)^.Buf7[ConfNum7Index].f and 16)<>16) then
                      begin
                        for ConfNum8Word := 1 to Num16 do
                        begin
                          if (PString(@PDataView(Addr2)^.Buf12[ConfNum7Index].f)^=PString(@PDataView(
  Addr)^.Buf12[ConfNum8Index].f)^) then
                            PDataView(Addr2)^.Buf3[ConfNum7Index].f := 1;
                        end;
                      end;
                    end;
                  end;
                  if (FileFlag11Value<>0) then
                  begin
                    DrawFileMgr3;
                    FileFlag10Flag := (FileFlag10Value=0);
                    ProcessFileMgr;
                    DrawFileMgr3;
                    PositionFileMgr(0);
                    FileFlag10Flag := (FileFlag10Value=0);
                    ProcessFileMgr;
                    PositionFileMgr(1);
                  end
                  else
                    DrawFileMgr3;
                end;
              end;
              66, 98:
              begin
                FileFlag12View := FileFlag14Text;
                SetFileMgr2;
              end;
              90, 122:
                RunFileMgr5;
            end;
            if ((LastKeyIndex<>301) and ((LastKeyIndex<>272) and (LastKeyIndex<>32))) then
              ScanWinPick;
          end;
        end;
      end;
    end;
  until (((LastKeyIndex=13) and (Arg<>0)) or ((LastKeyIndex=27) or ((LastKeyIndex=301) or (LastKeyIndex=272))));
  CloseWindow;
  CloseWindow;
  if ((LastKeyIndex<>27) and ((LastKeyIndex<>301) and ((LastKeyIndex<>272) and (Arg<>0)))) then
    RunFileMgr;
  FileFlag15Text := FileFlag12Text+PString(@PDataView(Addr)^.Buf12[FileNum6Index].f)^;
  if (FileNumValue<>0) then
    freemem(Addr3, 6500);                                               { Return the work area to the heap. }
  freemem(Addr, 23552);
  freemem(Addr2, 23552);
  HelpFlagValue := 0;
end;
{ Select help for this screen. }
procedure FileMgrShowHelp(Arg: byte);
begin
  if ReportLoginMacPassword(4) then
  begin
    SetHelpTopic('FILEMANA.HLP', '');
    KeysFlag4Value := 0;
    RunFileMgr7(Arg);
    if (MainNum3Value=0) then
    begin
      chdir(copy(ProgBufText, 1, (ProgBufValue - 10)));
      UINum17Index := ioresult;
      RunTermUtil5(StarFlag16Value, StarFlag17Value);
    end
    else
    begin
      if (not ChangeDirectory(FileFlag12Text)) then
        ChangeDirectory(FileFlag14Text);
    end;
    KeysFlag4Value := 1;
  end;
end;
begin
  FileNum8Index := 1;
  FileNum9Index := 1;
  FileNum6Index := 1;
  FileNum7Index := 1;
  FileBuf7View := '*.*';
  FileBuf8View := '*.*';
  fillchar(FileBuf4Value, 112, 0);
  fillchar(FileBuf6Value, 112, 0);
  FileFlag3Value := 0;
  FileFlag4Value := 0;
end.
