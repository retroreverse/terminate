{ File manager, external tools. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FileMgr;
interface
uses TTypes;
procedure FileMgrClearBuffer(Arg: byte);
procedure RunFileMgr7(Arg: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, TermHelp, Dialogs, TermUI, TermUtil, TermEng, FileView, FileAttr, NumFmt,
  FileUtil, ApAbsPcl, WinPick, KeyInput, TaskEnv, Windows, MenuFmt, StrUtil, HexTools, StrCase, OpCrt;
type
  TBlock0=array[1..2] of record v: byte; f: array[1..22] of byte end; PField=^TBlock0;
  TBlock02=array[1..2] of TByteArray23; PField2=^TBlock02;
  TBlock03=array[1..2] of record v: TStr3; f: array[1..61] of byte end; PField3=^TBlock03;
  TBlock04=array[1..2] of TStr64; PField4=^TBlock04;
  TBlock1=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of record v: byte; f: array[1..22] of byte end)
end; PField5=^TBlock1;
  TBlock2=record case byte of 0: (p: array[0..1] of byte; v: array[1..2] of record v: longint; f: array[1..19] of byte
end) end; PField6=^TBlock2;
  TBlock4=record case byte of 0: (p: array[0..3] of byte; v: array[1..2] of record v: TStr60; f: array[1..4] of byte end)
end; PField7=^TBlock4;
  TBlock42=record case byte of 0: (p: array[0..3] of byte; v: array[1..2] of TStr64) end; PField8=^TBlock42;
  TBlock6=record case byte of 0: (p: array[0..5] of byte; v: array[1..2] of record v: longint; f: array[1..19] of byte
end) end; PField9=^TBlock6;
  TDataFields=record case byte of 0: (p: array[0..9] of byte; v: array[1..2] of record v: TStr12; f: array[1..10] of byte
  end)
end; PField10=^TDataFields;
  TDataFields2=record case byte of 0: (p: array[0..9] of byte; v: array[1..2] of TStr22) end; PField11=^TDataFields2;
  TDataFields3=record case byte of 0: (p: array[0..10] of byte; v: array[1..2] of record v: byte; f: array[1..22] of byte
  end)
end; PField12=^TDataFields3;
var
  ConfFlagPtr: pointer absolute ConfFlag;
  ProtocolCharsView: ZSet absolute ProtocolChars;
  ConfigCharsView: ZSet absolute ConfigChars;
  AllCharsView: ZSet absolute AllChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  WeekdayNamesBuffer: array[0..1] of TStr9 absolute WeekdayNames;
  HostFlag2Buffer: array[0..1] of byte absolute HostFlag2;
  Slot145: array[0..1] of record v: byte; f: array[1..13] of byte end absolute FileFlag5;
  FileFlag5Buffer: array[0..1] of TByteArray14 absolute FileFlag5;
  Slot146: array[0..1] of record v: byte; f: array[1..13] of byte end absolute FileFlag6;
  Slot147: array[0..1] of record v: TStr12; f: array[1..1] of byte end absolute FileFlag6;
  FileFlag6Buffer: array[0..1] of TStr13 absolute FileFlag6;
  FileBuf2Buffer: array[0..1] of TByteArray14 absolute FileBuf2;
  FileFlag9View: shortint absolute FileFlag9;
  FileFlag10View: shortint absolute FileFlag10;
  FilePosn2Count: longint absolute FilePosn2;
  FileFlag11Index: integer absolute FileFlag11;
  FileFlag11Count: longint absolute FileFlag11;
  Slot104: array[0..1] of record v: byte; f: array[1..65] of byte end absolute SetuBuf6;
  SetuBuf6Buffer: array[0..1] of TStr65 absolute SetuBuf6;
  Slot25: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag9;
  FileFlag19View: TStr46 absolute FileFlag19;
  UtilFlag6View: TStr46 absolute UtilFlag6;
  FileFlag26Buffer: array[0..1] of byte absolute FileFlag26;
  FileFlag26View: TStr60 absolute FileFlag26;
  InfoFlag88View: TStr60 absolute InfoFlag88;
  ImpoArea5Value: byte absolute ImpoArea5;
  FileNum19Value: byte absolute FileNum19;
  FileNum19Count: longint absolute FileNum19;
  SetuNum5Value: byte absolute SetuNum5;
  PhonNum3Value: byte absolute PhonNum3;
  UtilArea11Value: byte absolute UtilArea11;
  EmsiFlag5Word: word absolute EmsiFlag5;
  CallTotal3Value: byte absolute CallTotal3;
  CallTotal3Word: word absolute CallTotal3;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
  FileFlag36View: TStr79 absolute FileFlag36;
  NodeFlag11View: TStr79 absolute NodeFlag11;
  FileFlag38Word: word absolute FileFlag38;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag27Text: string absolute FidoFlag27;
  ProgFlagView: TStr80 absolute ProgFlag;
  KeysFlag30View: TStr80 absolute KeysFlag30;
  StarFlag25Word: word absolute StarFlag25;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Call the file selection. }
procedure RunFileMgr7(Arg: byte);
var
  Buf190: array[1..14] of byte;
  Temp: TByteArray14 absolute Buf190;
  Buf191: array[1..2] of byte;
  Num6: word absolute Buf191;
  Buf192: array[1..2] of byte;
  Num7: word absolute Buf192;
  Buf193: array[1..4] of byte;
  Total8: longint absolute Buf193;
  Buf194: array[1..4] of byte;
  Total9: longint absolute Buf194;
  Buf195: array[1..14] of byte;
  Val: byte absolute Buf195;
  Temp2: TStr12 absolute Buf195;
  Buf196: array[1..14] of byte;
  Temp3: TStr12 absolute Buf196;
  Buf197: array[1..4] of byte;
  Total10: longint absolute Buf197;
  Addr: pointer absolute Buf197;
  Buf198: array[1..4] of byte;
  Total11: longint absolute Buf198;
  Addr2: pointer absolute Buf198;
  Buf199: array[1..24] of byte;
  Temp4: TByteArray23 absolute Buf199;
  Buf200: array[1..4] of byte;
  Total12: longint absolute Buf200;
  Buf201: array[1..4] of byte;
  Total13: longint absolute Buf201;
  Buf202: array[1..4] of byte;
  Total14: longint absolute Buf202;
  Buf203: array[1..4] of byte;
  Total15: longint absolute Buf203;
  Buf204: array[1..2] of byte;
  Num8: word absolute Buf204;
  Buf205: array[1..2] of byte;
  Num9: word absolute Buf205;
  Buf206: array[1..4] of byte;
  Total16: longint absolute Buf206;
  Addr3: pointer absolute Buf206;
  Val2: byte;
  Val3: byte absolute Val2;
  Buf207: array[1..3] of byte;
  Val4: byte absolute Buf207;
  Buf208: array[1..2] of byte;
  Num10: word absolute Buf208;
  Buf209: array[1..2] of byte;
  Num11: word absolute Buf209;
  Buf210: array[1..2] of byte;
  Val5: byte;
  Temp5: TCharArray3 absolute Val5;
  Buf211: array[1..3] of byte;
  Val6: byte absolute Buf211;
  Temp6: TCharArray3 absolute Buf211;
  Buf212: array[1..2] of byte;
  Num12: word absolute Buf212;
  Val7: byte;
  Val8: byte absolute Val7;
  Val9: byte;
  Buf213: array[1..24] of byte;
  Val10: byte;
  Val11: byte absolute Val10;
  Val12: byte;
  Buf214: array[1..2] of byte absolute Val12;
  Val13: byte absolute Val12;
  Val14: byte;
  Val15: byte absolute Val14;
  { Process the file selection. }
  procedure ProcessFileMgr;
  begin
    PhonFlag40 := FileFlag22;
    FileFlag22 := FileFlag23;
    FileFlag23 := PhonFlag40;
    ImpoFlag7Text := FileFlag26View;
    FileFlag26View := InfoFlag88View;
    InfoFlag88View := ImpoFlag7Text;
    ImpoFlag7Text := FileArea;
    FileArea := FileArea2;
    FileArea2 := ImpoFlag7Text;
    ImpoFlag7Text := Temp2;
    Temp2 := Temp3;
    Temp3 := ImpoFlag7Text;
    FileNum20 := FilePosn2;
    FilePosn2 := FileNum3;
    FileNum3 := FileNum20;
    FileNum20 := FileFlag11Index;
    FileFlag11Index := FileNum4;
    FileNum4 := FileNum20;
    CallTotal3 := Total12;
    Total12 := Total13;
    Total13 := CallTotal3;
    CallTotal3 := Total14;
    Total14 := Total15;
    Total15 := CallTotal3;
    CallTotal3 := Num6;
    Num6 := Num7;
    Num7 := CallTotal3Word;
    CallTotal3 := Total8;
    Total8 := Total9;
    Total9 := CallTotal3;
    FileNum19 := Num8;
    Num8 := Num9;
    Num9 := FileNum19;
    if Num9>=Num8 then begin
      FileNum19 := Num9;
    end else begin
      FileNum19 := Num8;
    end;
    for SetuNum5 := 1 to FileNum19 do begin
      Temp4 := PField2(Total11)^[SetuNum5];
      PField2(Total11)^[SetuNum5] := PField2(Total10)^[SetuNum5];
      PField2(Total10)^[SetuNum5] := Temp4;
    end;
    FileNum19 := FileFlag10View;
    FileFlag10 := FileFlag9;
    FileFlag9 := FileNum19Value;
    for FileNum19 := 1 to 8 do begin
      Temp := FileBuf2Buffer[FileNum19];
      FileBuf2Buffer[FileNum19] := FileFlag5Buffer[FileNum19];
      FileFlag5Buffer[FileNum19] := Temp;
    end;
  end;
  { Call the file selection. }
  procedure RunFileMgr;
    { Allow for the width of the current screen. }
    procedure FileMgrAssignFileFiles(TCharArray1: TStr79);
    var
      Buf215: array[1..80] of byte;
      Temp7: TStr79 absolute Buf215;
    begin
      ApAbsPclSetStatus3(XferAddr, ConfFlagPtr, TCharArray1);
      if (FileNum=0) and (FidoFlag10<>0) and ((Num6 + Num7)<=16) then begin
        assign(FidoStream, AddBackslash(StrCaseCopyText5(TCharArray1))+'FILES.BBS');
        reset(FidoStream);
        FileNum := ioresult;
        if FileNum<>0 then begin
          assign(FidoStream, AddBackslash(StrCaseCopyText5(TCharArray1))+'DESCRIPT.ION');
          reset(FidoStream);
          FileNum := ioresult;
        end;
        if FileNum=0 then begin
          {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
          Temp7 := StrCaseCopyText3(TCharArray1);
          FidoFlag23 := 0;
          repeat
            {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
            if (pos(Temp7, UpperString(ImpoFlag7Text)))=1 then begin
              FidoFlag23 := 1;
              WinPickCopyText(copy(ImpoFlag7Text, 1, ScreenCols));
            end;
          {$I+}until (FidoFlag23<>0) or ((byte(eof(FidoStream)))<>0); {$I-}
          close(FidoStream);
          FileNum := ioresult;
        end;
      end;
    end;
  begin
    FileNum2 := (Num6 + Num7) * 60;
    if (memavail - FileNum2)<40000 then begin
      ShowErrorMessage('Not enough memory', 1);
      exit;
    end;
    if FileNum2=0 then begin
      FileNum2 := 79;
    end;
    ApAbsPclSetStatus2(XferAddr, ConfFlag, FileNum2);
    if ((Num6 + Num7)=0) or (GetDialogs2(ExtPFlag)=0) then begin
      FileMgrAssignFileFiles(FileFlag26View+PField11(Total10)^.v[FilePosn2]);
      exit;
    end;
    for FileNum19 := 1 to Num8 do begin
      if (PField(Total10)^[FileNum19].v)<>0 then begin
        FileMgrAssignFileFiles(FileFlag26View+PField11(Total10)^.v[FileNum19]);
      end;
    end;
    for FileNum19 := 1 to Num9 do begin
      if (PField(Total11)^[FileNum19].v)<>0 then begin
        FileMgrAssignFileFiles(InfoFlag88View+PField11(Total11)^.v[FileNum19]);
      end;
    end;
  end;
  { Read the next block. }
  function FileMgrReadBlock(Temp8: string): byte;
  begin
    FileMgrReadBlock := 0;
    assign(ImpoArea5, Temp8);
    reset(ImpoArea5, 1);
    if ioresult=0 then begin
      blockread(ImpoArea5, Val6, 13);
      if ioresult=0 then begin
        close(ImpoArea5);
        FidoNum3 := ioresult;
        Num12 := 1 shl ((Val4 and 7) + 1);
        if (Num10<10000) and (Num11<10000) then begin
          FileMgrReadBlock := 1;
        end;
      end;
    end;
  end;
  { Call the file selection. }
  procedure RunFileMgr2(Temp8: integer; Num13: integer; Num14: word);
  var
    Val16: byte;
    Val17: byte absolute Val16;
    Val18: byte;
    Val19: byte absolute Val18;
    Val20: array[1..4] of byte;
    Temp9: TStr3 absolute Val20;
    Buf216: array[1..4] of byte;
    Temp10: TStr3 absolute Buf216;
    Buf217: array[1..2] of byte;
    Idx: integer absolute Buf217;
    Buf218: array[1..2] of byte;
    Idx2: integer absolute Buf218;
    Buf219: array[1..2] of byte;
    Idx3: integer absolute Buf219;
    Buf220: array[1..2] of byte;
    Num15: word absolute Buf220;
    { Locate the text in the string. }
    procedure PadFileMgr(TCharArray1: word; Num16: word);
    begin
      Temp4 := PField2(Total10)^[TCharArray1];
      PField2(Total10)^[TCharArray1] := PField2(Total10)^[Num16];
      PField2(Total10)^[Num16] := Temp4;
    end;
  begin
    Idx := (Num13 - Temp8) div 2;
    Num13 := (Num13 - Temp8) + 1;
    while Idx>0 do begin
      for Idx2 := Idx + 1 to Num13 do begin
        Idx3 := Idx2 - Idx;
        while Idx3>0 do begin
          Num15 := Idx3 + Idx;
          case Num14 of
            1: begin
              if PField11(Total10)^.v[(Idx3 + Temp8) - 1]<=PField11(Total10)^.v[(Num15 + word(Temp8)) - 1] then begin
                Idx3 := 0;
              end else begin
                PadFileMgr((Idx3 + Temp8) - 1, (Num15 + word(Temp8)) - 1);
                Idx3 := Idx3 - Idx;
              end;
            end;
            2: begin
              Temp9 := '   ';
              Temp10 := '   ';
              Val17 := pos('.', PField11(Total10)^.v[(Idx3 + Temp8) - 1]);
              Val19 := pos('.', PField11(Total10)^.v[(Num15 + word(Temp8)) - 1]);
              if Val17<>0 then begin
                Temp9 := PadRight(copy(PField11(Total10)^.v[(Idx3 + Temp8) - 1], Val17 + 1, 3), 3);
              end;
              if Val19<>0 then begin
                Temp10 := PadRight(copy(PField11(Total10)^.v[(Num15 + word(Temp8)) - 1], Val19 + 1, 3), 3);
              end;
              if Temp9+copy(PField11(Total10)^.v[(Idx3 + Temp8) - 1], 1, Val17 - 1)<Temp10+copy(PField11(
Total10)^.v[(Num15 + word(Temp8)) - 1], 1, Val19 - 1) then begin
                Idx3 := 0;
              end else begin
                PadFileMgr((Idx3 + Temp8) - 1, (Num15 + word(Temp8)) - 1);
                Idx3 := Idx3 - Idx;
              end;
            end;
            3: begin
              if (PField6(Total10)^.v[(Idx3 + Temp8) - 1].v)>=(PField6(Total10)^.v[(Num15 + word(Temp8)) - 1].v) then
begin
                Idx3 := 0;
              end else begin
                PadFileMgr((Idx3 + Temp8) - 1, (Num15 + word(Temp8)) - 1);
                Idx3 := Idx3 - Idx;
              end;
            end;
            4: begin
              if (PField9(Total10)^.v[(Idx3 + Temp8) - 1].v)>=(PField9(Total10)^.v[(Num15 + word(Temp8)) - 1].v) then
begin
                Idx3 := 0;
              end else begin
                PadFileMgr((Idx3 + Temp8) - 1, (Num15 + word(Temp8)) - 1);
                Idx3 := Idx3 - Idx;
              end;
            end;
          end;
        end;
      end;
      Idx := Idx div 2;
    end;
  end;
  { Scan the file selection. }
  procedure ScanFileMgr;
  begin
    PhonNum3 := 0;
    while ((PField5(Total10)^.v[PhonNum3 + 1].v) and 16)=16 do begin
      inc(PhonNum3);
    end;
    if FileFlag22=3 then begin
      RunFileMgr2(1, PhonNum3, 3);
    end else begin
      RunFileMgr2(1, PhonNum3, 1);
    end;
    if FileFlag22<>5 then begin
      RunFileMgr2(integer(PhonNum3) + 1, Num8, FileFlag22);
    end;
  end;
  { Write the text in the active window. }
  procedure FileMgrUnpackDate(Temp8: word; Num13: word);
  var
    Buf221: array[1..4] of byte;
    Num17: word absolute Buf221;
    Val20: array[1..2] of byte;
    Num18: word absolute Val20;
    Buf222: array[1..2] of byte;
    Num19: word absolute Buf222;
    Buf216: array[1..2] of byte;
    Num20: word absolute Buf216;
    Buf217: array[1..2] of byte;
    Num21: word absolute Buf217;
    Temp11: TByteArray12 absolute Buf217;
    Buf218: array[1..2] of byte;
    Num22: word absolute Buf218;
    Buf219: array[1..2] of byte;
    Num23: word absolute Buf219;
  begin
    if ((PField5(Total10)^.v[Num13].v) and 16)=16 then begin
      UserFlag51 := SetuFlag34;
    end else begin
      UserFlag51 := SetuFlag33;
    end;
    if FileFlag24<>0 then begin
      SetuNum5 := 26;
    end else begin
      SetuNum5 := 0;
    end;
    if Num8>0 then begin
      Num23 := pos('.', PField11(Total10)^.v[Num13]);
      if Num23<>0 then begin
        Num23 := 0;
        ImpoFlag7Text := copy(PField11(Total10)^.v[Num13], (pos('.', PField11(Total10)^.v[Num13])) + 1, 12);
        for Num22 := 1 to Val3 do begin
          if ImpoFlag7Text=PField4(Total16)^[Num22] then begin
            Num23 := Num22;
            Num22 := Val3;
          end;
        end;
      end;
      if Num23<>0 then begin
        UIFlag45Text := 'ú';
      end else begin
        UIFlag45Text := ' ';
      end;
      unpacktime(PField6(Total10)^.v[Num13].v, DateTime(Temp11));
      if (PField(Total10)^[Num13].v)<>0 then begin
        ImpoFlag7Text := chr(FileFlag17);
      end else begin
        ImpoFlag7Text := ' ';
      end;
      ImpoFlag7Text := ImpoFlag7Text+PadRight(PField11(Total10)^.v[Num13], 13);
      if FileFlag25<>0 then begin
        if ((PField5(Total10)^.v[Num13].v) and 16)=16 then begin
          ImpoFlag7Text := ImpoFlag7Text+'   <DIR>  ';
        end else begin
          ImpoFlag7Text := ImpoFlag7Text+NumberField(PField9(Total10)^.v[Num13].v, 9)+UIFlag45Text;
        end;
        WriteAt(SetuNum5 + 29, Temp8 + 5, ImpoFlag7Text);
        if (PField(Total10)^[Num13].v)<>0 then begin
          PutCellAttr(SetuNum5 + 29, Temp8 + 5, FileFlag16);
        end;
      end else begin
        ImpoFlag7Text := ImpoFlag7Text+' ';
        if (Num20>=1) and (Num20<=12) then begin
          ImpoFlag7Text := ImpoFlag7Text+NumberField(Num19, 2)+'-'+MonthAbbrevBuffer[Num20]+'-'+copy(LongStr(Num21), 3, 2)+
  ' '+
NumberField(Num18, 2)+':'+ZeroPad(Num17, 2);
        end else begin
          ImpoFlag7Text := ImpoFlag7Text+'               ';
        end;
        if ((PField5(Total10)^.v[Num13].v) and 16)=16 then begin
          ImpoFlag7Text := ImpoFlag7Text+'  <DIR>  ';
        end else begin
          ImpoFlag7Text := ImpoFlag7Text+NumberField(PField9(Total10)^.v[Num13].v, 8)+' ';
        end;
        if ((PField5(Total10)^.v[Num13].v) and 1)=1 then begin
          ImpoFlag7Text := ImpoFlag7Text+'R';
        end else begin
          ImpoFlag7Text := ImpoFlag7Text+'-';
        end;
        if ((PField5(Total10)^.v[Num13].v) and 2)=2 then begin
          ImpoFlag7Text := ImpoFlag7Text+'H';
        end else begin
          ImpoFlag7Text := ImpoFlag7Text+'-';
        end;
        if ((PField5(Total10)^.v[Num13].v) and 4)=4 then begin
          ImpoFlag7Text := ImpoFlag7Text+'S';
        end else begin
          ImpoFlag7Text := ImpoFlag7Text+'-';
        end;
        if ((PField5(Total10)^.v[Num13].v) and 32)=32 then begin
          ImpoFlag7Text := ImpoFlag7Text+'A ';
        end else begin
          ImpoFlag7Text := ImpoFlag7Text+'- ';
        end;
        if (((PField5(Total10)^.v[Num13].v) and 16)<>16) and (FileFlag38Word=0) then begin
          FileFlag38Word := 1;
        end;
        ImpoFlag7Text := ImpoFlag7Text+NumberField(((PField9(Total10)^.v[Num13].v) div FileFlag38Word) div 60, 2)+':'+
  ZeroPad(((
PField9(Total10)^.v[Num13].v) div FileFlag38Word) mod 60, 2)+UIFlag45Text;
        WriteAt(29, Temp8 + 5, PadRight(ImpoFlag7Text, 50));
        if (PField(Total10)^[Num13].v)<>0 then begin
          PutCellAttr(29, Temp8 + 5, FileFlag16);
        end;
      end;
      exit;
    end;
    if FileFlag25<>0 then begin
      WriteAt(SetuNum5 + 29, Temp8 + 5, RepeatChar(32, 24));
      exit;
    end;
    WriteAt(29, Temp8 + 5, RepeatChar(32, 50));
  end;
  { Position the cursor in the window. }
  procedure PositionFileMgr(Temp8: byte);
  var
    Val16: byte;
    Val17: byte absolute Val16;
  begin
    if Temp8=0 then begin
      FileMgrUnpackDate(FileFlag11Index, FilePosn2);
      exit;
    end;
    if Num8=0 then begin
      Val17 := 1;
    end else begin
      Val17 := FileFlag11;
    end;
    if FileFlag25<>0 then begin
      if FileFlag24=0 then begin
        ColourRect(29, Val17 + 5, 52, Val17 + 5, SetuFlag36);
        MoveCursor(30, Val17 + 5);
      end else begin
        ColourRect(55, Val17 + 5, 78, Val17 + 5, SetuFlag36);
        MoveCursor(56, Val17 + 5);
      end;
      exit;
    end;
    ColourRect(29, Val17 + 5, 78, Val17 + 5, SetuFlag36);
    MoveCursor(30, Val17 + 5);
  end;
  { Write the text in the active window. }
  procedure DrawFileMgr;
  begin
    Num6 := 0;
    Total8 := 0;
    for FileNum19 := 1 to Num8 do begin
      if (PField(Total10)^[FileNum19].v)<>0 then begin
        inc(Num6);
        inc(Total8, PField9(Total10)^.v[FileNum19].v);
      end;
    end;
    if Arg=0 then begin
      for FileNum19 := 1 to Num9 do begin
        if (PField(Total11)^[FileNum19].v)<>0 then begin
          inc(Num6);
          inc(Total8, PField9(Total11)^.v[FileNum19].v);
        end;
      end;
    end;
    UserFlag51 := SetuFlag34;
    if FileFlag30<>0 then begin
      WriteAt(13, 6, StrUtilCopyText3(Num6, 14));
      WriteAt(13, 7, StrUtilCopyText3(Total8, 14));
      if FileFlag38Word=0 then begin
        FileFlag38Word := 1;
      end;
      CallTotal3 := Total8 div FileFlag38Word;
      WriteAt(18, 8, PadTermEng(CallTotal3));
      WriteAt(22, 14, NumberField(FileFlag38Word, 5));
    end;
    WriteAt(8, 2, PadRight(FileArea, 12));
    WriteAt(27, 2, PadRight(copy(FileFlag26View, 1, 51), 51));
  end;
  { Write the text in the active window. }
  procedure DrawFileMgr2;
  begin
    UserFlag51 := FileFlag16;
    if FileFlag24=0 then begin
      if FileFlag30<>0 then begin
        WriteAt(26, 13, '2');
      end;
      if FileFlag25<>0 then begin
        WriteAt(30, 5, chr(FileFlag27));
        WriteAt(77, 5, chr(FileFlag29));
      end else begin
        WriteAt(77, 5, chr(FileFlag27));
      end;
      exit;
    end;
    if FileFlag30<>0 then begin
      WriteAt(26, 13, '1');
    end;
    if FileFlag25<>0 then begin
      WriteAt(30, 5, chr(FileFlag29));
      WriteAt(77, 5, chr(FileFlag27));
      exit;
    end;
    WriteAt(77, 5, chr(FileFlag27));
  end;
  { Allow for the current screen height. }
  procedure DrawFileMgr3;
  var
    Val16: byte;
    Val17: byte absolute Val16;
    Buf221: array[1..3] of byte;
    Num17: word absolute Buf221;
  begin
    DrawFileMgr2;
    if FilePosn2>Num8 then begin
      FilePosn2 := Num8;
    end;
    if FilePosn2<1 then begin
      FilePosn2 := 1;
    end;
    if FileFlag11Index>FilePosn2 then begin
      FileFlag11Index := FilePosn2;
    end else begin
      if Val8<FileFlag11Index then begin
        FileFlag11Index := Val8;
      end;
    end;
    if FileFlag11Index<1 then begin
      FileFlag11Index := 1;
    end;
    DrawFileMgr;
    if FileFlag24<>0 then begin
      Val17 := 26;
    end else begin
      Val17 := 0;
    end;
    for Num17 := 1 to Val8 do begin
      if Num8>=((FilePosn2 - FileFlag11Index) + Num17) then begin
        FileMgrUnpackDate(Num17, word((FilePosn2 - FileFlag11Index) + Num17));
      end else begin
        if FileFlag25=0 then begin
          ProcessWindows2(29, Num17 + 5, 78, Num17 + 5, SetuFlag34, 32);
        end else begin
          ProcessWindows2(Val17 + 29, Num17 + 5, Val17 + 52, Num17 + 5, SetuFlag34, 32);
        end;
      end;
    end;
    if FileFlag25=0 then begin
      WriteColourAt(30, ScreenRows - 2, SetuFlag31, RepeatChar(196, 48));
      if Val<>0 then begin
        WriteColourAt(76 - Val, ScreenRows - 2, FileFlag16, ' '+Temp2+' ');
      end;
    end;
    PositionFileMgr(1);
  end;
  { Write the text in the active window. }
  procedure DrawFileMgr4;
  begin
    UserFlag51 := SetuFlag33;
    for FileNum19 := 1 to 26 do begin
      if NumFmtCallDos2(FileNum19Value)=0 then begin
        if (SetuFlag81=0) or ((SetuFlag81<>0) and (Buf214[FileNum19]<>0)) then begin
          WriteAt((FileNum19 shl 1) + 22, 1, ' '+chr(FileNum19 + 64)+' ');
        end;
      end else begin
        WriteAt((FileNum19 shl 1) + 22, 1, ' '+chr(FileNum19 + 96)+' ');
      end;
    end;
    for FileNum19 := 1 to 26 do begin
      if Buf214[FileNum19]<>0 then begin
        PutCellAttr((FileNum19 shl 1) + 23, 1, SetuFlag34);
      end;
    end;
    Val15 := 0;
    if (pos(':', FileFlag26View)=2) and (FileFlag27 in [65..90]) then begin
      PutCellAttr(((FileFlag27 - 65) shl 1) + 25, 1, FileFlag16);
      Val15 := FileFlag27;
    end;
    if (pos(':', InfoFlag88View)=2) and (FileFlag29 in [65..90]) then begin
      UserFlag51 := FileFlag16;
      WriteAt(((FileFlag29 - 65) shl 1) + 24, 1, 'ú');
      WriteAt(((FileFlag29 - 65) shl 1) + 26, 1, 'ú');
    end;
  end;
  { Write the text in the active window. }
  procedure DrawFileMgr5;
  var
    Buf210: array[1..2] of byte;
    Val21: byte;
    Val22: byte absolute Val21;
    Buf221: byte;
    Val23: byte absolute Buf221;
  begin
    if NumFmtCallDos2(Val15 - 64)=0 then begin
      Total12 := DriveCapacity(Val15 - 64);
      Total14 := DriveFree(Val15 - 64);
      if Total12<>(-1) then begin
        UserFlag51 := SetuFlag34;
        if Total12<>1 then begin
          WriteAt(13, 4, StrUtilCopyText3(Total12, 14));
        end else begin
          WriteAt(13, 4, '      > 1 Giga');
        end;
        if Total14<>1 then begin
          WriteAt(13, 5, StrUtilCopyText3(Total14, 14));
        end else begin
          WriteAt(13, 5, '      > 1 Giga');
        end;
      end;
      exit;
    end;
    UserFlag51 := SetuFlag34;
    NumFFlag := Val15 - 65;
    SetNumFmt(NumFmtCallDos6, Val23);
    CallTotal3 := ((Val22 + (longint(Val23) * 60)) * 75) * NumFmtCallDos5(0);
    WriteAt(13, 4, ' App.  '+NumberField(CallTotal3 div 1000000, 4)+' MB');
    WriteAt(13, 5, '        CD-ROM');
  end;
  { Start the directory search. }
  function FileMgrFindFileFiles(Temp8: byte): byte;
  begin
    FileMgrFindFileFiles := 0;
    if ((FileFlag26>1) and (not (FileFlag28 in [58, 92]))) or (FileFlag26=0) then begin
      if FileFlag27=92 then begin
        delete(FileFlag26View, 1, 1);
      end;
      if Val15<>0 then begin
        FileFlag26View := chr(Val15)+':\'+FileFlag26View;
      end else begin
        FileFlag26View := copy(UtilArea11, 1, 3)+FileFlag26View;
      end;
    end else begin
      if (FileFlag26=2) and (FileFlag28=58) then begin
        FileFlag26View := FileFlag26View+'\';
      end;
    end;
    FileFlag26View := fexpand(FileFlag26View);
    if ChangeDirectory(FileFlag26View)<>0 then begin
    end;
    UserFlag51 := SetuFlag33;
    WriteAt(45, 3, ' Reading/Sorting ');
    for FileNum19 := 1 to 1024 do begin
      fillchar(PField2(Total10)^[FileNum19], 23, 0);
    end;
    Num8 := 0;
    findfirst(FileFlag26View+'*.*', 8, SearchRec(ConfBuf9View));        { Start the directory search. }
    if DosStatus=0 then begin
      Temp2 := TrimChars(FidoFlag27Text, [46]);
    end else begin
      Val := 0;
    end;
    findfirst(FileFlag26View+'*.*', 55, SearchRec(ConfBuf9View));
    if (DosStatus=0) or (DosStatus=18) then begin
      while (DosStatus=0) and (Num8<1024) do begin
        if (FileFlag41<>46) and ((FileFlag40 and 16)=16) then begin
          inc(Num8);
          PField5(Total10)^.v[Num8].v := FileFlag40;
          PField6(Total10)^.v[Num8].v := DialTotal4;
          PField9(Total10)^.v[Num8].v := HostTotal;
          PField10(Total10)^.v[Num8].v := FidoFlag27Text;
        end;
        findnext(SearchRec(ConfBuf9View));
      end;
      findfirst(FileFlag26View+FileArea, 39, SearchRec(ConfBuf9View));
      while (DosStatus=0) and (Num8<1024) do begin
        inc(Num8);
        PField5(Total10)^.v[Num8].v := FileFlag40;
        PField6(Total10)^.v[Num8].v := DialTotal4;
        PField9(Total10)^.v[Num8].v := HostTotal;
        PField10(Total10)^.v[Num8].v := FidoFlag27Text;
        findnext(SearchRec(ConfBuf9View));
      end;
      if Num8=1024 then begin
        ShowErrorMessage('Maximum '+LongStr(1024)+' files was reached', 1);
      end;
      ScanFileMgr;
      WriteColourAt(45, 3, SetuFlag31, RepeatChar(196, 17));
      if Temp8<>0 then begin
        DrawFileMgr4;
        DrawFileMgr5;
        DrawFileMgr3;
      end;
      FileMgrFindFileFiles := 1;
      exit;
    end;
    if DosStatus<>18 then begin
      ShowErrorMessage(FormatDialogsError(DosStatus), 1);
    end;
  end;
  { Set the file selection. }
  procedure SetFileMgr(Temp8: byte);
  begin
    if FileMgrFindFileFiles(Temp8)=0 then begin
      FileFlag26View := AddBackslash(ShellDirectory);
      if FileMgrFindFileFiles(Temp8)=0 then begin
      end;
    end;
    DrawFileMgr4;
  end;
  { Call the file selection. }
  procedure RunFileMgr8;
  var
    Val16: byte;
    Val17: byte absolute Val16;
    Val18: byte;
    Val19: byte absolute Val18;
    Val21: byte;
    Val22: byte absolute Val21;
    Buf221: byte;
    Val23: byte absolute Buf221;
    Val24: byte;
    Val25: byte absolute Val24;
    Val20: byte;
    Val26: byte absolute Val20;
    Buf222: array[1..2] of byte;
    Num19: word absolute Buf222;
    Buf216: array[1..2] of byte;
    Num20: word absolute Buf216;
    Buf217: array[1..2] of byte;
    Num21: word absolute Buf217;
    Buf218: array[1..2] of byte;
    Val27: byte absolute Buf218;
    Num22: word absolute Buf218;
    Temp12: TByteArray8 absolute Buf218;
    Buf223: array[1..14] of byte;
    Buf224: array[0..1] of byte absolute Buf223;
    Val28: byte absolute Buf223;
    Temp13: TStr12 absolute Buf223;
    Buf225: array[1..80] of byte;
    Temp14: TStr79 absolute Buf225;
    { Allow for the current screen height. }
    procedure DrawFileMgr6;
    begin
      WriteColourAt(Val17, ScreenRows - 2, SetuFlag31, RepeatChar(196, 23));
    end;
  begin
    if (FileFlag25<>0) and (FileFlag24<>0) then begin
      Val17 := 56;
    end else begin
      Val17 := 30;
    end;
    Val23 := 0;
    Temp13 := PField11(Total10)^.v[FilePosn2];
    if Val28<>12 then begin
      DrawFileMgr6;
      exit;
    end;
    if (RunStrUtil2(Temp13, '*.?LO')<>0) or (RunStrUtil2(Temp13, '*.?UT')<>0) or (RunStrUtil2(Temp13, '*.PNT')<>0) or
(RunStrUtil2(Temp13, '*.REQ')<>0) or (RunStrUtil2(Temp13, '*.RSP')<>0) then begin
      Val23 := 1;
    end;
    Val22 := 0;
    if Val23=0 then begin
      if not (Buf224[Val28] in ProtocolCharsView) then begin
        DrawFileMgr6;
        exit;
      end;
      Temp14 := copy(Temp13, Val28 - 2, 2);
      for Val19 := 0 to 6 do begin
        if Temp14=UpperString(copy(WeekdayNamesBuffer[Val19], 1, 2)) then begin
          Val23 := 1;
          Val22 := 1;
          Val19 := 6;
        end;
      end;
    end;
    if Val23=0 then begin
      DrawFileMgr6;
      exit;
    end;
    for Val19 := 1 to 8 do begin
      if not (Buf224[Val19] in ProtocolCharsView) then begin
        DrawFileMgr6;
        exit;
      end;
    end;
    fillchar(Val27, 8, 0);
    Val26 := byte(pos('.PNT', FileFlag26View)<>0);
    Val19 := pos('.', FileFlag26View);
    if (Val19<>0) and ((FileFlag26Buffer[Val19 + 1]) in ProtocolCharsView) and
      ((FileFlag26Buffer[Val19 + 2]) in ProtocolCharsView)
  and ((
FileFlag26Buffer[Val19 + 3]) in ProtocolCharsView) then begin
      Val25 := 0;
      Num22 := HexToLong(copy(FileFlag26View, Val19 + 1, 3));
    end else begin
      Val25 := 1;
      Num22 := FidoNum2;
    end;
    if Val26<>0 then begin
      Temp14 := StripBackslash(FileFlag26View);
      Num21 := HexToLong(copy(Temp14, GetStrUtil12('\', Temp14) + 1, 4));
      Num20 := HexToLong(copy(Temp14, GetStrUtil12('\', Temp14) + 5, 4));
      Num19 := HexToLong(copy(Temp13, 1, 8));
    end else begin
      if Val22<>0 then begin
        Temp14 := Temp13;
        Temp13 := HexWord(word(InfoNum8 + (65536 - (HexToLong(copy(Temp14, 1, 4))))))+HexWord(word(FileNum17 + (
65536 - (HexToLong(copy(Temp14, 5, 4))))));
      end;
      Num21 := HexToLong(copy(Temp13, 1, 4));
      Num20 := HexToLong(copy(Temp13, 5, 4));
    end;
    WriteColourAt(Val17, ScreenRows - 2, SetuFlag34, ' '+PadRight(copy(FormatTermUtil3(Temp12), 1, 22), 22));
  end;
  { Call the file selection. }
  procedure RunFileMgr3;
  begin
    if FileFlag11Index>1 then begin
      FileMgrUnpackDate(FileFlag11Index, FilePosn2);
      dec(FileFlag11Index);
      dec(FilePosn2);
      PositionFileMgr(1);
      exit;
    end;
    if FilePosn2>1 then begin
      FileMgrUnpackDate(FileFlag11Index, FilePosn2);
      if FileFlag25<>0 then begin
        if FileFlag24=0 then begin
          DispatchWindows(2, 29, 6, 52, Val8 + 5, 1, SetuFlag33);
        end else begin
          DispatchWindows(2, 55, 6, 78, Val8 + 5, 1, SetuFlag33);
        end;
      end else begin
        DispatchWindows(2, 29, 6, 78, Val8 + 5, 1, SetuFlag33);
      end;
      dec(FilePosn2);
      FileMgrUnpackDate(FileFlag11Index, FilePosn2);
      PositionFileMgr(1);
    end;
  end;
  { Call the file selection. }
  procedure RunFileMgr4;
  begin
    if FilePosn2<Num8 then begin
      if Val8>FileFlag11Index then begin
        FileMgrUnpackDate(FileFlag11Index, FilePosn2);
        inc(FileFlag11Index);
        inc(FilePosn2);
        PositionFileMgr(1);
        exit;
      end;
      FileMgrUnpackDate(FileFlag11Index, FilePosn2);
      if FileFlag25<>0 then begin
        if FileFlag24=0 then begin
          DispatchWindows(1, 29, 6, 52, Val8 + 5, 1, SetuFlag33);
        end else begin
          DispatchWindows(1, 55, 6, 78, Val8 + 5, 1, SetuFlag33);
        end;
      end else begin
        DispatchWindows(1, 29, 6, 78, Val8 + 5, 1, SetuFlag33);
      end;
      inc(FilePosn2);
      FileMgrUnpackDate(FileFlag11Index, FilePosn2);
      PositionFileMgr(1);
    end;
  end;
  { Paint file mgr. }
  procedure PaintFileMgr;
  begin
    ColourRect(8, 15, 26, 15, SetuFlag33);
    case FileFlag22 of
      1: begin
        ColourRect(8, 15, 10, 15, FileFlag16);
      end;
      2: begin
        ColourRect(12, 15, 14, 15, FileFlag16);
      end;
      3: begin
        ColourRect(16, 15, 19, 15, FileFlag16);
      end;
      4: begin
        ColourRect(21, 15, 23, 15, FileFlag16);
      end;
      5: begin
        ColourRect(25, 15, 26, 15, FileFlag16);
      end;
    end;
  end;
  { Check the file operation. }
  procedure FileMgrAssignFile(Temp8: word);
  var
    Arg2: array[1..2] of byte;
  begin
    assign(ImpoArea5, FileFlag26View+PField11(Total10)^.v[Temp8]);
    erase(ImpoArea5);
    if ioresult<>0 then begin
      ShowErrorMessage('Could not delete: '+PField11(Total10)^.v[Temp8], 1);
    end;
    if FilePosn2>Num8 then begin
      FilePosn2 := Num8;
    end;
    if FileFlag11Index>Num8 then begin
      FileFlag11Index := Num8;
    end;
    if FileFlag11Index=0 then begin
      FileFlag11Index := 1;
    end;
    if FilePosn2=0 then begin
      FilePosn2 := 1;
    end;
  end;
  { Save the screen for the dialogue. }
  procedure FileMgrGetDirectoryDrive;
  var
    Buf210: array[1..2] of byte;
    Val21: byte;
    Val22: byte absolute Val21;
    Buf221: byte;
    Val23: byte absolute Buf221;
    Val24: byte;
    Val25: byte absolute Val24;
  begin
    ImpoFlag7Text := LongStr(FileTotal);
    SetuNum5 := ShowTermUtil2(ImpoFlag7Text, 'Warn below value', 18, ConfigCharsView);
    if (SetuNum5<>27) and (SetuNum5<>65535) then begin
      FileTotal := LeadingNumber(ImpoFlag7Text);
    end else begin
      exit;
    end;
    ImpoFlag7Text := '30';
    SetuNum5 := ShowTermUtil2(ImpoFlag7Text, 'Delay seconds', 16, ConfigCharsView);
    if (SetuNum5<>27) and (SetuNum5<>65535) then begin
      Val25 := word(LeadingNumber(ImpoFlag7Text));
    end else begin
      exit;
    end;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, InfoFlag14, InfoFlag14, 0, 0, InfoFlag15, '');
    for FileNum19 := 2 to 25 do begin
      WriteAt(1, FileNum19Value, '³');
      WriteAt(80, FileNum19Value, '³');
    end;
    WriteAt(1, 1, chr(WindFlag));
    WriteAt(80, 1, chr(WindFlag2));
    WriteAt(2, 1, 'Drive  Size          Free  Current dir  Total             Free');
    repeat
      FidoFlag23 := 0;
      FileFlag33 := 0;
      FileFlag34 := 0;
      UserFlag51 := InfoFlag15;
      for FileNum19 := 3 to 26 do begin
        WriteAt(4, FileNum19 - 1, chr(FileNum19 + 64));
        if NumFmtCallDos2(FileNum19Value)<>0 then begin
          NumFFlag := FileNum19 - 1;
          SetNumFmt(NumFmtCallDos6, Val23);
          CallTotal3 := ((Val22 + (longint(Val23) * 60)) * 75) * NumFmtCallDos5(0);
          WriteColourAt(7, FileNum19 - 1, InfoFlag15, 'CD-ROM  App. '+NumberField(CallTotal3 div 1000000, 4)+' MB');
          getdir(FileNum19Value, ImpoFlag7Text);
          WriteAt(29, FileNum19 - 1, ImpoFlag7Text);
        end else begin
          if (Buf214[FileNum19]<>0) and (DriveCapacity(FileNum19Value)<>(-1)) then begin
            if DriveCapacity(FileNum19Value)=1 then begin
              WriteAt(6, FileNum19 - 1, '>1 Giga');
              FileFlag33 := 1;
            end else begin
              WriteAt(8, FileNum19 - 1, NumberField(DriveCapacity(FileNum19Value) div 1000000, 4)+'M');
            end;
            CallTotal5 := DriveFree(FileNum19Value);
            if CallTotal5<FileTotal then begin
              UserFlag51 := InfoFlag15 or 128;
              FidoFlag23 := 1;
            end else begin
              UserFlag51 := InfoFlag15;
            end;
            if CallTotal5=0 then begin
              WriteAt(20, FileNum19 - 1, '>1 Giga');
              FileFlag34 := 1;
            end else begin
              WriteAt(13, FileNum19 - 1, StrUtilCopyText3(CallTotal5, 14));
            end;
            UserFlag51 := InfoFlag15;
            getdir(FileNum19Value, ImpoFlag7Text);
            UIFlag45Text := AddBackslash(ImpoFlag7Text)+'.';
            if CanonicalPath(UIFlag45Text)<>0 then begin
              ImpoFlag7Text := UIFlag45Text;
            end;
            WriteAt(29, FileNum19 - 1, ImpoFlag7Text);
          end;
        end;
      end;
      CallTotal3 := 0;
      CallTotal4 := 0;
      for FileNum19 := 3 to 26 do begin
        if Buf214[FileNum19]<>0 then begin
          CallTotal5 := DriveCapacity(FileNum19Value);
          CallTotal6 := DriveFree(FileNum19Value);
          inc(CallTotal3, CallTotal5);
          inc(CallTotal4, CallTotal6);
          Buf214[FileNum19] := 0;
          for SetuNum5 := 3 to 26 do begin
            if (Buf214[SetuNum5]<>0) and (DriveFree(SetuNum5Value)=CallTotal6) then begin
              Buf214[SetuNum5] := 0;
            end;
          end;
        end;
      end;
      if FileFlag33<>0 then begin
        WriteAt(49, 1, '>1 Giga');
      end else begin
        WriteAt(49, 1, NumberField(CallTotal3 div 1000000, 5)+'M');
      end;
      if FileFlag34<>0 then begin
        WriteAt(65, 1, '>1 Giga');
      end else begin
        WriteAt(65, 1, StrUtilCopyText3(CallTotal4, 14));
      end;
      if (ScreenRows>25) and ((FileFlag33<>0) or (FileFlag34<>0)) then begin
        WriteColourAt(22, 26, InfoFlag14, '(OS fails to report larger than 1 Giga)');
      end;
      if FidoFlag23<>0 then begin
        for FileNum19 := 1 to 3 do begin
          ShowTermUtilTransfer(3);
        end;
      end;
      UserFlag51 := InfoFlag14;
      StartClock(7);                                                    { Mark the start of the interval. }
      while (Val25>ElapsedSecs(7)) and (KeyReady=0) do begin
        RunTaskEnv2;
      end;
      for FileNum19 := 3 to 26 do begin
        if DriveCapacity(FileNum19Value)<>(-1) then begin
          Buf214[FileNum19] := 1;
        end else begin
          Buf214[FileNum19] := 0;
        end;
      end;
    until KeyReady<>0;
    ScanWinPick2;
    CloseWindow;
  end;
  { Allocate the work area. }
  procedure FileMgrAllocBuffer;
  begin
    FileFlag := 0;
    if maxavail>8548 then begin
      getmem(Addr3, 6500);
      Val3 := 0;
      if TermUtilAssignFile('TERMINAT.EXT')<>0 then begin
        {$I+}while ((byte(eof(FidoStream)))=0) and (Val3<100) do begin{$I-}
          {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
          if (ImpoFlag7<>0) and (FidoFlag24<>37) and (NodeFlag9=58) then begin
            inc(Val3);
            PField3(Total16)^[Val3].v := UpperString(TrimRight(copy(ImpoFlag7Text, 1, 3)));
            PField7(Total16)^.v[Val3].v := StrUtilCopyText6(ImpoFlag7Text, 5);
            ImpoFlag7Text := WordAt(PField8(Total16)^.v[Val3], 1);
            if (ImpoFlag7<>0) and (FidoFlag24<>92) and (ImpoFlag8<>58) and (pos('\', ImpoFlag7Text)<>0) then begin
              PField7(Total16)^.v[Val3].v := ProgFlagView+PField8(Total16)^.v[Val3];
            end;
          end;
        end;
        close(FidoStream);
        FidoNum3 := ioresult;
        FileFlag := 1;
      end;
    end;
  end;
  { Allow for the current screen height. }
  procedure DrawFileMgrName;
  begin
    UserFlag51 := SetuFlag31;
    if FileFlag25<>0 then begin
      WriteAt(28, 5, 'Ã´ Ã'+RepeatChar(196, 21)+'ÂÂ'+RepeatChar(196, 21)+'´ Ã´');
      for FileNum19 := 6 to word(ScreenRows) - 3 do begin
        WriteAt(53, FileNum19Value, '³³');
      end;
      WriteAt(30, ScreenRows - 2, RepeatChar(196, 48));
      WriteAt(53, ScreenRows - 2, 'ÁÁ');
      PutCellAttr(30, 5, SetuFlag34);
      PutCellAttr(77, 5, SetuFlag34);
      WriteColourAt(30, 4, SetuFlag33, 'Name              Size    Name              Size');
    end else begin
      WriteAt(28, 5, 'Ã'+RepeatChar(196, 50)+'´');
      WriteAt(76, 5, '´ Ã');
      WriteAt(53, ScreenRows - 2, 'ÄÄ');
      WriteColourAt(30, 4, SetuFlag33, 'Name          Date      Time     Size Attr  -=> ');
    end;
    DrawFileMgr2;
  end;
  { Set the file selection. }
  procedure SetFileMgr2;
  begin
    if FileFlag25<>0 then begin
      FileFlag24 := byte(FileFlag24=0);
      ProcessFileMgr;
      SetFileMgr(1);
      PositionFileMgr(0);
      FileFlag24 := byte(FileFlag24=0);
      ProcessFileMgr;
      SetFileMgr(1);
      exit;
    end;
    ProcessFileMgr;
    SetFileMgr(0);
    ProcessFileMgr;
    SetFileMgr(1);
  end;
  { Call the file selection. }
  procedure RunFileMgr5;
  var
    Buf221: array[1..4] of byte;
    Total17: longint absolute Buf221;
    Buf222: array[1..4] of byte;
    Total18: longint absolute Buf222;
    Buf217: array[1..4] of byte;
    Total19: longint absolute Buf217;
    { Start the directory search. }
    procedure FileMgrFindFileDirectory(TCharArray1: TStr79);
    var
      Buf226: array[1..14] of byte;
      Temp15: string absolute Buf226;
      Buf210: array[1..8] of byte;
      Val29: byte;
      Val30: byte absolute Val29;
      Buf227: array[1..21] of byte;
      Temp16: TByteArray43 absolute Buf227;
      Buf228: array[1..4] of byte;
      Total20: longint absolute Buf228;
      Buf229: array[1..4] of byte;
      Total21: longint absolute Buf229;
    begin
      inc(Total17, 1);
      {$I+}write(output, '                       '+StripBackslash(fexpand(TCharArray1))); {$I-}
      findfirst(TCharArray1+'*.*', 63, SearchRec(ConfBuf9View));
      Total20 := 0;
      Total21 := 0;
      while (DosStatus=0) and (LastKey=0) do begin
        if (FileFlag40 and 16)<>16 then begin
          inc(Total20, HostTotal);
          inc(Total21, 1);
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
      {$I+}writeln(output, chr(13), StrUtilCopyText3(Total20, 14)+' '+NumberField(Total21, 5)); {$I-}
      inc(Total18, Total20);
      inc(Total19, Total21);
      findfirst(TCharArray1+'*.*', 63, SearchRec(Temp16));              { Start the directory search. }
      while (DosStatus=0) and (LastKey=0) do begin
        if (Temp15<>'.') and (Temp15<>'..') and ((Val30 and 16)=16) then begin
          FileMgrFindFileDirectory(TCharArray1+Temp15+'\');
        end;
        findnext(SearchRec(Temp16));
      end;
    end;
  begin
    StartClock(6);
    OpenWindow(1, 1, ScreenCols, ScreenRows, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32,
' Size of directory and sub-directories (Preorder) Space=Pause ');
    Total19 := 0;
    Total18 := 0;
    Total17 := 0;
    WriteColourAt(0, 2, SetuFlag31, 'Ã'+RepeatChar(196, ScreenCols - 2)+'´');
    WriteColourAt(11, 1, FileFlag16, 'Size Files   Path');
    WriteColourAt(30, 1, SetuFlag34, FileFlag26View);
    inc(StarFlag25Word, 512);
    MoveCursor(1, 1);
    UserFlag51 := SetuFlag33;
    LastKey := 0;
    FileMgrFindFileDirectory(FileFlag26View);
    UserFlag51 := FileFlag16 or 128;
    if LastKey<>0 then begin
      {$I+}writeln(output, '    Terminated'); {$I-}
    end;
    UserFlag51 := SetuFlag34;
    {$I+}writeln(output, #10+StrUtilCopyText3(Total18, 14)+' '+NumberField(Total19, 5)+'   ', (Total18 div 1048576),
' mb (1048k)   ', (Total18 div 1024000), ' mb (1024k)   ', (Total18 div 1000000), ' mb (1000k)'); {$I-}
    {$I+}writeln(output, '                       Searched ', Total17, ' directories in ', ElapsedSecs(6), ' seconds');
  {$I-}
    if FileFlag38Word=0 then begin
      FileFlag38Word := 1;
    end;
    {$I+}writeln(output, '                       Transfer time '+PadTermEng(Total18 div FileFlag38Word)+' with '+LongStr(
FileFlag38Word)+' Characters Per Second'); {$I-}
    ScanWinPick2;
    LastKey := ReadKeyCode;
    CloseWindow;
  end;
  { Call the file selection. }
  procedure RunFileMgr6;
  var
    Buf230: array[1..128] of byte;
    Val31: byte absolute Buf230;
    Temp17: file absolute Buf230;
    Buf231: array[1..4] of byte;
    Total22: longint absolute Buf231;
    Buf232: array[1..4] of byte;
    Total23: longint absolute Buf232;
    Buf233: array[1..4] of byte;
    Total24: longint absolute Buf233;
    { Start the directory search. }
    procedure FileMgrFindFileDirectory2(TCharArray1: TStr79);
    var
      Buf226: array[1..14] of byte;
      Temp15: string absolute Buf226;
      Buf210: array[1..8] of byte;
      Val29: byte;
      Val30: byte absolute Val29;
      Buf227: array[1..21] of byte;
      Temp16: TByteArray43 absolute Buf227;
      Buf228: array[1..4] of byte;
      Total20: longint absolute Buf228;
      Buf229: array[1..4] of byte;
      Total21: longint absolute Buf229;
    begin
      findfirst(TCharArray1+'*.*', 63, SearchRec(Temp16));
      while (DosStatus=0) and (KeyReady=0) do begin
        if (Temp15<>'.') and (Temp15<>'..') and ((Val30 and 16)=16) then begin
          FileMgrFindFileDirectory2(TCharArray1+Temp15+'\');
        end;
        findnext(SearchRec(Temp16));
      end;
      inc(Total22, 1);
      {$I+}write(output, RepeatChar(32, 23)+StripBackslash(fexpand(TCharArray1))); {$I-}
      Total20 := 0;
      Total21 := 0;
      findfirst(TCharArray1+'*.*', 63, SearchRec(ConfBuf9View));        { Start the directory search. }
      while (DosStatus=0) and (KeyReady=0) do begin
        assign(Temp17, TCharArray1+FidoFlag27Text);
        setfattr(Val31, 32);
        if ioresult<>0 then begin
        end;
        if (FileFlag40 and 16)<>16 then begin
          inc(Total20, HostTotal);
          inc(Total21, 1);
          erase(Temp17);
          if ioresult<>0 then begin
          end;
        end else begin
          if (FidoFlag27Text<>'.') and (FidoFlag27Text<>'..') and ((FileFlag40 and 16)=16) then begin
            rmdir(TCharArray1+FidoFlag27Text);
            if ioresult<>0 then begin
            end;
          end;
        end;
        findnext(SearchRec(ConfBuf9View));
      end;
      {$I+}writeln(output, chr(13), StrUtilCopyText3(Total20, 14)+' '+NumberField(Total21, 5)); {$I-}
      inc(Total23, Total20);
      inc(Total24, Total21);
    end;
  begin
    FidoFlag23 := 0;
    FileNum19 := 0;
    findfirst(FileFlag26View+PField11(Total10)^.v[FilePosn2]+'\*.*', 63, SearchRec(ConfBuf9View));
    while DosStatus=0 do begin
      if (FidoFlag27Text<>'.') and (FidoFlag27Text<>'..') then begin
        inc(FileNum19);
      end;
      findnext(SearchRec(ConfBuf9View));
    end;
    if FileNum19=0 then begin
      if ConfirmChoice('Remove empty directory ?', 0, 1)<>0 then begin
        rmdir(FileFlag26View+PField11(Total10)^.v[FilePosn2]);
        FidoNum3 := ioresult;
        if FidoNum3<>0 then begin
          ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
        end;
      end;
      exit;
    end;
    FidoFlag23 := ConfirmChoice(PField11(Total10)^.v[FilePosn2]+' has entries, kill all sub-directories ?', 0, 0);
    if FidoFlag23<>0 then begin
      FidoFlag23 := ConfirmChoice('Are you sure ?', 0, 0);
    end;
    if FidoFlag23<>0 then begin
      StartClock(6);                                                    { Mark the start of the interval. }
      OpenWindow(1, 1, ScreenCols, ScreenRows, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32,
' Size of directory and sub-directories (Postorder) ');
      Total24 := 0;
      Total23 := 0;
      Total22 := 0;
      WriteColourAt(0, 2, SetuFlag31, 'Ã'+RepeatChar(196, ScreenCols - 2)+'´');
      WriteColourAt(11, 1, FileFlag16, 'Size Files   Path');
      WriteColourAt(30, 1, SetuFlag34, FileFlag26View);
      inc(StarFlag25Word, 512);
      MoveCursor(1, 1);
      UserFlag51 := SetuFlag33;
      FileMgrFindFileDirectory2(FileFlag26View+PField11(Total10)^.v[FilePosn2]+'\');
      UserFlag51 := FileFlag16 or 128;
      if KeyReady<>0 then begin
        {$I+}writeln(output, '    Terminated'); {$I-}
      end else begin
        rmdir(FileFlag26View+PField11(Total10)^.v[FilePosn2]);
        FidoNum3 := ioresult;
        if FidoNum3<>0 then begin
          ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
        end;
      end;
      UserFlag51 := SetuFlag34;
      {$I+}writeln(output, #10+StrUtilCopyText3(Total23, 14)+' '+NumberField(Total24, 5)+'   ', (Total23 div 1048576),
' mb (1048k)   ', (Total23 div 1024000), ' mb (1024k)   ', (Total23 div 1000000), ' mb (1000k)'); {$I-}
      {$I+}writeln(output, '                       Killed ', Total22, ' directories in ', ElapsedSecs(6), ' seconds');
  {$I-}
      ScanWinPick2;
      LastKey := ReadKeyCode;
      CloseWindow;
    end;
  end;
  { Extract the required part of the string. }
  function PadFileMgr2(Temp8: string): byte;
  var
    Val32: byte;
    Val33: byte absolute Val32;
    Val34: byte;
    Val35: byte absolute Val34;
    Buf234: array[1..4] of byte;
    Buf235: array[0..1] of byte absolute Buf234;
    Temp18: TStr3 absolute Buf234;
    Buf236: array[1..4] of byte;
    Buf237: array[0..1] of byte absolute Buf236;
    Temp19: TStr3 absolute Buf236;
  begin
    PadFileMgr2 := 0;
    Temp8 := Temp8+'  ';
    Temp8 := copy(Temp8, 1, 3);
    for Val33 := 1 to Val3 do begin
      Temp18 := PadRight(PField4(Total16)^[Val33], 3);
      Temp19 := Temp8;
      for Val35 := 1 to 3 do begin
        if Buf235[Val35]=63 then begin
          Buf237[Val35] := 63;
        end;
      end;
      if Temp19=Temp18 then begin
        PadFileMgr2 := Val33;
        exit;
      end;
    end;
  end;
  { Call the file selection. }
  procedure RunFileMgr9;
    { Scan the file selection. }
    procedure ScanFileMgr2;
    begin
      SetuNum5 := FilePosn2 + 1;
      while ((PField12(Total10)^.v[SetuNum5].v)<>ImpoFlag6) and (SetuNum5<=Num8) do begin
        inc(SetuNum5);
      end;
      if SetuNum5>Num8 then begin
        SetuNum5 := 1;
        while ((PField12(Total10)^.v[SetuNum5].v)<>ImpoFlag6) and (SetuNum5<=Num8) do begin
          inc(SetuNum5);
        end;
      end;
      if (Num8 + 1)<>SetuNum5 then begin
        FilePosn2 := SetuNum5;
        DrawFileMgr3;
      end;
    end;
  begin
    for FileNum19 := 1 to 26 do begin
      if HostFlag2Buffer[FileNum19]=(LastKey - 256) then begin
        ImpoFlag6 := FileNum19 + 64;
        ScanFileMgr2;
        FileNum19 := 27;
        LastKey := 0;
        exit;
      end;
    end;
    if (LastKey>=376) and (LastKey<=385) then begin
      if LastKey=385 then begin
        LastKey := 375;
      end;
      ImpoFlag6 := LastKey - 327;
      ScanFileMgr2;
      LastKey := 0;
      exit;
    end;
  end;
  { Confirm Delete. }
  procedure FileMgrAllocBufferFiles2;
  begin
    UserFlag51 := SetuFlag33;
    WriteAt(2, 6, 'Selected');
    WriteAt(2, 7, 'Bytes');
    WriteAt(2, 8, 'Transfer time =>');
    if Arg=0 then begin
      WriteAt(2, 10, 'Enter Start uploading');
      ColourRect(2, 10, 6, 10, FileFlag16);
    end else begin
      if Arg=2 then begin
        WriteAt(2, 10, 'Enter to select file');
        ColourRect(2, 10, 6, 10, FileFlag16);
      end;
    end;
    WriteAt(2, 11, #27#26'.\  Directory commands');
    ColourRect(3, 11, 5, 11, FileFlag16);
    WriteAt(2, 12, '+-*   All  Space (Un)Tag');
    ColourRect(13, 12, 17, 13, FileFlag16);
    ColourRect(3, 12, 4, 12, FileFlag16);
    WriteAt(2, 13, 'TAB   Change to window');
    ColourRect(3, 13, 4, 13, FileFlag16);
    WriteAt(2, 14, 'T     CPS estimate');
    WriteAt(2, 15, 'Sort  Nam/Ext/Date/Siz/No ');
    ColourRect(2, 11, 2, 15, FileFlag16);
    PutCellAttr(14, 14, FileFlag16);
    WriteAt(2, 16, 'Copy');
    WriteAt(2, 17, 'Move');
    WriteAt(2, 18, 'Rename');
    WriteAt(2, 19, 'Delete');
    WriteAt(2, 20, 'Attributes');
    WriteAt(2, 21, 'Jump to DOS');
    ColourRect(2, 16, 2, 21, FileFlag16);
    WriteAt(2, 22, 'Compare menu');
    PutCellAttr(13, 22, FileFlag16);
    if StarFlag23=0 then begin
      WriteAt(2, 23, 'Send name');
      PutCellAttr(7, 23, FileFlag16);
    end;
    FileNum19Count := 1048592;
    if ScreenRows>=34 then begin
      FileNum19Count := 1572866;
    end;
    WriteAt(FileNum19Value, SetuNum5Value, 'Dir size');
    WriteAt(FileNum19Value, SetuNum5 + 1, 'View');
    WriteAt(FileNum19Value, SetuNum5 + 2, 'Edit');
    WriteAt(FileNum19Value, SetuNum5 + 3, 'File Find');
    WriteAt(FileNum19Value, SetuNum5 + 4, 'Windows');
    WriteAt(FileNum19Value, SetuNum5 + 5, 'Disk info');
    WriteAt(FileNum19Value, SetuNum5 + 6, 'Extensions');
    WriteAt(FileNum19Value, SetuNum5 + 7, 'DOS command');
    PutCellAttr(FileNum19 + 6, SetuNum5Value, FileFlag16);
    ColourRect(FileNum19Value, SetuNum5 + 1, FileNum19Value, SetuNum5 + 4, FileFlag16);
    ColourRect(FileNum19 + 1, SetuNum5 + 5, FileNum19 + 1, SetuNum5 + 7, FileFlag16);
  end;
begin
  Num6 := 0;
  Total8 := 0;
  Total12 := 0;
  Total14 := 0;
  Num8 := 0;
  Num7 := 0;
  Total9 := 0;
  Total13 := 0;
  Total15 := 0;
  Num9 := 0;
  LastKey := 0;
  if maxavail>63488 then begin
    getmem(Addr, 23552);                                                { Allocate the work area. }
    getmem(Addr2, 23552);
  end else begin
    ShowErrorMessage('Need more memory for filemanager', 1);
    exit;
  end;
  OpenWindow(1, 1, ScreenCols, ScreenRows, SetuFlag31, SetuFlag33, 0, 0, SetuFlag32, '');
  case Arg of
    0: begin
      ImpoFlag7Text := ' Select files to upload ';
    end;
    1: begin
      ImpoFlag7Text := ' File manager ';
    end;
    2: begin
      ImpoFlag7Text := ' Select file ';
    end;
  end;
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ImpoFlag7Text);
  WriteColourAt(1, 0, SetuFlag32, chr(HelpFlag3)+' Terminate Commander '+chr(HelpFlag2));
  PutCellAttr(1, 0, SetuFlag31);
  PutCellAttr(23, 0, SetuFlag31);
  RunWindows4;
  DrawTermEng(0, ScreenRows - 1);
  UserFlag51 := SetuFlag31;
  WriteAt(28, ScreenRows - 2, 'À'+RepeatChar(196, 50)+'Ù');
  WriteAt(0, 3, 'Ã'+RepeatChar(196, 78)+'´');
  for FileNum19 := 4 to word(ScreenRows) - 3 do begin
    WriteAt(28, FileNum19Value, '³');
  end;
  WriteAt(28, 3, 'Â');
  WriteAt(0, 9, 'Ã'+RepeatChar(196, 27)+'´');
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Ctrl+drive to change:');
  ColourRect(2, 1, 11, 1, FileFlag16);
  WriteAt(2, 2, 'Mask:              Path:');
  PutCellAttr(5, 2, FileFlag16);
  PutCellAttr(21, 2, FileFlag16);
  WriteAt(2, 4, 'Disk size');
  WriteAt(2, 5, 'Disk free');
  if FileFlag30<>0 then begin
    FileMgrAllocBufferFiles2;
  end;
  PaintFileMgr;
  DrawFileMgrName;
  Val8 := ScreenRows - 8;
  FileFlag38Word := FileNum18;
  FileMgrAllocBuffer;
  if StarFlag23<>0 then begin
    FileFlag26View := AddBackslash(ShellDirectory);
  end;
  if Arg=0 then begin
    if FileFlag24<>0 then begin
      ProcessFileMgr;
    end;
    FileFlag24 := 0;
    if FileFlag19=0 then begin
      FileFlag26View := AddBackslash(ShellDirectory);
    end else begin
      if (FileFlag20<>92) and (FileFlag21<>58) then begin
        FileFlag26View := ProgFlagView+FileFlag19View;
      end else begin
        FileFlag26View := FileFlag19View;
      end;
    end;
  end;
  fillchar(Val13, 26, 0);
  Val13 := 1;
  Val11 := 1;
  SetFileMgr2;
  for CallTotal3 := 3 to 26 do begin
    CallTotal4 := longint(1) shl CallTotal3;
    if (InfoTotal9 and CallTotal4)<>0 then begin
      if DriveCapacity(CallTotal3Value)<>(-1) then begin
        Buf214[CallTotal3Word] := 1;
      end else begin
        Buf214[CallTotal3Word] := 0;
      end;
    end;
  end;
  DrawFileMgr4;
  repeat
    SetHelpTopic('FILEMANA.HLP', '');                                   { Select help for this screen. }
    if SetuFlag81<>0 then begin
      WriteColourAt(30, ScreenRows - 2, FileFlag16, 'Q = Quiet');
    end else begin
      RunFileMgr8;
    end;
    StartClock(6);
    UserFlag := 1;
    LastKey := ReadKeyCode;
    if (LastKey>=1) and (LastKey<=26) and (GetWinPick3<>0) then begin
      getdir(WinPFlag8, FileFlag26View);
      FileFlag26View := AddBackslash(FileFlag26View);
      FileFlag9 := 0;
      FilePosn2 := 1;
      FileFlag11Index := 1;
      SetFileMgr(1);
      LastKey := 0;
    end else begin
      if (Arg=0) and (LastKey=13) and (((PField5(Total10)^.v[FilePosn2].v) and 16)=16) then begin
        FileNum19 := 0;
        for SetuNum5 := 1 to Num8 do begin
          if (PField(Total10)^[SetuNum5].v)<>0 then begin
            inc(FileNum19);
          end;
        end;
        if FileNum19=0 then begin
          LastKey := 0;
        end;
      end else begin
        if (Arg=2) and (LastKey=13) then begin
          if ((PField5(Total10)^.v[FilePosn2].v) and 16)=16 then begin
            LastKey := 0;
          end;
        end else begin
          if (Val3>0) and (not (Arg in [0, 2])) and (LastKey=13) and (((PField5(Total10)^.v[FilePosn2].v) and 16)<>16)
then begin
            FileNum19 := pos('.', PField11(Total10)^.v[FilePosn2]);
            if FileNum19<>0 then begin
              ImpoFlag7Text := copy(PField11(Total10)^.v[FilePosn2], FileNum19 + 1, 3);
              SetuNum5 := PadFileMgr2(ImpoFlag7Text);
              if SetuNum5<>0 then begin
                ImpoFlag7Text := PField8(Total16)^.v[SetuNum5];
                if (pos('@LIST', UpperString(ImpoFlag7Text)))<>0 then begin
                  RunFileView(FileFlag26View+PField11(Total10)^.v[FilePosn2], 0, 0);
                end else begin
                  FileFlag36View := PField11(Total11)^.v[FileNum3];
                  FidoArea5 := PField11(Total10)^.v[FilePosn2];
                  NodeFlag11View := StripBackslash(InfoFlag88View);
                  NodeArea2 := StripBackslash(FileFlag26View);
                  KeysFlag30View := FileFlag26View+PField11(Total10)^.v[FilePosn2];
                  ChangeDirectory(FileFlag26View);
                  if (RunExternalProgram('', PField8(Total16)^.v[SetuNum5], 0, 0, 0))<>0 then begin
                  end;
                  getdir(0, FileFlag26View);
                  FileFlag26View := AddBackslash(FileFlag26View);
                  SetFileMgr2;
                end;
              end;
            end;
          end else begin
            if (LastKey<>27) and (LastKey<>13) then begin
              if (Num8>0) and (LastKey>256) then begin
                RunFileMgr9;
              end;
              case LastKey of
                81, 113: begin
                  FileFlag30 := byte(FileFlag30=0);
                  if FileFlag30<>0 then begin
                    FileMgrAllocBufferFiles2;
                  end else begin
                    ProcessWindows(1, 6, 27, 8, 32);
                    ProcessWindows(1, 10, 27, 23, 32);
                  end;
                  DrawFileMgr;
                end;
                328: begin
                  RunFileMgr3;
                end;
                336: begin
                  RunFileMgr4;
                end;
                329: begin
                  if FilePosn2>1 then begin
                    dec(FilePosn2, Val8);
                    if FilePosn2<1 then begin
                      FilePosn2 := 1;
                    end;
                    FileFlag11Index := 1;
                    DrawFileMgr3;
                  end;
                end;
                337: begin
                  if FilePosn2<Num8 then begin
                    inc(FilePosn2, Val8);
                    if FilePosn2>Num8 then begin
                      FilePosn2 := Num8;
                    end;
                    if Val8<Num8 then begin
                      FileFlag11Index := Val8;
                    end else begin
                      FileFlag11Index := Num8;
                    end;
                    DrawFileMgr3;
                  end;
                end;
                327: begin
                  if FilePosn2>1 then begin
                    FilePosn2 := 1;
                    FileFlag11Index := 1;
                    DrawFileMgr3;
                  end;
                end;
                335: begin
                  if FilePosn2<Num8 then begin
                    if Val8<Num8 then begin
                      FileFlag11Index := Val8;
                    end else begin
                      FileFlag11Index := Num8;
                    end;
                    FilePosn2 := Num8;
                    DrawFileMgr3;
                  end;
                end;
                331: begin
                  if (FileFlag26>3) or ((FileFlag26<>0) and (FileFlag28<>58)) then begin
                    FileNum19 := FileFlag26 - 1;
                    while (FileNum19>1) and (not ((FileFlag26Buffer[FileNum19 - 1]) in [58, 92])) do begin
                      dec(FileNum19);
                    end;
                    ImpoFlag7Text := StripBackslash(copy(FileFlag26View, FileNum19, 255));
                    delete(FileFlag26View, FileNum19, 255);
                    FileFlag26View := AddBackslash(FileFlag26View);
                    FilePosn2 := 1;
                    FileFlag11Index := 1;
                    SetFileMgr(0);
                    for FileNum19 := 1 to Num8 do begin
                      if PField11(Total10)^.v[FileNum19]=ImpoFlag7Text then begin
                        FilePosn2 := FileNum19;
                        for FileNum19 := 1 to 8 do begin
                          if FileFlag6Buffer[FileNum19]=ImpoFlag7Text then begin
                            FileFlag11Index := Slot145[FileNum19].v;
                            Slot146[FileNum19].v := 0;
                          end;
                        end;
                        FileNum19 := Num8;
                      end;
                    end;
                    DrawFileMgr3;
                  end;
                end;
                333: begin
                  if ((PField5(Total10)^.v[FilePosn2].v) and 16)=16 then begin
                    FileFlag26View := FileFlag26View+PField11(Total10)^.v[FilePosn2]+'\';
                    inc(FileFlag9);
                    if FileFlag9View>8 then begin
                      FileFlag9 := 1;
                    end;
                    Slot147[FileFlag9View].v := PField11(Total10)^.v[FilePosn2];
                    Slot145[FileFlag9View].v := FileFlag11;
                    FilePosn2 := 1;
                    FileFlag11Index := 1;
                    SetFileMgr(1);
                  end;
                end;
                92: begin
                  FileFlag9 := 0;
                  FileFlag26View := copy(FileFlag26View, 1, 2)+'\';
                  SetFileMgr(1);
                end;
                42: begin
                  if Num8>0 then begin
                    for FileNum19 := 1 to Num8 do begin
                      if ((PField5(Total10)^.v[FileNum19].v) and 16)<>16 then begin
                        PField(Total10)^[FileNum19].v := byte((PField(Total10)^[FileNum19].v)=0);
                      end;
                    end;
                    DrawFileMgr3;
                  end;
                end;
                43: begin
                  if Num8>0 then begin
                    for FileNum19 := 1 to Num8 do begin
                      if ((PField5(Total10)^.v[FileNum19].v) and 16)<>16 then begin
                        PField(Total10)^[FileNum19].v := 1;
                      end;
                    end;
                    DrawFileMgr3;
                  end;
                end;
                45: begin
                  if Num8>0 then begin
                    for FileNum19 := 1 to Num8 do begin
                      if ((PField5(Total10)^.v[FileNum19].v) and 16)<>16 then begin
                        PField(Total10)^[FileNum19].v := 0;
                      end;
                    end;
                    DrawFileMgr3;
                  end;
                end;
                271, 9: begin
                  PositionFileMgr(0);
                  FileFlag24 := byte(FileFlag24=0);
                  ProcessFileMgr;
                  DrawFileMgrName;
                  PaintFileMgr;
                  DrawFileMgr4;
                  DrawFileMgr5;
                  if FileFlag25<>0 then begin
                    DrawFileMgr;
                    if FileFlag27 in [65..66] then begin
                      SetFileMgr(1);
                    end else begin
                      PositionFileMgr(1);
                    end;
                  end else begin
                    if FileFlag27 in [65..66] then begin
                      SetFileMgr(1);
                    end else begin
                      DrawFileMgr3;
                    end;
                  end;
                  ChangeDirectory(FileFlag26View);
                end;
                338, 32: begin
                  if SetuFlag3=1 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    if (Num8>0) and (((GetDialogs2(ExtPFlag)<>0) and (Arg=0)) or (Arg=1)) then begin
                      if ((PField5(Total10)^.v[FilePosn2].v) and 16)<>16 then begin
                        PField(Total10)^[FilePosn2].v := byte((PField(Total10)^[FilePosn2].v)=0);
                        DrawFileMgr;
                        FileMgrUnpackDate(FileFlag11Index, FilePosn2);
                        PositionFileMgr(1);
                      end;
                      if ((PField(Total10)^[FilePosn2].v)<>0) and ((pos('.GIF', PField11(Total10)^.v[FilePosn2]))<>0)
then begin
                        FileFlag36View := PField11(Total10)^.v[FilePosn2];
                      end else begin
                        FileFlag36 := 0;
                      end;
                      if FileFlag18<>0 then begin
                        RunFileMgr4;
                      end;
                      if (KeyReady=0) and (FileFlag36<>0) and (FileMgrReadBlock(FileFlag36View)<>0) then begin
                        if (FileFlag25<>0) and (FileFlag24<>0) then begin
                          FileNum19 := 56;
                        end else begin
                          FileNum19 := 30;
                        end;
                        WriteColourAt(FileNum19Value, ScreenRows - 2, SetuFlag34, ' '+Temp6+Temp5+' '+LongStr(Num11)+'x'+
LongStr(Num10)+'x'+LongStr(Num12)+' ');
                        while KeyReady=0 do begin
                          RunTaskEnv2;
                        end;
                        WriteColourAt(FileNum19Value, ScreenRows - 2, SetuFlag31, RepeatChar(196, 23));
                      end;
                    end;
                  end;
                end;
                83, 115: begin
                  inc(FileFlag22);
                  if FileFlag22>5 then begin
                    FileFlag22 := 1;
                  end;
                  PaintFileMgr;
                  if FileFlag22=5 then begin
                    SetFileMgr(1);
                  end else begin
                    ScanFileMgr;
                    DrawFileMgr3;
                  end;
                end;
                84, 116: begin
                  SetuNum5 := DrawWinPick4(22, 14, SetuFlag34, SetuFlag35, 5, 65535, FileFlag38);
                  if FileFlag38Word<1 then begin
                    FileFlag38Word := 1;
                  end;
                  FileNum18 := FileFlag38Word;
                  WriteAt(22, 14, NumberField(FileFlag38Word, 5));
                  DrawFileMgr3;
                end;
                75, 107: begin
                  ImpoFlag7Text := FileArea;
                  SetuNum5 := GetTermEng3(8, 2, 12, ImpoFlag7Text);
                  if FileArea<>ImpoFlag7Text then begin
                    FileArea := ImpoFlag7Text;
                    FileFlag11Index := 1;
                    FilePosn2 := 1;
                    SetFileMgr(1);
                  end;
                  PositionFileMgr(1);
                end;
                80, 112: begin
                  repeat
                    ImpoFlag7Text := FileFlag26View;
                    SetuNum5 := GetTermEng3(27, 2, 51, ImpoFlag7Text);
                  until (TermUIFindFileDirectory(AddBackslash(fexpand(ImpoFlag7Text))))<>0;
                  if FileFlag26View<>ImpoFlag7Text then begin
                    FileFlag9 := 0;
                    FileFlag26View := AddBackslash(ImpoFlag7Text);
                    FileFlag11Index := 1;
                    FilePosn2 := 1;
                    SetFileMgr2;
                  end;
                  PositionFileMgr(1);
                end;
                65, 97: begin
                  if Num8>0 then begin
                    ShowTermUtil4;
                    OpenWindow(CentreCol - 10, 6, CentreCol + 10, 11, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' '+
  PField11(
Total10)^.v[FilePosn2]+' ');
                    UserFlag51 := SetuFlag33;
                    WriteAt(2, 1, 'Read only :');
                    WriteAt(2, 2, 'Hidden    :');
                    WriteAt(2, 3, 'System    :');
                    WriteAt(2, 4, 'Archive   :');
                    UserFlag51 := SetuFlag34;
                    PhonFlag40 := PField5(Total10)^.v[FilePosn2].v;
                    ProtFlag40 := 1;
                    repeat
                      WriteAt(14, 1, OnOff(byte((PhonFlag40 and 1)=1)));
                      WriteAt(14, 2, OnOff(byte((PhonFlag40 and 2)=2)));
                      WriteAt(14, 3, OnOff(byte((PhonFlag40 and 4)=4)));
                      WriteAt(14, 4, OnOff(byte((PhonFlag40 and 32)=32)));
                      LastKey := PickItem(1, 4, ProtFlag40, SetuFlag36, 1, 11, 0);
                      if LastKey<>27 then begin
                        case ProtFlag40 of
                          1: begin
                            if (PhonFlag40 and 1)=1 then begin
                              PhonFlag40 := PhonFlag40 and 254;
                            end else begin
                              PhonFlag40 := PhonFlag40 or 1;
                            end;
                          end;
                          2: begin
                            if (PhonFlag40 and 2)=2 then begin
                              PhonFlag40 := PhonFlag40 and 253;
                            end else begin
                              PhonFlag40 := PhonFlag40 or 2;
                            end;
                          end;
                          3: begin
                            if (PhonFlag40 and 4)=4 then begin
                              PhonFlag40 := PhonFlag40 and 251;
                            end else begin
                              PhonFlag40 := PhonFlag40 or 4;
                            end;
                          end;
                          4: begin
                            if (PhonFlag40 and 32)=32 then begin
                              PhonFlag40 := PhonFlag40 and 223;
                            end else begin
                              PhonFlag40 := PhonFlag40 or 32;
                            end;
                          end;
                        end;
                      end;
                    until LastKey=27;
                    CloseWindow;
                    CloseTermUtil;
                    if (PField5(Total10)^.v[FilePosn2].v)<>PhonFlag40 then begin
                      assign(ImpoArea5, FileFlag26View+PField11(Total10)^.v[FilePosn2]);
                      setfattr(ImpoArea5Value, PhonFlag40 and 239);
                      SetFileMgr(1);
                    end;
                  end;
                end;
                67, 99, 77, 109: begin
                  if ((Num8>0) and (((PField5(Total10)^.v[FilePosn2].v) and 16)<>16)) or (Num6>0) then begin
                    PhonNum3 := LastKey;
                    if (PhonNum3=77) or (PhonNum3=109) then begin
                      FileFlag33 := 1;
                    end else begin
                      FileFlag33 := 0;
                    end;
                    if Num6=0 then begin
                      ImpoFlag7Text := InfoFlag88View+PField11(Total10)^.v[FilePosn2];
                      if (ShowTermUtil3(ImpoFlag7Text, ' Enter filename or path to copy file to (PRN) ', 0))<>0 then begin
                        FileFlag37 := 0;
                        DialFlag20 := 0;
                        findfirst(AddBackslash(ImpoFlag7Text)+'*.*', 32, SearchRec(ConfBuf9View));
                        if (DosStatus=0) or (DosStatus=18) then begin
                          ImpoFlag7Text := AddBackslash(ImpoFlag7Text)+PField11(Total10)^.v[FilePosn2];
                        end;
                        if (FileFlag33<>0) and ((DosStatus=0) or (DosStatus=18) or (DosStatus=3)) and ((
  FileAttrAssignFile(FileFlag26View+
PField11(Total10)^.v[FilePosn2], ImpoFlag7Text, PhonNum3Value))=0) and (chr(FileFlag27)=copy(fexpand(ImpoFlag7Text), 1,
  1)) then begin
                          assign(ImpoArea5, FileFlag26View+PField11(Total10)^.v[FilePosn2]);
                          findfirst(ImpoFlag7Text, 32, SearchRec(ConfBuf9View));
                          if DosStatus=0 then begin
                            if ConfirmChoice('Overwrite: '+ImpoFlag7Text, 0, 1)<>0 then begin
                              assign(FileArea7, ImpoFlag7Text);
                              erase(FileArea7);
                              rename(ImpoArea5, ImpoFlag7Text);
                            end;
                          end else begin
                            rename(ImpoArea5, ImpoFlag7Text);
                          end;
                          FidoNum3 := ioresult;
                          if FidoNum3<>0 then begin
                            ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
                          end;
                        end else begin
                          if ((RunDialogs(FileFlag26View+PField11(Total10)^.v[FilePosn2], ImpoFlag7Text, PField9(
Total10)^.v[FilePosn2].v, 1))<>0) and (FileFlag33<>0) then begin
                            FileMgrAssignFile(FilePosn2);
                          end;
                          CloseWindow;
                        end;
                        SetFileMgr2;
                      end;
                    end else begin
                      ImpoFlag7Text := InfoFlag88View;
                      PhonNum3 := LastKey;
                      if ShowTermUtil3(ImpoFlag7Text, ' Enter path to copy/move tagged files to ', 0)<>0 then begin
                        ImpoFlag7Text := AddBackslash(fexpand(ImpoFlag7Text));
                        FileNum19 := Num8;
                        LastKey := 0;
                        FileFlag37 := 0;
                        DialFlag20 := 0;
                        FileFlag34 := 1;
                        while (LastKey<>27) and (FileNum19>=1) do begin
                          if (PField(Total10)^[FileNum19].v)<>0 then begin
                            if (FileFlag33<>0) and (FileFlag26View<>ImpoFlag7Text) and ((FileAttrAssignFile(
  FileFlag26View+PField11(
Total10)^.v[FileNum19], ImpoFlag7Text+PField11(Total10)^.v[FileNum19], EmsiFlag5))=0) and (chr(FileFlag27)=copy(fexpand(
ImpoFlag7Text), 1, 1)) then begin
                              assign(ImpoArea5, FileFlag26View+PField11(Total10)^.v[FileNum19]);
                              rename(ImpoArea5, ImpoFlag7Text+PField11(Total10)^.v[FileNum19]);
                              FidoNum3 := ioresult;
                              if FidoNum3<>0 then begin
                                assign(FileArea7, ImpoFlag7Text+PField11(Total10)^.v[FileNum19]);
                                if FileFlag37<>0 then begin
                                  erase(FileArea7);
                                  rename(ImpoArea5, ImpoFlag7Text+PField11(Total10)^.v[FileNum19]);
                                  FidoNum3 := ioresult;
                                end else begin
                                  FidoNum3 := 0;
                                  PhonFlag40 := ShowDialogs2(ImpoFlag7Text+PField11(Total10)^.v[FileNum19]+' exists',
'Overwrite', 'Overwrite all', 'Skip', 0, 1);
                                  case PhonFlag40 of
                                    0: begin
                                      LastKey := 27;
                                    end;
                                    1: begin
                                      erase(FileArea7);
                                      rename(ImpoArea5, ImpoFlag7Text+PField11(Total10)^.v[FileNum19]);
                                      FidoNum3 := ioresult;
                                    end;
                                    2: begin
                                      FileFlag37 := 1;
                                      erase(FileArea7);
                                      rename(ImpoArea5, ImpoFlag7Text+PField11(Total10)^.v[FileNum19]);
                                      FidoNum3 := ioresult;
                                    end;
                                    3: begin
                                      LastKey := 0;
                                    end;
                                  end;
                                end;
                              end;
                              if FidoNum3<>0 then begin
                                ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
                              end;
                            end else begin
                              FidoFlag23 := RunDialogs(FileFlag26View+PField11(Total10)^.v[FileNum19], ImpoFlag7Text+
  PField11(
Total10)^.v[FileNum19], PField9(Total10)^.v[FileNum19].v, FileFlag34);
                              FileFlag34 := 0;
                              if (FidoFlag23<>0) and (LastKey<>27) and (FileFlag33<>0) and ((PhonNum3=77) or (PhonNum3=
  109))
then begin
                                FileMgrAssignFile(FileNum19);
                              end;
                            end;
                          end;
                          dec(FileNum19);
                        end;
                        if FileFlag34=0 then begin
                          CloseWindow;
                        end;
                        SetFileMgr2;
                      end;
                    end;
                  end;
                end;
                82, 114: begin
                  if Num8>0 then begin
                    ImpoFlag7Text := PField11(Total10)^.v[FilePosn2];
                    if (ShowTermUtil3(ImpoFlag7Text, 'Rename', 1)<>0) and (ImpoFlag7Text<>PField11(
  Total10)^.v[FilePosn2]) then
begin
                      assign(ImpoArea5, FileFlag26View+PField11(Total10)^.v[FilePosn2]);
                      rename(ImpoArea5, FileFlag26View+ImpoFlag7Text);
                      if ioresult<>0 then begin
                        ShowErrorMessage('Could not rename', 1);
                      end;
                      SetFileMgr(1);
                    end;
                  end;
                end;
                87, 119: begin
                  PositionFileMgr(0);
                  FileFlag25 := byte(FileFlag25=0);
                  DrawFileMgrName;
                  if FileFlag25<>0 then begin
                    ProcessFileMgr;
                    FileFlag24 := byte(FileFlag24=0);
                    DrawFileMgr3;
                    PositionFileMgr(0);
                    ProcessFileMgr;
                    FileFlag24 := byte(FileFlag24=0);
                  end;
                  DrawFileMgr3;
                end;
                339, 68, 100: begin
                  if Num8>0 then begin
                    if Num6=0 then begin
                      if ((PField5(Total10)^.v[FilePosn2].v) and 16)<>16 then begin
                        if (ConfirmChoice('Delete '+PField11(Total10)^.v[FilePosn2], 0, 1))<>0 then begin
                          FileMgrAssignFile(FilePosn2);
                          if FileFlag26View=InfoFlag88View then begin
                            SetFileMgr2;
                          end else begin
                            SetFileMgr(1);
                          end;
                        end;
                      end else begin
                        RunFileMgr6;
                        SetFileMgr2;
                      end;
                    end else begin
                      if ((ConfirmChoice('Do you want to delete all '+LongStr(Num6)+' files', 0, 0))<>0) and (
ConfirmChoice('Are you sure', 0, 1)<>0) then begin
                        FileNum19 := Num8;
                        LastKey := 0;
                        while (LastKey<>27) and (FileNum19>=1) do begin
                          if (PField(Total10)^[FileNum19].v)<>0 then begin
                            FileMgrAssignFile(FileNum19);
                          end;
                          dec(FileNum19);
                        end;
                        if FileFlag26View=InfoFlag88View then begin
                          SetFileMgr2;
                        end else begin
                          SetFileMgr(1);
                        end;
                      end;
                    end;
                  end;
                end;
                86, 118: begin
                  if (Num8>0) and (((PField5(Total10)^.v[FilePosn2].v) and 16)<>16) and ((ReportDialogsList(ReplaceChars(
FileFlag26View+PField11(Total10)^.v[FilePosn2], [33], 1)))<>0) then begin
                    SetFileMgr(1);
                  end;
                end;
                69, 101: begin
                  if (Num8>0) and (((PField5(Total10)^.v[FilePosn2].v) and 16)<>16) and ((ReportDialogsEditor(
  ReplaceChars(
FileFlag26View+PField11(Total10)^.v[FilePosn2], [33], 1)))<>0) then begin
                    SetFileMgr2;
                  end;
                end;
                88, 120: begin
                  if TermUtilFindFile('TERMINAT.EXT')<>0 then begin
                    ImpoFlag7 := 0;
                    if UtilFlag8<>58 then begin
                      ImpoFlag7Text := ProgFlagView;
                    end;
                    if ReportDialogsEditor(ImpoFlag7Text+UtilFlag6View+'TERMINAT.EXT')<>0 then begin
                    end;
                  end else begin
                    if ReportDialogsEditor(UtilArea11+'EXT')<>0 then begin
                    end;
                  end;
                  FileMgrAllocBuffer;
                  SetFileMgr2;
                end;
                70, 102: begin
                  ImpoFlag7 := 0;
                  if (ShowTermUtil3(ImpoFlag7Text, ' Enter filename or wildcard (Q.*, D:*.GIF, C:\AUTOEXEC.*) ', 0))<>0
  then
begin
                    if (ImpoFlag7>1) and (ImpoFlag8<>58) then begin
                      ImpoFlag7Text := FileFlag26View+ImpoFlag7Text;
                    end;
                    if RunTermUI5(ImpoFlag7Text, 61, 0, 1)<>0 then begin
                      FileFlag26View := ImpoFlag7Text;
                      FileNum19 := FileFlag26;
                      while (FileNum19>1) and (not ((FileFlag26Buffer[FileNum19 - 1]) in [58, 92])) do begin
                        dec(FileNum19);
                      end;
                      InfoArea191 := copy(FileFlag26View, FileNum19, 255);
                      delete(FileFlag26View, FileNum19, 255);
                      FileFlag26View := AddBackslash(FileFlag26View);
                      FileFlag11Index := 1;
                      FilePosn2 := 1;
                      SetFileMgr(1);
                      for FileNum19 := 1 to Num8 do begin
                        if InfoArea191=PField11(Total10)^.v[FileNum19] then begin
                          if Arg<>0 then begin
                            PField(Total10)^[FileNum19].v := 1;
                          end else begin
                            if (Arg=0) and (Slot25[ExtPFlag].v<>0) then begin
                              PField(Total10)^[FileNum19].v := 1;
                            end;
                          end;
                          FilePosn2 := FileNum19;
                          if Val8>=Num8 then begin
                            FileFlag11Index := FilePosn2;
                          end else begin
                            if Val8<=(Num8 - FilePosn2) then begin
                              FileFlag11Index := 1;
                            end else begin
                              FileFlag11Index := Val8 - (Num8 - FilePosn2);
                            end;
                          end;
                          DrawFileMgr3;
                          FileNum19 := Num8;
                          FileFlag9 := 0;
                        end;
                      end;
                    end;
                  end;
                  LastKey := 0;
                end;
                73, 105: begin
                  FileMgrGetDirectoryDrive;
                end;
                292, 74, 106: begin
                  ShellInDirectory(FileFlag26View);
                  SetFileMgr2;
                end;
                78, 110: begin
                  if StarFlag23=0 then begin
                    ShowTermUtil('Sending '+PField11(Total10)^.v[FilePosn2]+'+Space');
                    UpperTermEngDial(PField11(Total10)^.v[FilePosn2]+' ', 0);
                    WaitTicks(15);
                    CloseWindow;
                  end;
                end;
                79, 111, 303: begin
                  ImpoFlag7Text := PField11(Total10)^.v[FilePosn2];
                  UserFlag := 0;
                  if ShowTermUtil2(ImpoFlag7Text, ' DOS command, !M=Swap,!F,!F2=File,!D,!D2=Dir ', 73, AllCharsView)=13
  then begin
                    FileFlag36View := PField11(Total11)^.v[FileNum3];
                    FidoArea5 := PField11(Total10)^.v[FilePosn2];
                    NodeFlag11View := StripBackslash(InfoFlag88View);
                    NodeArea2 := StripBackslash(FileFlag26View);
                    KeysFlag30View := FileFlag26View+PField11(Total10)^.v[FilePosn2];
                    if RunExternalProgram('', ImpoFlag7Text, 0, 1, 0)<>0 then begin
                      getdir(0, FileFlag26View);
                      FileFlag26View := AddBackslash(FileFlag26View);
                      SetFileMgr2;
                    end;
                  end;
                  UserFlag := 1;
                end;
                315..324, 350..359, 389..390, 393..394: begin
                  if LastKey<=324 then begin
                    inc(LastKey, 35);
                  end else begin
                    if LastKey>=393 then begin
                      dec(LastKey, 33);
                    end else begin
                      if LastKey>=389 then begin
                        dec(LastKey, 29);
                      end;
                    end;
                  end;
                  if (Slot104[LastKey - 349].v)<>0 then begin
                    if UpperString(SetuBuf6Buffer[LastKey - 349])='@HELP' then begin
                      ShowContextHelp;
                    end else begin
                      FileFlag36View := PField11(Total11)^.v[FileNum3];
                      FidoArea5 := PField11(Total10)^.v[FilePosn2];
                      NodeFlag11View := StripBackslash(InfoFlag88View);
                      NodeArea2 := StripBackslash(FileFlag26View);
                      KeysFlag30View := FileFlag26View+PField11(Total10)^.v[FilePosn2];
                      if ChangeDirectory(FileFlag26View)=0 then begin
                        ShowErrorMessage('Could not change to directory', 1);
                      end;
                      if RunExternalProgram('', SetuBuf6Buffer[LastKey - 349], 0, 0, 0)<>0 then begin
                      end;
                      getdir(0, FileFlag26View);
                      FileFlag26View := AddBackslash(FileFlag26View);
                      SetFileMgr2;
                    end;
                  end;
                end;
                46: begin
                  for FileNum19 := 3 to 26 do begin
                    if DriveCapacity(FileNum19Value)<>(-1) then begin
                      Buf214[FileNum19] := 1;
                    end else begin
                      Buf214[FileNum19] := 0;
                    end;
                  end;
                  DrawFileMgr4;
                  SetFileMgr2;
                end;
                85, 117: begin
                  EmsiFlag5Word := ShowDialogs('How to compary the windows', 'Tag files in other window',
'Tag files not in other window', 3, 1);
                  if EmsiFlag5Word<>3 then begin
                    for FileNum19 := 1 to Num8 do begin
                      PField(Total10)^[FileNum19].v := 0;
                    end;
                    for FileNum19 := 1 to Num9 do begin
                      PField(Total11)^[FileNum19].v := 0;
                    end;
                    if EmsiFlag5Word=2 then begin
                      for FileNum19 := 1 to Num8 do begin
                        if ((PField5(Total10)^.v[FileNum19].v) and 16)<>16 then begin
                          PField(Total10)^[FileNum19].v := 1;
                        end;
                      end;
                      for FileNum19 := 1 to Num9 do begin
                        if ((PField5(Total11)^.v[FileNum19].v) and 16)<>16 then begin
                          PField(Total11)^[FileNum19].v := 1;
                        end;
                      end;
                      for FileNum19 := 1 to Num8 do begin
                        if (PField(Total10)^[FileNum19].v)<>0 then begin
                          for SetuNum5 := 1 to Num9 do begin
                            if PField11(Total10)^.v[FileNum19]=PField11(Total11)^.v[SetuNum5] then begin
                              PField(Total10)^[FileNum19].v := 0;
                            end;
                          end;
                        end;
                      end;
                      for FileNum19 := 1 to Num9 do begin
                        if (PField(Total11)^[FileNum19].v)<>0 then begin
                          for SetuNum5 := 1 to Num8 do begin
                            if PField11(Total11)^.v[FileNum19]=PField11(Total10)^.v[SetuNum5] then begin
                              PField(Total11)^[FileNum19].v := 0;
                            end;
                          end;
                        end;
                      end;
                    end else begin
                      for FileNum19 := 1 to Num8 do begin
                        if ((PField5(Total10)^.v[FileNum19].v) and 16)<>16 then begin
                          for SetuNum5 := 1 to Num9 do begin
                            if PField11(Total10)^.v[FileNum19]=PField11(Total11)^.v[SetuNum5] then begin
                              PField(Total10)^[FileNum19].v := 1;
                            end;
                          end;
                        end;
                      end;
                      for FileNum19 := 1 to Num9 do begin
                        if ((PField5(Total11)^.v[FileNum19].v) and 16)<>16 then begin
                          for SetuNum5 := 1 to Num8 do begin
                            if PField11(Total11)^.v[FileNum19]=PField11(Total10)^.v[SetuNum5] then begin
                              PField(Total11)^[FileNum19].v := 1;
                            end;
                          end;
                        end;
                      end;
                    end;
                    DrawFileMgr3;
                  end;
                end;
                66, 98: begin
                  FileFlag26View := InfoFlag88View;
                  SetFileMgr2;
                end;
                90, 122: begin
                  RunFileMgr5;
                end;
              end;
              if (LastKey<>301) and (LastKey<>272) and (LastKey<>32) then begin
                ScanWinPick2;
              end;
            end;
          end;
        end;
      end;
    end;
  until ((LastKey=13) and (Arg in [0, 2])) or (LastKey=27) or (LastKey=301) or (LastKey=272);
  CloseWindow;
  CloseWindow;
  if (LastKey<>27) and (LastKey<>301) and (LastKey<>272) and (Arg=0) then begin
    RunFileMgr;
  end;
  if LastKey=13 then begin
    ImpoFlag7Text := FileFlag26View+PField11(Total10)^.v[FilePosn2];
  end else begin
    ImpoFlag7 := 0;
  end;
  if FileFlag<>0 then begin
    freemem(Addr3, 6500);                                               { Return the work area to the heap. }
  end;
  freemem(Addr, 23552);
  freemem(Addr2, 23552);
  UserFlag := 0;
end;
{ Initialise the work area. }
procedure FileMgrClearBuffer(Arg: byte);
begin
  if ReportTermUtilPassword(4)=0 then begin
    exit;
  end;
  KeysFlag5 := 0;
  RunFileMgr7(Arg);
  if StarFlag23=0 then begin
    chdir(copy(UtilArea11, 1, UtilArea11Value - 10));
    FidoNum3 := ioresult;
  end else begin
    if ChangeDirectory(FileFlag26View)=0 then begin
      ChangeDirectory(InfoFlag88View);
    end;
  end;
  KeysFlag5 := 1;
end;
begin
  FileFlag11Count := 65537;
  FilePosn2Count := 65537;
  FileArea := '*.*';
  FileArea2 := '*.*';
  fillchar(FileFlag7, 112, 0);
  fillchar(FileFlag8, 112, 0);
  FileFlag9 := 0;
  FileFlag10 := 0;
end.
