{ File manager, external tools. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FileMgr;
interface
uses TTypes;
procedure FileMgrClearBuffer(Arg: byte);
procedure FileMgrUpdate(Arg: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, TermHelp, Dialogs, TermUI, TermUtil, TermEng, FileMana, FileView,
  FileAttr, NumFmt, FileUtil, ApAbsPcl, WinPick, KeyInput, TaskEnv, Windows, MenuFmt, StrUtil, HexTools, StrCase, OpCrt;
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
  TFields=record case byte of 0: (Buf194: array[0..1] of byte; Buf195: array[1..2] of record v: longint;
  f: array[1..19] of byte end) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf196: array[0..5] of byte; Buf197: array[1..2] of record v: longint;
  f: array[1..19] of byte end) end; PFields2=^TFields2;
  TDataFields4=record case byte of 0: (z: array[1..2] of byte); 1: (v: longint) end;
var
  ConfFlagPtr: pointer absolute ConfFlag;
  ProtBuf3View: ZSet absolute ProtBuf3;
  ConfBuf2View: ZSet absolute ConfBuf2;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  WeekdayNamesBuffer: array[0..1] of TStr9 absolute WeekdayNames;
  HostFlag8Buffer: array[0..1] of byte absolute HostFlag8;
  Slot144: array[0..1] of record v: byte; f: array[1..13] of byte end absolute FileFlag4;
  FileFlag4Buffer: array[0..1] of TByteArray14 absolute FileFlag4;
  Slot145: array[0..1] of record v: byte; f: array[1..13] of byte end absolute FileBuf2;
  Slot146: array[0..1] of record v: TStr12; f: array[1..1] of byte end absolute FileBuf2;
  FileBuf2Buffer: array[0..1] of TStr13 absolute FileBuf2;
  FileBuf3Buffer: array[0..1] of TByteArray14 absolute FileBuf3;
  FileFlag7View: shortint absolute FileFlag7;
  FileFlag8View: shortint absolute FileFlag8;
  FilePosn2Count: longint absolute FilePosn2;
  FileFlag9Index: integer absolute FileFlag9;
  FileFlag9Count: longint absolute FileFlag9;
  Slot114: array[0..1] of record v: byte; f: array[1..65] of byte end absolute SetuBuf2;
  SetuBuf2Buffer: array[0..1] of TStr65 absolute SetuBuf2;
  Slot26: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag9;
  FileFlag17View: TStr46 absolute FileFlag17;
  UtilFlag13View: TStr46 absolute UtilFlag13;
  FileFlag24Buffer: array[0..1] of byte absolute FileFlag24;
  FileFlag24View: TStr60 absolute FileFlag24;
  InfoFlag79View: TStr60 absolute InfoFlag79;
  ImpoArea5Value: byte absolute ImpoArea5;
  CallNumValue: byte absolute CallNum;
  PhonNum3Value: byte absolute PhonNum3;
  UtilArea11Value: byte absolute UtilArea11;
  EmsiFlag6Word: word absolute EmsiFlag6;
  CallTotal3Value: byte absolute CallTotal3;
  CallTotal3Word: word absolute CallTotal3;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
  FileFlag34View: TStr79 absolute FileFlag34;
  NodeFlag10View: TStr79 absolute NodeFlag10;
  FileNum19Value: byte absolute FileNum19;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag28Text: string absolute FidoFlag28;
  ProgFlagView: TStr80 absolute ProgFlag;
  FidoFlag29View: TStr80 absolute FidoFlag29;
  DosStatus: word absolute DosError;                              { DOS result code }
{ File mgr update. }
procedure FileMgrUpdate(Arg: byte);
var
  Buf198: array[1..14] of byte;
  Temp: TByteArray14 absolute Buf198;
  Buf199: array[1..2] of byte;
  Num6: word absolute Buf199;
  Buf200: array[1..2] of byte;
  Num7: word absolute Buf200;
  Buf201: array[1..4] of byte;
  Total8: longint absolute Buf201;
  Buf202: array[1..4] of byte;
  Total9: longint absolute Buf202;
  Buf203: array[1..14] of byte;
  Val: byte absolute Buf203;
  Temp2: TStr12 absolute Buf203;
  Buf204: array[1..14] of byte;
  Temp3: TStr12 absolute Buf204;
  Buf205: array[1..4] of byte;
  Total10: longint absolute Buf205;
  Addr: pointer absolute Buf205;
  Buf206: array[1..4] of byte;
  Total11: longint absolute Buf206;
  Addr2: pointer absolute Buf206;
  Buf207: array[1..24] of byte;
  Temp4: TByteArray23 absolute Buf207;
  Buf208: array[1..4] of byte;
  Total12: longint absolute Buf208;
  Buf209: array[1..4] of byte;
  Total13: longint absolute Buf209;
  Buf210: array[1..4] of byte;
  Total14: longint absolute Buf210;
  Buf211: array[1..4] of byte;
  Total15: longint absolute Buf211;
  Buf212: array[1..2] of byte;
  Num8: word absolute Buf212;
  Buf213: array[1..2] of byte;
  Num9: word absolute Buf213;
  Val2: byte;
  Val3: byte absolute Val2;
  Buf214: array[1..5] of byte;
  Total16: longint absolute Buf214;
  Addr3: pointer absolute Buf214;
  Val4: byte;
  Val5: byte absolute Val4;
  Buf215: array[1..3] of byte;
  Val6: byte absolute Buf215;
  Buf216: array[1..2] of byte;
  Num10: word absolute Buf216;
  Buf217: array[1..2] of byte;
  Num11: word absolute Buf217;
  Buf218: array[1..2] of byte;
  Val7: byte;
  Temp5: TCharArray3 absolute Val7;
  Buf219: array[1..3] of byte;
  Val8: byte absolute Buf219;
  Temp6: TCharArray3 absolute Buf219;
  Buf220: array[1..2] of byte;
  Num12: word absolute Buf220;
  Val9: byte;
  Val10: byte absolute Val9;
  Val11: byte;
  Buf221: array[1..24] of byte;
  Val12: byte;
  Val13: byte absolute Val12;
  Val14: byte;
  Buf222: array[1..2] of byte absolute Val14;
  Val15: byte absolute Val14;
  Temp7: TByteArray26 absolute Val14;
  Val16: byte;
  Val17: byte absolute Val16;
  { Process the file selection. }
  procedure ProcessFileMgr;
  begin
    FileFlag32 := FileFlag20;
    FileFlag20 := FileFlag21;
    FileFlag21 := FileFlag32;
    ImpoFlag8Text := FileFlag24View;
    FileFlag24View := InfoFlag79View;
    InfoFlag79View := ImpoFlag8Text;
    ImpoFlag8Text := FileArea;
    FileArea := FileArea2;
    FileArea2 := ImpoFlag8Text;
    ImpoFlag8Text := Temp2;
    Temp2 := Temp3;
    Temp3 := ImpoFlag8Text;
    TranPosn := FilePosn2;
    FilePosn2 := FileNum3;
    FileNum3 := TranPosn;
    TranPosn := FileFlag9Index;
    FileFlag9Index := FileNum4;
    FileNum4 := TranPosn;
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
    CallNum := Num8;
    Num8 := Num9;
    Num9 := CallNum;
    if Num9>=Num8 then begin
      CallNum := Num9;
    end else begin
      CallNum := Num8;
    end;
    for SetuNum4 := 1 to CallNum do begin
      Temp4 := PField2(Total11)^[SetuNum4];
      PField2(Total11)^[SetuNum4] := PField2(Total10)^[SetuNum4];
      PField2(Total10)^[SetuNum4] := Temp4;
    end;
    CallNum := FileFlag8View;
    FileFlag8 := FileFlag7;
    FileFlag7 := CallNumValue;
    for CallNum := 1 to 8 do begin
      Temp := FileBuf3Buffer[CallNum];
      FileBuf3Buffer[CallNum] := FileFlag4Buffer[CallNum];
      FileFlag4Buffer[CallNum] := Temp;
    end;
  end;
  { Call the file selection. }
  procedure RunFileMgr;
    { Allow for the width of the current screen. }
    procedure FileMgrAssignFileFiles(TCharArray1: TStr79);
    var
      Buf223: array[1..80] of byte;
      Temp8: TStr79 absolute Buf223;
    begin
      ApAbsPclSetStatus3(XferAddr, ConfFlagPtr, TCharArray1);
      if (FileNum=0) and (FidoFlag11<>0) and ((Num6 + Num7)<=16) then begin
        assign(PhonStream, AddBackslash(StrCaseCopyText5(TCharArray1))+'FILES.BBS');
        reset(PhonStream);
        FileNum := ioresult;
        if FileNum<>0 then begin
          assign(PhonStream, AddBackslash(StrCaseCopyText5(TCharArray1))+'DESCRIPT.ION');
          reset(PhonStream);
          FileNum := ioresult;
        end;
        if FileNum=0 then begin
          {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
          Temp8 := StrCaseCopyText3(TCharArray1);
          FidoFlag25 := 0;
          repeat
            {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
            if (pos(Temp8, UpperString(ImpoFlag8Text)))=1 then begin
              FidoFlag25 := 1;
              WinPickCopyText(copy(ImpoFlag8Text, 1, ScreenCols));
            end;
          {$I+}until (FidoFlag25<>0) or ((byte(eof(PhonStream)))<>0); {$I-}
          close(PhonStream);
          FileNum := ioresult;
        end;
      end;
    end;
  begin
    FileNum2 := (Num6 + Num7) * 60;
    if (memavail - FileNum2)<40000 then begin
      ShowErrorMessage('Not enough memory', 1);
    end else begin
      if FileNum2=0 then begin
        FileNum2 := 79;
      end;
      ApAbsPclSetStatus2(XferAddr, ConfFlag, FileNum2);
      if ((Num6 + Num7)=0) or (GetDialogs2(ExtPFlag2)=0) then begin
        FileMgrAssignFileFiles(FileFlag24View+PField11(Total10)^.v[FilePosn2]);
      end else begin
        for CallNum := 1 to Num8 do begin
          if (PField(Total10)^[CallNum].v)<>0 then begin
            FileMgrAssignFileFiles(FileFlag24View+PField11(Total10)^.v[CallNum]);
          end;
        end;
        for CallNum := 1 to Num9 do begin
          if (PField(Total11)^[CallNum].v)<>0 then begin
            FileMgrAssignFileFiles(InfoFlag79View+PField11(Total11)^.v[CallNum]);
          end;
        end;
      end;
    end;
  end;
  { Read the next block. }
  function FileMgrReadBlock(Temp9: string): byte;
  begin
    FileMgrReadBlock := 0;
    assign(ImpoArea5, Temp9);
    reset(ImpoArea5, 1);
    if ioresult=0 then begin
      blockread(ImpoArea5, Val8, 13);
      if ioresult=0 then begin
        close(ImpoArea5);
        FidoNum3 := ioresult;
        Num12 := 1 shl ((Val6 and 7) + 1);
        if (Num10<10000) and (Num11<10000) then begin
          FileMgrReadBlock := 1;
        end;
      end;
    end;
  end;
  { Call the file selection. }
  procedure RunFileMgr2(Temp9: integer; Num13: integer; Num14: word);
  var
    Val18: byte;
    Val19: byte absolute Val18;
    Val20: byte;
    Val21: byte absolute Val20;
    Val22: array[1..4] of byte;
    Temp10: TStr3 absolute Val22;
    Buf224: array[1..4] of byte;
    Temp11: TStr3 absolute Buf224;
    Buf225: array[1..2] of byte;
    Idx: integer absolute Buf225;
    Buf226: array[1..2] of byte;
    Idx2: integer absolute Buf226;
    Buf227: array[1..2] of byte;
    Idx3: integer absolute Buf227;
    Buf228: array[1..2] of byte;
    Num15: word absolute Buf228;
    { Locate the text in the string. }
    procedure PadFileMgr(TCharArray1: word; Num16: word);
    begin
      Temp4 := PField2(Total10)^[TCharArray1];
      PField2(Total10)^[TCharArray1] := PField2(Total10)^[Num16];
      PField2(Total10)^[Num16] := Temp4;
    end;
  begin
    if (Temp9=1) and (Num13=2) then begin
      Idx := 1;
    end else begin
      Idx := (Num13 - Temp9) div 2;
    end;
    Num13 := (Num13 - Temp9) + 1;
    while Idx>0 do begin
      for Idx2 := Idx + 1 to Num13 do begin
        Idx3 := Idx2 - Idx;
        while Idx3>0 do begin
          Num15 := Idx3 + Idx;
          case Num14 of
            1: begin
              if PField11(Total10)^.v[(Idx3 + Temp9) - 1]<=PField11(Total10)^.v[(Num15 + word(Temp9)) - 1] then begin
                Idx3 := 0;
              end else begin
                PadFileMgr((Idx3 + Temp9) - 1, (Num15 + word(Temp9)) - 1);
                Idx3 := Idx3 - Idx;
              end;
            end;
            2: begin
              Temp10 := '   ';
              Temp11 := '   ';
              Val19 := pos('.', PField11(Total10)^.v[(Idx3 + Temp9) - 1]);
              Val21 := pos('.', PField11(Total10)^.v[(Num15 + word(Temp9)) - 1]);
              if Val19<>0 then begin
                Temp10 := PadRight(copy(PField11(Total10)^.v[(Idx3 + Temp9) - 1], Val19 + 1, 3), 3);
              end;
              if Val21<>0 then begin
                Temp11 := PadRight(copy(PField11(Total10)^.v[(Num15 + word(Temp9)) - 1], Val21 + 1, 3), 3);
              end;
              if Temp10+copy(PField11(Total10)^.v[(Idx3 + Temp9) - 1], 1, Val19 - 1)<Temp11+copy(PField11(
Total10)^.v[(Num15 + word(Temp9)) - 1], 1, Val21 - 1) then begin
                Idx3 := 0;
              end else begin
                PadFileMgr((Idx3 + Temp9) - 1, (Num15 + word(Temp9)) - 1);
                Idx3 := Idx3 - Idx;
              end;
            end;
            3: begin
              if (PField6(Total10)^.v[(Idx3 + Temp9) - 1].v)>=(PField6(Total10)^.v[(Num15 + word(Temp9)) - 1].v) then
begin
                Idx3 := 0;
              end else begin
                PadFileMgr((Idx3 + Temp9) - 1, (Num15 + word(Temp9)) - 1);
                Idx3 := Idx3 - Idx;
              end;
            end;
            4: begin
              if (PField9(Total10)^.v[(Idx3 + Temp9) - 1].v)>=(PField9(Total10)^.v[(Num15 + word(Temp9)) - 1].v) then
begin
                Idx3 := 0;
              end else begin
                PadFileMgr((Idx3 + Temp9) - 1, (Num15 + word(Temp9)) - 1);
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
    if FileFlag20=3 then begin
      RunFileMgr2(1, PhonNum3, 3);
    end else begin
      RunFileMgr2(1, PhonNum3, 1);
    end;
    if FileFlag20<>5 then begin
      RunFileMgr2(integer(PhonNum3) + 1, Num8, FileFlag20);
    end;
  end;
  { Write the text in the active window. }
  procedure FileMgrUnpackDate(Temp9: word; Num13: word);
  var
    Val23: array[1..4] of byte;
    Num17: word absolute Val23;
    Val22: array[1..2] of byte;
    Num18: word absolute Val22;
    Buf229: array[1..2] of byte;
    Num19: word absolute Buf229;
    Buf224: array[1..2] of byte;
    Num20: word absolute Buf224;
    Buf225: array[1..2] of byte;
    Num21: word absolute Buf225;
    Temp12: TByteArray12 absolute Buf225;
    Buf226: array[1..2] of byte;
    Num22: word absolute Buf226;
    Buf227: array[1..2] of byte;
    Num23: word absolute Buf227;
  begin
    if ((PField5(Total10)^.v[Num13].v) and 16)=16 then begin
      UserFlag50 := SetuFlag10;
    end else begin
      UserFlag50 := UserFlag9;
    end;
    if FileFlag22<>0 then begin
      SetuNum4 := 26;
    end else begin
      SetuNum4 := 0;
    end;
    if Num8>0 then begin
      Num23 := pos('.', PField11(Total10)^.v[Num13]);
      if Num23<>0 then begin
        Num23 := 0;
        ImpoFlag8Text := copy(PField11(Total10)^.v[Num13], (pos('.', PField11(Total10)^.v[Num13])) + 1, 12);
        for Num22 := 1 to Val5 do begin
          if ImpoFlag8Text=PField4(Total16)^[Num22] then begin
            Num23 := Num22;
            Num22 := Val5;
          end;
        end;
      end;
      if Num23<>0 then begin
        UIFlag41Text := 'ú';
      end else begin
        UIFlag41Text := ' ';
      end;
      unpacktime(PField6(Total10)^.v[Num13].v, DateTime(Temp12));
      if (PField(Total10)^[Num13].v)<>0 then begin
        ImpoFlag8Text := chr(FileFlag15);
      end else begin
        ImpoFlag8Text := ' ';
      end;
      ImpoFlag8Text := ImpoFlag8Text+PadRight(PField11(Total10)^.v[Num13], 13);
      if FileFlag23<>0 then begin
        if ((PField5(Total10)^.v[Num13].v) and 16)=16 then begin
          ImpoFlag8Text := ImpoFlag8Text+'   <DIR>  ';
        end else begin
          ImpoFlag8Text := ImpoFlag8Text+NumberField(PField9(Total10)^.v[Num13].v, 9)+UIFlag41Text;
        end;
        WriteAt(SetuNum4 + 29, Temp9 + 5, ImpoFlag8Text);
        if (PField(Total10)^[Num13].v)<>0 then begin
          PutCellAttr(SetuNum4 + 29, Temp9 + 5, FileFlag14);
        end;
      end else begin
        ImpoFlag8Text := ImpoFlag8Text+' ';
        if (Num20>=1) and (Num20<=12) then begin
          ImpoFlag8Text := ImpoFlag8Text+NumberField(Num19, 2)+'-'+MonthAbbrevBuffer[Num20]+'-'+copy(LongStr(Num21), 3,
  2)+' '+
NumberField(Num18, 2)+':'+ZeroPad(Num17, 2);
        end else begin
          ImpoFlag8Text := ImpoFlag8Text+'               ';
        end;
        if ((PField5(Total10)^.v[Num13].v) and 16)=16 then begin
          ImpoFlag8Text := ImpoFlag8Text+'  <DIR>  ';
        end else begin
          ImpoFlag8Text := ImpoFlag8Text+NumberField(PField9(Total10)^.v[Num13].v, 8)+' ';
        end;
        if ((PField5(Total10)^.v[Num13].v) and 1)=1 then begin
          ImpoFlag8Text := ImpoFlag8Text+'R';
        end else begin
          ImpoFlag8Text := ImpoFlag8Text+'-';
        end;
        if ((PField5(Total10)^.v[Num13].v) and 2)=2 then begin
          ImpoFlag8Text := ImpoFlag8Text+'H';
        end else begin
          ImpoFlag8Text := ImpoFlag8Text+'-';
        end;
        if ((PField5(Total10)^.v[Num13].v) and 4)=4 then begin
          ImpoFlag8Text := ImpoFlag8Text+'S';
        end else begin
          ImpoFlag8Text := ImpoFlag8Text+'-';
        end;
        if ((PField5(Total10)^.v[Num13].v) and 32)=32 then begin
          ImpoFlag8Text := ImpoFlag8Text+'A ';
        end else begin
          ImpoFlag8Text := ImpoFlag8Text+'- ';
        end;
        if (((PField5(Total10)^.v[Num13].v) and 16)<>16) and (FileNum19=0) then begin
          FileNum19 := 1;
        end;
        ImpoFlag8Text := ImpoFlag8Text+NumberField(((PField9(Total10)^.v[Num13].v) div FileNum19) div 60, 2)+':'+ZeroPad((
  (
PField9(Total10)^.v[Num13].v) div FileNum19) mod 60, 2)+UIFlag41Text;
        WriteAt(29, Temp9 + 5, PadRight(ImpoFlag8Text, 50));
        if (PField(Total10)^[Num13].v)<>0 then begin
          PutCellAttr(29, Temp9 + 5, FileFlag14);
        end;
      end;
    end else begin
      if FileFlag23<>0 then begin
        WriteAt(SetuNum4 + 29, Temp9 + 5, RepeatChar(32, 24));
      end else begin
        WriteAt(29, Temp9 + 5, RepeatChar(32, 50));
      end;
    end;
  end;
  { Position the cursor in the window. }
  procedure PositionFileMgr(Temp9: byte);
  var
    Val18: byte;
    Val19: byte absolute Val18;
  begin
    if Temp9=0 then begin
      FileMgrUnpackDate(FileFlag9Index, FilePosn2);
    end else begin
      if Num8=0 then begin
        Val19 := 1;
      end else begin
        Val19 := FileFlag9;
      end;
      if FileFlag23<>0 then begin
        if FileFlag22=0 then begin
          ColourRect(29, Val19 + 5, 52, Val19 + 5, ConfFlag31);
          MoveCursor(30, Val19 + 5);
        end else begin
          ColourRect(55, Val19 + 5, 78, Val19 + 5, ConfFlag31);
          MoveCursor(56, Val19 + 5);
        end;
      end else begin
        ColourRect(29, Val19 + 5, 78, Val19 + 5, ConfFlag31);
        MoveCursor(30, Val19 + 5);
      end;
    end;
  end;
  { Write the text in the active window. }
  procedure DrawFileMgr;
  begin
    Num6 := 0;
    Total8 := 0;
    for CallNum := 1 to Num8 do begin
      if (PField(Total10)^[CallNum].v)<>0 then begin
        inc(Num6);
        inc(Total8, PField9(Total10)^.v[CallNum].v);
      end;
    end;
    if Arg=0 then begin
      for CallNum := 1 to Num9 do begin
        if (PField(Total11)^[CallNum].v)<>0 then begin
          inc(Num6);
          inc(Total8, PField9(Total11)^.v[CallNum].v);
        end;
      end;
    end;
    UserFlag50 := SetuFlag10;
    if FileFlag28<>0 then begin
      WriteAt(13, 6, StrUtilCopyText3(Num6, 14));
      WriteAt(13, 7, StrUtilCopyText3(Total8, 14));
      if FileNum19=0 then begin
        FileNum19 := 1;
      end;
      CallTotal3 := Total8 div FileNum19;
      WriteAt(18, 8, PadTermEng(CallTotal3));
      WriteAt(22, 14, NumberField(FileNum19, 5));
    end;
    WriteAt(8, 2, PadRight(FileArea, 12));
    WriteAt(27, 2, PadRight(copy(FileFlag24View, 1, 51), 51));
  end;
  { Allow for the current screen height. }
  procedure DrawFileMgr3;
  var
    Val18: byte;
    Val19: byte absolute Val18;
    Val23: array[1..3] of byte;
    Num17: word absolute Val23;
  begin
    FileManaUpdate2;
    if FilePosn2>Num8 then begin
      FilePosn2 := Num8;
    end;
    if FilePosn2<1 then begin
      FilePosn2 := 1;
    end;
    if FileFlag9Index>FilePosn2 then begin
      FileFlag9Index := FilePosn2;
    end else begin
      if Val10<FileFlag9Index then begin
        FileFlag9Index := Val10;
      end;
    end;
    if FileFlag9Index<1 then begin
      FileFlag9Index := 1;
    end;
    DrawFileMgr;
    if FileFlag22<>0 then begin
      Val19 := 26;
    end else begin
      Val19 := 0;
    end;
    for Num17 := 1 to Val10 do begin
      if Num8>=((FilePosn2 - FileFlag9Index) + Num17) then begin
        FileMgrUnpackDate(Num17, word((FilePosn2 - FileFlag9Index) + Num17));
      end else begin
        if FileFlag23=0 then begin
          ProcessWindows2(29, Num17 + 5, 78, Num17 + 5, SetuFlag10, 32);
        end else begin
          ProcessWindows2(Val19 + 29, Num17 + 5, Val19 + 52, Num17 + 5, SetuFlag10, 32);
        end;
      end;
    end;
    if FileFlag23=0 then begin
      WriteColourAt(30, ScreenRows - 2, ConfFlag30, RepeatChar(196, 48));
      if Val<>0 then begin
        WriteColourAt(76 - Val, ScreenRows - 2, FileFlag14, ' '+Temp2+' ');
      end;
    end;
    PositionFileMgr(1);
  end;
  { Write the text in the active window. }
  procedure DrawFileMgr4;
  begin
    UserFlag50 := UserFlag9;
    for CallNum := 1 to 26 do begin
      if NumFmtCallDos2(CallNumValue)=0 then begin
        if (SetuFlag56=0) or ((SetuFlag56<>0) and (Buf222[CallNum]<>0)) then begin
          WriteAt((CallNum shl 1) + 22, 1, ' '+chr(CallNum + 64)+' ');
        end;
      end else begin
        WriteAt((CallNum shl 1) + 22, 1, ' '+chr(CallNum + 96)+' ');
      end;
    end;
    for CallNum := 1 to 26 do begin
      if Buf222[CallNum]<>0 then begin
        PutCellAttr((CallNum shl 1) + 23, 1, SetuFlag10);
      end;
    end;
    Val17 := 0;
    if (pos(':', FileFlag24View)=2) and (FileFlag25 in [65..90]) then begin
      PutCellAttr(((FileFlag25 - 65) shl 1) + 25, 1, FileFlag14);
      Val17 := FileFlag25;
    end;
    if (pos(':', InfoFlag79View)=2) and (FileFlag27 in [65..90]) then begin
      UserFlag50 := FileFlag14;
      WriteAt(((FileFlag27 - 65) shl 1) + 24, 1, 'ú');
      WriteAt(((FileFlag27 - 65) shl 1) + 26, 1, 'ú');
    end;
  end;
  { Write the text in the active window. }
  procedure DrawFileMgr5;
  var
    Buf218: array[1..2] of byte;
    Val24: byte;
    Val25: byte absolute Val24;
    Val23: byte;
    Val26: byte absolute Val23;
  begin
    if NumFmtCallDos2(Val17 - 64)=0 then begin
      Total12 := DriveCapacity(Val17 - 64);
      Total14 := DriveFree(Val17 - 64);
      if Total12<>(-1) then begin
        UserFlag50 := SetuFlag10;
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
    end else begin
      UserFlag50 := SetuFlag10;
      NumFFlag := Val17 - 65;
      SetNumFmt(NumFmtCallDos6, Val26);
      CallTotal3 := ((Val25 + (longint(Val26) * 60)) * 75) * NumFmtCallDos5(0);
      WriteAt(13, 4, ' App.  '+NumberField(CallTotal3 div 1000000, 4)+' MB');
      WriteAt(13, 5, '        CD-ROM');
    end;
  end;
  { Start the directory search. }
  function FileMgrFindFileFiles(Temp9: byte): byte;
  begin
    FileMgrFindFileFiles := 0;
    if ((FileFlag24>1) and (not (FileFlag26 in [58, 92]))) or (FileFlag24=0) then begin
      if FileFlag25=92 then begin
        delete(FileFlag24View, 1, 1);
      end;
      if Val17<>0 then begin
        FileFlag24View := chr(Val17)+':\'+FileFlag24View;
      end else begin
        FileFlag24View := copy(UtilArea11, 1, 3)+FileFlag24View;
      end;
    end else begin
      if (FileFlag24=2) and (FileFlag26=58) then begin
        FileFlag24View := FileFlag24View+'\';
      end;
    end;
    FileFlag24View := fexpand(FileFlag24View);
    if ChangeDirectory(FileFlag24View)<>0 then begin
    end;
    UserFlag50 := UserFlag9;
    WriteAt(45, 3, ' Reading/Sorting ');
    for CallNum := 1 to 1024 do begin
      fillchar(PField2(Total10)^[CallNum], 23, 0);
    end;
    Num8 := 0;
    findfirst(FileFlag24View+'*.*', 8, SearchRec(ConfBuf9View));        { Start the directory search. }
    if DosStatus=0 then begin
      Temp2 := TrimChars(FidoFlag28Text, [46]);
    end else begin
      Val := 0;
    end;
    findfirst(FileFlag24View+'*.*', 55, SearchRec(ConfBuf9View));
    if (DosStatus=0) or (DosStatus=18) then begin
      while (DosStatus=0) and (Num8<1024) do begin
        if (FileFlag37<>46) and ((FileFlag36 and 16)=16) then begin
          inc(Num8);
          PField5(Total10)^.v[Num8].v := FileFlag36;
          PField6(Total10)^.v[Num8].v := DialTotal5;
          PField9(Total10)^.v[Num8].v := NodeTotal2;
          PField10(Total10)^.v[Num8].v := FidoFlag28Text;
        end;
        findnext(SearchRec(ConfBuf9View));
      end;
      findfirst(FileFlag24View+FileArea, 39, SearchRec(ConfBuf9View));
      while (DosStatus=0) and (Num8<1024) do begin
        inc(Num8);
        PField5(Total10)^.v[Num8].v := FileFlag36;
        PField6(Total10)^.v[Num8].v := DialTotal5;
        PField9(Total10)^.v[Num8].v := NodeTotal2;
        PField10(Total10)^.v[Num8].v := FidoFlag28Text;
        findnext(SearchRec(ConfBuf9View));
      end;
      if Num8=1024 then begin
        ShowErrorMessage('Maximum '+LongStr(1024)+' files was reached', 1);
      end;
      ScanFileMgr;
      WriteColourAt(45, 3, ConfFlag30, RepeatChar(196, 17));
      if Temp9<>0 then begin
        DrawFileMgr4;
        DrawFileMgr5;
        DrawFileMgr3;
      end;
      FileMgrFindFileFiles := 1;
    end else begin
      if DosStatus<>18 then begin
        ShowErrorMessage(FormatDialogsError(DosStatus), 1);
      end;
    end;
  end;
  { Set the file selection. }
  procedure SetFileMgr(Temp9: byte);
  begin
    if FileMgrFindFileFiles(Temp9)=0 then begin
      FileFlag24View := AddBackslash(ShellDirectory);
      if FileMgrFindFileFiles(Temp9)=0 then begin
      end;
    end;
    DrawFileMgr4;
  end;
  { Call the file selection. }
  procedure RunFileMgr8;
  var
    Val18: byte;
    Val19: byte absolute Val18;
    Val20: byte;
    Val21: byte absolute Val20;
    Val24: byte;
    Val25: byte absolute Val24;
    Val23: byte;
    Val26: byte absolute Val23;
    Val27: byte;
    Val28: byte absolute Val27;
    Val22: byte;
    Val29: byte absolute Val22;
    Buf229: array[1..2] of byte;
    Num19: word absolute Buf229;
    Buf224: array[1..2] of byte;
    Num20: word absolute Buf224;
    Buf225: array[1..2] of byte;
    Num21: word absolute Buf225;
    Buf226: array[1..2] of byte;
    Val30: byte absolute Buf226;
    Num22: word absolute Buf226;
    Temp13: TByteArray8 absolute Buf226;
    Buf230: array[1..14] of byte;
    Buf231: array[0..1] of byte absolute Buf230;
    Val31: byte absolute Buf230;
    Temp14: TStr12 absolute Buf230;
    Buf232: array[1..80] of byte;
    Temp15: TStr79 absolute Buf232;
    { Allow for the current screen height. }
    procedure DrawFileMgr6;
    begin
      WriteColourAt(Val19, ScreenRows - 2, ConfFlag30, RepeatChar(196, 23));
    end;
  begin
    if (FileFlag23<>0) and (FileFlag22<>0) then begin
      Val19 := 56;
    end else begin
      Val19 := 30;
    end;
    Val26 := 0;
    Temp14 := PField11(Total10)^.v[FilePosn2];
    if Val31<>12 then begin
      DrawFileMgr6;
    end else begin
      if (RunStrUtil2(Temp14, '*.?LO')<>0) or (RunStrUtil2(Temp14, '*.?UT')<>0) or (RunStrUtil2(Temp14, '*.PNT')<>0)
or (RunStrUtil2(Temp14, '*.REQ')<>0) or (RunStrUtil2(Temp14, '*.RSP')<>0) then begin
        Val26 := 1;
      end;
      Val25 := 0;
      if Val26=0 then begin
        if not (Buf231[Val31] in ProtBuf3View) then begin
          DrawFileMgr6;
          exit;
        end;
        Temp15 := copy(Temp14, Val31 - 2, 2);
        for Val21 := 0 to 6 do begin
          if Temp15=UpperString(copy(WeekdayNamesBuffer[Val21], 1, 2)) then begin
            Val26 := 1;
            Val25 := 1;
            Val21 := 6;
          end;
        end;
      end;
      if Val26=0 then begin
        DrawFileMgr6;
      end else begin
        for Val21 := 1 to 8 do begin
          if not (Buf231[Val21] in ProtBuf3View) then begin
            DrawFileMgr6;
            exit;
          end;
        end;
        fillchar(Val30, 8, 0);
        Val29 := byte(pos('.PNT', FileFlag24View)<>0);
        Val21 := pos('.', FileFlag24View);
        if (Val21<>0) and ((FileFlag24Buffer[Val21 + 1]) in ProtBuf3View) and ((FileFlag24Buffer[Val21 + 2]) in
  ProtBuf3View) and ((
FileFlag24Buffer[Val21 + 3]) in ProtBuf3View) then begin
          Val28 := 0;
          Num22 := HexToLong(copy(FileFlag24View, Val21 + 1, 3));
        end else begin
          Val28 := 1;
          Num22 := FidoNum2;
        end;
        if Val29<>0 then begin
          Temp15 := StripBackslash(FileFlag24View);
          Num21 := HexToLong(copy(Temp15, GetStrUtil12('\', Temp15) + 1, 4));
          Num20 := HexToLong(copy(Temp15, GetStrUtil12('\', Temp15) + 5, 4));
          Num19 := HexToLong(copy(Temp14, 1, 8));
        end else begin
          if Val25<>0 then begin
            Temp15 := Temp14;
            Temp14 := HexWord(word(InfoNum8 + (65536 - (HexToLong(copy(Temp15, 1, 4))))))+HexWord(word(FileNum17 +
 (65536 - (HexToLong(copy(Temp15, 5, 4))))));
          end;
          Num21 := HexToLong(copy(Temp14, 1, 4));
          Num20 := HexToLong(copy(Temp14, 5, 4));
        end;
        WriteColourAt(Val19, ScreenRows - 2, SetuFlag10, ' '+PadRight(copy(FormatTermUtil3(Temp13), 1, 22), 22));
      end;
    end;
  end;
  { Call the file selection. }
  procedure RunFileMgr3;
  begin
    if FileFlag9Index>1 then begin
      FileMgrUnpackDate(FileFlag9Index, FilePosn2);
      dec(FileFlag9Index);
      dec(FilePosn2);
      PositionFileMgr(1);
    end else begin
      if FilePosn2>1 then begin
        FileMgrUnpackDate(FileFlag9Index, FilePosn2);
        if FileFlag23<>0 then begin
          if FileFlag22=0 then begin
            DispatchWindows(2, 29, 6, 52, Val10 + 5, 1, UserFlag9);
          end else begin
            DispatchWindows(2, 55, 6, 78, Val10 + 5, 1, UserFlag9);
          end;
        end else begin
          DispatchWindows(2, 29, 6, 78, Val10 + 5, 1, UserFlag9);
        end;
        dec(FilePosn2);
        FileMgrUnpackDate(FileFlag9Index, FilePosn2);
        PositionFileMgr(1);
      end;
    end;
  end;
  { Call the file selection. }
  procedure RunFileMgr4;
  begin
    if FilePosn2<Num8 then begin
      if Val10>FileFlag9Index then begin
        FileMgrUnpackDate(FileFlag9Index, FilePosn2);
        inc(FileFlag9Index);
        inc(FilePosn2);
        PositionFileMgr(1);
      end else begin
        FileMgrUnpackDate(FileFlag9Index, FilePosn2);
        if FileFlag23<>0 then begin
          if FileFlag22=0 then begin
            DispatchWindows(1, 29, 6, 52, Val10 + 5, 1, UserFlag9);
          end else begin
            DispatchWindows(1, 55, 6, 78, Val10 + 5, 1, UserFlag9);
          end;
        end else begin
          DispatchWindows(1, 29, 6, 78, Val10 + 5, 1, UserFlag9);
        end;
        inc(FilePosn2);
        FileMgrUnpackDate(FileFlag9Index, FilePosn2);
        PositionFileMgr(1);
      end;
    end;
  end;
  { Check the file operation. }
  procedure FileMgrAssignFile(Temp9: word);
  var
    Arg2: word;
  begin
    assign(ImpoArea5, FileFlag24View+PField11(Total10)^.v[Temp9]);
    erase(ImpoArea5);
    if ioresult<>0 then begin
      ShowErrorMessage('Could not delete: '+PField11(Total10)^.v[Temp9], 1);
    end;
    if FilePosn2>Num8 then begin
      FilePosn2 := Num8;
    end;
    if FileFlag9Index>Num8 then begin
      FileFlag9Index := Num8;
    end;
    if FileFlag9Index=0 then begin
      FileFlag9Index := 1;
    end;
    if FilePosn2=0 then begin
      FilePosn2 := 1;
    end;
  end;
  { Allocate the work area. }
  procedure FileMgrAllocBuffer;
  begin
    Val3 := 0;
    if maxavail>8548 then begin
      getmem(Addr3, 6500);
      Val5 := 0;
      if TermUtilAssignFile('TERMINAT.EXT')<>0 then begin
        {$I+}while ((byte(eof(PhonStream)))=0) and (Val5<100) do begin{$I-}
          {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
          if (ImpoFlag8<>0) and (ImpoFlag9<>37) and (NodeFlag9=58) then begin
            inc(Val5);
            PField3(Total16)^[Val5].v := UpperString(TrimRight(copy(ImpoFlag8Text, 1, 3)));
            PField7(Total16)^.v[Val5].v := StrUtilCopyText6(ImpoFlag8Text, 5);
            ImpoFlag8Text := WordAt(PField8(Total16)^.v[Val5], 1);
            if (ImpoFlag8<>0) and (ImpoFlag9<>92) and (ImpoFlag10<>58) and (pos('\', ImpoFlag8Text)<>0) then begin
              PField7(Total16)^.v[Val5].v := ProgFlagView+PField8(Total16)^.v[Val5];
            end;
          end;
        end;
        close(PhonStream);
        FidoNum3 := ioresult;
        Val3 := 1;
      end;
    end;
  end;
  { Allow for the current screen height. }
  procedure DrawFileMgrName;
  begin
    UserFlag50 := ConfFlag30;
    if FileFlag23<>0 then begin
      WriteAt(28, 5, 'Ã´ Ã'+RepeatChar(196, 21)+'ÂÂ'+RepeatChar(196, 21)+'´ Ã´');
      for CallNum := 6 to word(ScreenRows) - 3 do begin
        WriteAt(53, CallNumValue, '³³');
      end;
      WriteAt(30, ScreenRows - 2, RepeatChar(196, 48));
      WriteAt(53, ScreenRows - 2, 'ÁÁ');
      PutCellAttr(30, 5, SetuFlag10);
      PutCellAttr(77, 5, SetuFlag10);
      WriteColourAt(30, 4, UserFlag9, 'Name              Size    Name              Size');
    end else begin
      WriteAt(28, 5, 'Ã'+RepeatChar(196, 50)+'´');
      WriteAt(76, 5, '´ Ã');
      WriteAt(53, ScreenRows - 2, 'ÄÄ');
      WriteColourAt(30, 4, UserFlag9, 'Name          Date      Time     Size Attr  -=> ');
    end;
    FileManaUpdate2;
  end;
  { Set the file selection. }
  procedure SetFileMgr2;
  begin
    if FileFlag23<>0 then begin
      FileFlag22 := byte(FileFlag22=0);
      ProcessFileMgr;
      SetFileMgr(1);
      PositionFileMgr(0);
      FileFlag22 := byte(FileFlag22=0);
      ProcessFileMgr;
      SetFileMgr(1);
    end else begin
      ProcessFileMgr;
      SetFileMgr(0);
      ProcessFileMgr;
      SetFileMgr(1);
    end;
  end;
  { Extract the required part of the string. }
  function PadFileMgr2(Temp9: string): byte;
  var
    Val32: byte;
    Val33: byte absolute Val32;
    Val34: byte;
    Val35: byte absolute Val34;
    Buf233: array[1..4] of byte;
    Buf234: array[0..1] of byte absolute Buf233;
    Temp16: TStr3 absolute Buf233;
    Buf235: array[1..4] of byte;
    Buf236: array[0..1] of byte absolute Buf235;
    Temp17: TStr3 absolute Buf235;
  begin
    PadFileMgr2 := 0;
    Temp9 := Temp9+'  ';
    Temp9 := copy(Temp9, 1, 3);
    for Val33 := 1 to Val5 do begin
      Temp16 := PadRight(PField4(Total16)^[Val33], 3);
      Temp17 := Temp9;
      for Val35 := 1 to 3 do begin
        if Buf234[Val35]=63 then begin
          Buf236[Val35] := 63;
        end;
      end;
      if Temp17=Temp16 then begin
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
      SetuNum4 := FilePosn2 + 1;
      while ((PField12(Total10)^.v[SetuNum4].v)<>ImpoFlag6) and (SetuNum4<=Num8) do begin
        inc(SetuNum4);
      end;
      if SetuNum4>Num8 then begin
        SetuNum4 := 1;
        while ((PField12(Total10)^.v[SetuNum4].v)<>ImpoFlag6) and (SetuNum4<=Num8) do begin
          inc(SetuNum4);
        end;
      end;
      if (Num8 + 1)<>SetuNum4 then begin
        FilePosn2 := SetuNum4;
        DrawFileMgr3;
      end;
    end;
  begin
    for CallNum := 1 to 26 do begin
      if HostFlag8Buffer[CallNum]=(LastKey - 256) then begin
        ImpoFlag6 := CallNum + 64;
        ScanFileMgr2;
        CallNum := 27;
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
    end else begin
    end;
  end;
  { Confirm Delete. }
  procedure FileMgrAllocBufferFiles2;
  begin
    if FileFlag23<>0 then begin
      ProcessFileMgr;
      FileFlag22 := byte(FileFlag22=0);
      DrawFileMgr3;
      PositionFileMgr(0);
      ProcessFileMgr;
      FileFlag22 := byte(FileFlag22=0);
    end;
    DrawFileMgr3;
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
  FileManaUpdateFile(Arg);
  DrawFileMgrName;
  Val10 := ScreenRows - 8;
  FileNum19 := FileNum18;
  FileMgrAllocBuffer;
  if StarFlag27<>0 then begin
    FileFlag24View := AddBackslash(ShellDirectory);
  end;
  if Arg=0 then begin
    if FileFlag22<>0 then begin
      ProcessFileMgr;
    end;
    FileFlag22 := 0;
    if FileFlag17=0 then begin
      FileFlag24View := AddBackslash(ShellDirectory);
    end else begin
      if (FileFlag18<>92) and (FileFlag19<>58) then begin
        FileFlag24View := ProgFlagView+FileFlag17View;
      end else begin
        FileFlag24View := FileFlag17View;
      end;
    end;
  end;
  fillchar(Val15, 26, 0);
  Val15 := 1;
  Val13 := 1;
  SetFileMgr2;
  for CallTotal3 := 3 to 26 do begin
    CallTotal4 := longint(1) shl CallTotal3;
    if (InfoTotal9 and CallTotal4)<>0 then begin
      if DriveCapacity(CallTotal3Value)<>(-1) then begin
        Buf222[CallTotal3Word] := 1;
      end else begin
        Buf222[CallTotal3Word] := 0;
      end;
    end;
  end;
  DrawFileMgr4;
  repeat
    SetHelpTopic('FILEMANA.HLP', '');                                   { Select help for this screen. }
    if SetuFlag56<>0 then begin
      WriteColourAt(30, ScreenRows - 2, FileFlag14, 'Q = Quiet');
    end else begin
      RunFileMgr8;
    end;
    StartClock(6);
    UserFlag := 1;
    LastKey := ReadKeyCode;
    if (LastKey>=1) and (LastKey<=26) and (GetWinPick3<>0) then begin
      getdir(WinPFlag9, FileFlag24View);
      FileFlag24View := AddBackslash(FileFlag24View);
      FileFlag7 := 0;
      FilePosn2 := 1;
      FileFlag9Index := 1;
      SetFileMgr(1);
      LastKey := 0;
    end else begin
      if (Arg=0) and (LastKey=13) and (((PField5(Total10)^.v[FilePosn2].v) and 16)=16) then begin
        CallNum := 0;
        for SetuNum4 := 1 to Num8 do begin
          if (PField(Total10)^[SetuNum4].v)<>0 then begin
            inc(CallNum);
          end;
        end;
        if CallNum=0 then begin
          LastKey := 0;
        end;
      end else begin
        if (Arg=2) and (LastKey=13) then begin
          if ((PField5(Total10)^.v[FilePosn2].v) and 16)=16 then begin
            LastKey := 0;
          end;
        end else begin
          if (Val5>0) and (not (Arg in [0, 2])) and (LastKey=13) and (((PField5(Total10)^.v[FilePosn2].v) and 16)<>16)
then begin
            CallNum := pos('.', PField11(Total10)^.v[FilePosn2]);
            if CallNum<>0 then begin
              ImpoFlag8Text := copy(PField11(Total10)^.v[FilePosn2], CallNum + 1, 3);
              SetuNum4 := PadFileMgr2(ImpoFlag8Text);
              if SetuNum4<>0 then begin
                ImpoFlag8Text := PField8(Total16)^.v[SetuNum4];
                if (pos('@LIST', UpperString(ImpoFlag8Text)))<>0 then begin
                  RunFileView(FileFlag24View+PField11(Total10)^.v[FilePosn2], 0, 0, 0);
                end else begin
                  FileFlag34View := PField11(Total11)^.v[FileNum3];
                  FidoArea5 := PField11(Total10)^.v[FilePosn2];
                  NodeFlag10View := StripBackslash(InfoFlag79View);
                  NodeArea3 := StripBackslash(FileFlag24View);
                  FidoFlag29View := FileFlag24View+PField11(Total10)^.v[FilePosn2];
                  ChangeDirectory(FileFlag24View);
                  if (RunExternalProgram('', PField8(Total16)^.v[SetuNum4], 0, 0, 0))<>0 then begin
                  end;
                  getdir(0, FileFlag24View);
                  FileFlag24View := AddBackslash(FileFlag24View);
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
                  if SetuFlag56<>0 then begin
                    FileFlag28 := byte(FileFlag28=0);
                    if FileFlag28<>0 then begin
                      FileManaUpdateFile2(Arg);
                    end else begin
                      ProcessWindows(1, 6, 27, 8, 32);
                      ProcessWindows(1, 10, 27, 23, 32);
                    end;
                    DrawFileMgr;
                  end;
                end;
                328: begin
                  RunFileMgr3;
                end;
                336: begin
                  RunFileMgr4;
                end;
                329: begin
                  if FilePosn2>1 then begin
                    dec(FilePosn2, Val10);
                    if FilePosn2<1 then begin
                      FilePosn2 := 1;
                    end;
                    FileFlag9Index := 1;
                    DrawFileMgr3;
                  end;
                end;
                337: begin
                  if FilePosn2<Num8 then begin
                    inc(FilePosn2, Val10);
                    if FilePosn2>Num8 then begin
                      FilePosn2 := Num8;
                    end;
                    if Val10<Num8 then begin
                      FileFlag9Index := Val10;
                    end else begin
                      FileFlag9Index := Num8;
                    end;
                    DrawFileMgr3;
                  end;
                end;
                327: begin
                  if FilePosn2>1 then begin
                    FilePosn2 := 1;
                    FileFlag9Index := 1;
                    DrawFileMgr3;
                  end;
                end;
                335: begin
                  if FilePosn2<Num8 then begin
                    if Val10<Num8 then begin
                      FileFlag9Index := Val10;
                    end else begin
                      FileFlag9Index := Num8;
                    end;
                    FilePosn2 := Num8;
                    DrawFileMgr3;
                  end;
                end;
                331: begin
                  if (FileFlag24>3) or ((FileFlag24<>0) and (FileFlag26<>58)) then begin
                    CallNum := FileFlag24 - 1;
                    while (CallNum>1) and (not ((FileFlag24Buffer[CallNum - 1]) in [58, 92])) do begin
                      dec(CallNum);
                    end;
                    ImpoFlag8Text := StripBackslash(copy(FileFlag24View, CallNum, 255));
                    delete(FileFlag24View, CallNum, 255);
                    FileFlag24View := AddBackslash(FileFlag24View);
                    FilePosn2 := 1;
                    FileFlag9Index := 1;
                    SetFileMgr(0);
                    for CallNum := 1 to Num8 do begin
                      if PField11(Total10)^.v[CallNum]=ImpoFlag8Text then begin
                        FilePosn2 := CallNum;
                        for CallNum := 1 to 8 do begin
                          if FileBuf2Buffer[CallNum]=ImpoFlag8Text then begin
                            FileFlag9Index := Slot144[CallNum].v;
                            Slot145[CallNum].v := 0;
                          end;
                        end;
                        CallNum := Num8;
                      end;
                    end;
                    DrawFileMgr3;
                  end;
                end;
                333: begin
                  if ((PField5(Total10)^.v[FilePosn2].v) and 16)=16 then begin
                    FileFlag24View := FileFlag24View+PField11(Total10)^.v[FilePosn2]+'\';
                    inc(FileFlag7);
                    if FileFlag7View>8 then begin
                      FileFlag7 := 1;
                    end;
                    Slot146[FileFlag7View].v := PField11(Total10)^.v[FilePosn2];
                    Slot144[FileFlag7View].v := FileFlag9;
                    FilePosn2 := 1;
                    FileFlag9Index := 1;
                    SetFileMgr(1);
                  end;
                end;
                92: begin
                  FileFlag7 := 0;
                  FileFlag24View := copy(FileFlag24View, 1, 2)+'\';
                  SetFileMgr(1);
                end;
                42: begin
                  if Num8>0 then begin
                    for CallNum := 1 to Num8 do begin
                      if ((PField5(Total10)^.v[CallNum].v) and 16)<>16 then begin
                        PField(Total10)^[CallNum].v := byte((PField(Total10)^[CallNum].v)=0);
                      end;
                    end;
                    DrawFileMgr3;
                  end;
                end;
                43: begin
                  if Num8>0 then begin
                    for CallNum := 1 to Num8 do begin
                      if ((PField5(Total10)^.v[CallNum].v) and 16)<>16 then begin
                        PField(Total10)^[CallNum].v := 1;
                      end;
                    end;
                    DrawFileMgr3;
                  end;
                end;
                45: begin
                  if Num8>0 then begin
                    for CallNum := 1 to Num8 do begin
                      if ((PField5(Total10)^.v[CallNum].v) and 16)<>16 then begin
                        PField(Total10)^[CallNum].v := 0;
                      end;
                    end;
                    DrawFileMgr3;
                  end;
                end;
                271, 9: begin
                  PositionFileMgr(0);
                  FileFlag22 := byte(FileFlag22=0);
                  ProcessFileMgr;
                  DrawFileMgrName;
                  FileManaUpdate;
                  DrawFileMgr4;
                  DrawFileMgr5;
                  if FileFlag23<>0 then begin
                    DrawFileMgr;
                    if FileFlag25 in [65..66] then begin
                      SetFileMgr(1);
                    end else begin
                      PositionFileMgr(1);
                    end;
                  end else begin
                    if FileFlag25 in [65..66] then begin
                      SetFileMgr(1);
                    end else begin
                      DrawFileMgr3;
                    end;
                  end;
                  ChangeDirectory(FileFlag24View);
                end;
                338, 32: begin
                  if StarFlag5=1 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    if (Num8>0) and (((GetDialogs2(ExtPFlag2)<>0) and (Arg=0)) or (Arg=1)) then begin
                      if ((PField5(Total10)^.v[FilePosn2].v) and 16)<>16 then begin
                        PField(Total10)^[FilePosn2].v := byte((PField(Total10)^[FilePosn2].v)=0);
                        DrawFileMgr;
                        FileMgrUnpackDate(FileFlag9Index, FilePosn2);
                        PositionFileMgr(1);
                      end;
                      if ((PField(Total10)^[FilePosn2].v)<>0) and ((pos('.GIF', PField11(Total10)^.v[FilePosn2]))<>0)
then begin
                        FileFlag34View := PField11(Total10)^.v[FilePosn2];
                      end else begin
                        FileFlag34 := 0;
                      end;
                      if FileFlag16<>0 then begin
                        RunFileMgr4;
                      end;
                      if (KeyReady=0) and (FileFlag34<>0) and (FileMgrReadBlock(FileFlag34View)<>0) then begin
                        if (FileFlag23<>0) and (FileFlag22<>0) then begin
                          CallNum := 56;
                        end else begin
                          CallNum := 30;
                        end;
                        WriteColourAt(CallNumValue, ScreenRows - 2, SetuFlag10, ' '+Temp6+Temp5+' '+LongStr(Num11)+'x'+
LongStr(Num10)+'x'+LongStr(Num12)+' ');
                        while KeyReady=0 do begin
                          RunTaskEnv2;
                        end;
                        WriteColourAt(CallNumValue, ScreenRows - 2, ConfFlag30, RepeatChar(196, 23));
                      end;
                    end;
                  end;
                end;
                83, 115: begin
                  inc(FileFlag20);
                  if FileFlag20>5 then begin
                    FileFlag20 := 1;
                  end;
                  FileManaUpdate;
                  if FileFlag20=5 then begin
                    SetFileMgr(1);
                  end else begin
                    ScanFileMgr;
                    DrawFileMgr3;
                  end;
                end;
                84, 116: begin
                  SetuNum4 := DrawWinPick4(22, 14, SetuFlag10, SetuFlag11, 5, 65535, FileNum19Value);
                  if FileNum19<1 then begin
                    FileNum19 := 1;
                  end;
                  FileNum18 := FileNum19;
                  WriteAt(22, 14, NumberField(FileNum19, 5));
                  DrawFileMgr3;
                end;
                75, 107: begin
                  ImpoFlag8Text := FileArea;
                  SetuNum4 := GetTermEng3(8, 2, 12, ImpoFlag8Text);
                  if FileArea<>ImpoFlag8Text then begin
                    FileArea := ImpoFlag8Text;
                    FileFlag9Index := 1;
                    FilePosn2 := 1;
                    SetFileMgr(1);
                  end;
                  PositionFileMgr(1);
                end;
                80, 112: begin
                  repeat
                    ImpoFlag8Text := FileFlag24View;
                    SetuNum4 := GetTermEng3(27, 2, 51, ImpoFlag8Text);
                  until (TermUIFindFileDirectory(AddBackslash(fexpand(ImpoFlag8Text))))<>0;
                  if FileFlag24View<>ImpoFlag8Text then begin
                    FileFlag7 := 0;
                    FileFlag24View := AddBackslash(fexpand(ImpoFlag8Text));
                    FileFlag9Index := 1;
                    FilePosn2 := 1;
                    SetFileMgr2;
                  end;
                  PositionFileMgr(1);
                end;
                65, 97: begin
                  if Num8>0 then begin
                    ShowTermUtil4;
                    OpenWindow(CentreCol - 10, 6, CentreCol + 10, 11, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' '+
  PField11(
Total10)^.v[FilePosn2]+' ');
                    UserFlag50 := UserFlag9;
                    WriteAt(2, 1, 'Read only :');
                    WriteAt(2, 2, 'Hidden    :');
                    WriteAt(2, 3, 'System    :');
                    WriteAt(2, 4, 'Archive   :');
                    UserFlag50 := SetuFlag10;
                    FileFlag32 := PField5(Total10)^.v[FilePosn2].v;
                    ProtFlag40 := 1;
                    repeat
                      WriteAt(14, 1, OnOff(byte((FileFlag32 and 1)=1)));
                      WriteAt(14, 2, OnOff(byte((FileFlag32 and 2)=2)));
                      WriteAt(14, 3, OnOff(byte((FileFlag32 and 4)=4)));
                      WriteAt(14, 4, OnOff(byte((FileFlag32 and 32)=32)));
                      LastKey := PickItem(1, 4, ProtFlag40, ConfFlag31, 1, 11, 0);
                      if LastKey<>27 then begin
                        case ProtFlag40 of
                          1: begin
                            if (FileFlag32 and 1)=1 then begin
                              FileFlag32 := FileFlag32 and 254;
                            end else begin
                              FileFlag32 := FileFlag32 or 1;
                            end;
                          end;
                          2: begin
                            if (FileFlag32 and 2)=2 then begin
                              FileFlag32 := FileFlag32 and 253;
                            end else begin
                              FileFlag32 := FileFlag32 or 2;
                            end;
                          end;
                          3: begin
                            if (FileFlag32 and 4)=4 then begin
                              FileFlag32 := FileFlag32 and 251;
                            end else begin
                              FileFlag32 := FileFlag32 or 4;
                            end;
                          end;
                          4: begin
                            if (FileFlag32 and 32)=32 then begin
                              FileFlag32 := FileFlag32 and 223;
                            end else begin
                              FileFlag32 := FileFlag32 or 32;
                            end;
                          end;
                        end;
                      end;
                    until LastKey=27;
                    CloseWindow;
                    CloseTermUtil;
                    if (PField5(Total10)^.v[FilePosn2].v)<>FileFlag32 then begin
                      assign(ImpoArea5, FileFlag24View+PField11(Total10)^.v[FilePosn2]);
                      setfattr(ImpoArea5Value, FileFlag32 and 239);
                      SetFileMgr(1);
                    end;
                  end;
                end;
                67, 99, 77, 109: begin
                  if ((Num8>0) and (((PField5(Total10)^.v[FilePosn2].v) and 16)<>16)) or (Num6>0) then begin
                    PhonNum3 := LastKey;
                    if (PhonNum3=77) or (PhonNum3=109) then begin
                      ImpoFlag7 := 1;
                    end else begin
                      ImpoFlag7 := 0;
                    end;
                    if Num6=0 then begin
                      ImpoFlag8Text := InfoFlag79View+PField11(Total10)^.v[FilePosn2];
                      if (ShowTermUtil3(ImpoFlag8Text, ' Enter filename or path to copy file to (PRN) ', 0))<>0 then begin
                        FileFlag35 := 0;
                        DialFlag20 := 0;
                        findfirst(AddBackslash(ImpoFlag8Text)+'*.*', 32, SearchRec(ConfBuf9View));
                        if (DosStatus=0) or (DosStatus=18) then begin
                          ImpoFlag8Text := AddBackslash(ImpoFlag8Text)+PField11(Total10)^.v[FilePosn2];
                        end;
                        if (ImpoFlag7<>0) and ((DosStatus=0) or (DosStatus=18) or (DosStatus=3)) and ((FileAttrAssignFile(
  FileFlag24View+
PField11(Total10)^.v[FilePosn2], ImpoFlag8Text, PhonNum3Value))=0) and (chr(FileFlag25)=copy(fexpand(ImpoFlag8Text), 1,
  1)) then begin
                          assign(ImpoArea5, FileFlag24View+PField11(Total10)^.v[FilePosn2]);
                          findfirst(ImpoFlag8Text, 32, SearchRec(ConfBuf9View));
                          if DosStatus=0 then begin
                            if ConfirmChoice('Overwrite: '+ImpoFlag8Text, 0, 1)<>0 then begin
                              assign(FileArea7, ImpoFlag8Text);
                              erase(FileArea7);
                              rename(ImpoArea5, ImpoFlag8Text);
                            end;
                          end else begin
                            rename(ImpoArea5, ImpoFlag8Text);
                          end;
                          FidoNum3 := ioresult;
                          if FidoNum3<>0 then begin
                            ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
                          end;
                        end else begin
                          if ((RunDialogs(FileFlag24View+PField11(Total10)^.v[FilePosn2], ImpoFlag8Text, PField9(
Total10)^.v[FilePosn2].v, 1))<>0) and (ImpoFlag7<>0) then begin
                            FileMgrAssignFile(FilePosn2);
                          end;
                          CloseWindow;
                        end;
                        SetFileMgr2;
                      end;
                    end else begin
                      ImpoFlag8Text := InfoFlag79View;
                      PhonNum3 := LastKey;
                      if ShowTermUtil3(ImpoFlag8Text, ' Enter path to copy/move tagged files to ', 0)<>0 then begin
                        ImpoFlag8Text := AddBackslash(fexpand(ImpoFlag8Text));
                        CallNum := Num8;
                        LastKey := 0;
                        FileFlag35 := 0;
                        DialFlag20 := 0;
                        HostFlag40 := 1;
                        while (LastKey<>27) and (CallNum>=1) do begin
                          if (PField(Total10)^[CallNum].v)<>0 then begin
                            if (ImpoFlag7<>0) and (FileFlag24View<>ImpoFlag8Text) and ((FileAttrAssignFile(FileFlag24View+
  PField11(
Total10)^.v[CallNum], ImpoFlag8Text+PField11(Total10)^.v[CallNum], EmsiFlag6))=0) and (chr(FileFlag25)=copy(fexpand(
ImpoFlag8Text), 1, 1)) then begin
                              assign(ImpoArea5, FileFlag24View+PField11(Total10)^.v[CallNum]);
                              rename(ImpoArea5, ImpoFlag8Text+PField11(Total10)^.v[CallNum]);
                              FidoNum3 := ioresult;
                              if FidoNum3<>0 then begin
                                assign(FileArea7, ImpoFlag8Text+PField11(Total10)^.v[CallNum]);
                                if FileFlag35<>0 then begin
                                  erase(FileArea7);
                                  rename(ImpoArea5, ImpoFlag8Text+PField11(Total10)^.v[CallNum]);
                                  FidoNum3 := ioresult;
                                end else begin
                                  FidoNum3 := 0;
                                  FileFlag32 := ShowDialogs2(ImpoFlag8Text+PField11(Total10)^.v[CallNum]+' exists',
'Overwrite', 'Overwrite all', 'Skip', 0, 1);
                                  case FileFlag32 of
                                    0: begin
                                      LastKey := 27;
                                    end;
                                    1: begin
                                      erase(FileArea7);
                                      rename(ImpoArea5, ImpoFlag8Text+PField11(Total10)^.v[CallNum]);
                                      FidoNum3 := ioresult;
                                    end;
                                    2: begin
                                      FileFlag35 := 1;
                                      erase(FileArea7);
                                      rename(ImpoArea5, ImpoFlag8Text+PField11(Total10)^.v[CallNum]);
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
                              FidoFlag25 := RunDialogs(FileFlag24View+PField11(Total10)^.v[CallNum], ImpoFlag8Text+
  PField11(
Total10)^.v[CallNum], PField9(Total10)^.v[CallNum].v, HostFlag40);
                              HostFlag40 := 0;
                              if (FidoFlag25<>0) and (LastKey<>27) and (ImpoFlag7<>0) and ((PhonNum3=77) or (PhonNum3=
  109))
then begin
                                FileMgrAssignFile(CallNum);
                              end;
                            end;
                          end;
                          dec(CallNum);
                        end;
                        if HostFlag40=0 then begin
                          CloseWindow;
                        end;
                        SetFileMgr2;
                      end;
                    end;
                  end;
                end;
                82, 114: begin
                  if Num8>0 then begin
                    ImpoFlag8Text := PField11(Total10)^.v[FilePosn2];
                    if (ShowTermUtil3(ImpoFlag8Text, 'Rename', 1)<>0) and (ImpoFlag8Text<>PField11(
  Total10)^.v[FilePosn2]) then
begin
                      assign(ImpoArea5, FileFlag24View+PField11(Total10)^.v[FilePosn2]);
                      rename(ImpoArea5, FileFlag24View+ImpoFlag8Text);
                      if ioresult<>0 then begin
                        ShowErrorMessage('Could not rename', 1);
                      end;
                      SetFileMgr(1);
                    end;
                  end;
                end;
                87, 119: begin
                  PositionFileMgr(0);
                  FileFlag23 := byte(FileFlag23=0);
                  DrawFileMgrName;
                  FileMgrAllocBufferFiles2;
                end;
                339, 68, 100: begin
                  if Num8>0 then begin
                    if Num6=0 then begin
                      if ((PField5(Total10)^.v[FilePosn2].v) and 16)<>16 then begin
                        if (ConfirmChoice('Delete '+PField11(Total10)^.v[FilePosn2], 0, 1))<>0 then begin
                          FileMgrAssignFile(FilePosn2);
                          if FileFlag24View=InfoFlag79View then begin
                            SetFileMgr2;
                          end else begin
                            SetFileMgr(1);
                          end;
                        end;
                      end else begin
                        FileManaUpdate4(FileFlag24View+PField11(Total10)^.v[FilePosn2]);
                        SetFileMgr2;
                      end;
                    end else begin
                      if ((ConfirmChoice('Do you want to delete all '+LongStr(Num6)+' files', 0, 0))<>0) and (
ConfirmChoice('Are you sure', 0, 1)<>0) then begin
                        CallNum := Num8;
                        LastKey := 0;
                        while (LastKey<>27) and (CallNum>=1) do begin
                          if (PField(Total10)^[CallNum].v)<>0 then begin
                            FileMgrAssignFile(CallNum);
                          end;
                          dec(CallNum);
                        end;
                        if FileFlag24View=InfoFlag79View then begin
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
FileFlag24View+PField11(Total10)^.v[FilePosn2], [33], 1), 0))<>0) then begin
                    SetFileMgr(1);
                  end;
                end;
                69, 101: begin
                  if (Num8>0) and (((PField5(Total10)^.v[FilePosn2].v) and 16)<>16) and ((ReportDialogsEditor(
  ReplaceChars(
FileFlag24View+PField11(Total10)^.v[FilePosn2], [33], 1)))<>0) then begin
                    SetFileMgr2;
                  end;
                end;
                88, 120: begin
                  if TermUtilFindFile('TERMINAT.EXT')<>0 then begin
                    ImpoFlag8 := 0;
                    if UtilFlag15<>58 then begin
                      ImpoFlag8Text := ProgFlagView;
                    end;
                    if ReportDialogsEditor(ImpoFlag8Text+UtilFlag13View+'TERMINAT.EXT')<>0 then begin
                    end;
                  end else begin
                    if ReportDialogsEditor(UtilArea11+'EXT')<>0 then begin
                    end;
                  end;
                  FileMgrAllocBuffer;
                  SetFileMgr2;
                end;
                70, 102: begin
                  ImpoFlag8 := 0;
                  if (ShowTermUtil3(ImpoFlag8Text, ' Enter filename or wildcard (Q.*, D:*.GIF, C:\AUTOEXEC.*) ', 0))<>0
  then
begin
                    if (ImpoFlag8>1) and (ImpoFlag10<>58) then begin
                      ImpoFlag8Text := FileFlag24View+ImpoFlag8Text;
                    end;
                    if RunTermUI5(ImpoFlag8Text, 61, 0, 1)<>0 then begin
                      FileFlag24View := ImpoFlag8Text;
                      CallNum := FileFlag24;
                      while (CallNum>1) and (not ((FileFlag24Buffer[CallNum - 1]) in [58, 92])) do begin
                        dec(CallNum);
                      end;
                      InfoArea198 := copy(FileFlag24View, CallNum, 255);
                      delete(FileFlag24View, CallNum, 255);
                      FileFlag24View := AddBackslash(FileFlag24View);
                      FileFlag9Index := 1;
                      FilePosn2 := 1;
                      SetFileMgr(1);
                      for CallNum := 1 to Num8 do begin
                        if InfoArea198=PField11(Total10)^.v[CallNum] then begin
                          if Arg<>0 then begin
                            PField(Total10)^[CallNum].v := 1;
                          end else begin
                            if (Arg=0) and (Slot26[ExtPFlag2].v<>0) then begin
                              PField(Total10)^[CallNum].v := 1;
                            end;
                          end;
                          FilePosn2 := CallNum;
                          if Val10>=Num8 then begin
                            FileFlag9Index := FilePosn2;
                          end else begin
                            if Val10<=(Num8 - FilePosn2) then begin
                              FileFlag9Index := 1;
                            end else begin
                              FileFlag9Index := Val10 - (Num8 - FilePosn2);
                            end;
                          end;
                          DrawFileMgr3;
                          CallNum := Num8;
                          FileFlag7 := 0;
                        end;
                      end;
                    end;
                  end;
                  LastKey := 0;
                end;
                73, 105: begin
                  UpdateDelay(Temp7);
                end;
                292, 74, 106: begin
                  ShellInDirectory(FileFlag24View);
                  SetFileMgr2;
                end;
                78, 110: begin
                  if StarFlag27=0 then begin
                    ShowTermUtil('Sending '+PField11(Total10)^.v[FilePosn2]+'+Space');
                    UpperTermEngDial(PField11(Total10)^.v[FilePosn2]+' ', 0);
                    WaitTicks(15);
                    CloseWindow;
                  end;
                end;
                79, 111, 303: begin
                  ImpoFlag8Text := PField11(Total10)^.v[FilePosn2];
                  UserFlag := 0;
                  if ShowTermUtil2(ImpoFlag8Text, ' DOS command, !M=Swap,!F,!F2=File,!D,!D2=Dir ', 73, ConfBuf2View)=13
  then begin
                    FileFlag34View := PField11(Total11)^.v[FileNum3];
                    FidoArea5 := PField11(Total10)^.v[FilePosn2];
                    NodeFlag10View := StripBackslash(InfoFlag79View);
                    NodeArea3 := StripBackslash(FileFlag24View);
                    FidoFlag29View := FileFlag24View+PField11(Total10)^.v[FilePosn2];
                    if RunExternalProgram('', ImpoFlag8Text, 0, 1, 0)<>0 then begin
                      getdir(0, FileFlag24View);
                      FileFlag24View := AddBackslash(FileFlag24View);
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
                  if (Slot114[LastKey - 349].v)<>0 then begin
                    if UpperString(SetuBuf2Buffer[LastKey - 349])='@HELP' then begin
                      ShowContextHelp;
                    end else begin
                      FileFlag34View := PField11(Total11)^.v[FileNum3];
                      FidoArea5 := PField11(Total10)^.v[FilePosn2];
                      NodeFlag10View := StripBackslash(InfoFlag79View);
                      NodeArea3 := StripBackslash(FileFlag24View);
                      FidoFlag29View := FileFlag24View+PField11(Total10)^.v[FilePosn2];
                      if ChangeDirectory(FileFlag24View)=0 then begin
                        ShowErrorMessage('Could not change to directory', 1);
                      end;
                      if RunExternalProgram('', SetuBuf2Buffer[LastKey - 349], 0, 0, 0)<>0 then begin
                      end;
                      getdir(0, FileFlag24View);
                      FileFlag24View := AddBackslash(FileFlag24View);
                      SetFileMgr2;
                    end;
                  end;
                end;
                46: begin
                  for CallNum := 3 to 26 do begin
                    if DriveCapacity(CallNumValue)<>(-1) then begin
                      Buf222[CallNum] := 1;
                    end else begin
                      Buf222[CallNum] := 0;
                    end;
                  end;
                  DrawFileMgr4;
                  SetFileMgr2;
                end;
                85, 117: begin
                  EmsiFlag6Word := ShowDialogs('How to compary the windows', 'Tag files in other window',
'Tag files not in other window', 3, 1);
                  if EmsiFlag6Word<>3 then begin
                    for CallNum := 1 to Num8 do begin
                      PField(Total10)^[CallNum].v := 0;
                    end;
                    for CallNum := 1 to Num9 do begin
                      PField(Total11)^[CallNum].v := 0;
                    end;
                    if EmsiFlag6Word=2 then begin
                      for CallNum := 1 to Num8 do begin
                        if ((PField5(Total10)^.v[CallNum].v) and 16)<>16 then begin
                          PField(Total10)^[CallNum].v := 1;
                        end;
                      end;
                      for CallNum := 1 to Num9 do begin
                        if ((PField5(Total11)^.v[CallNum].v) and 16)<>16 then begin
                          PField(Total11)^[CallNum].v := 1;
                        end;
                      end;
                      for CallNum := 1 to Num8 do begin
                        if (PField(Total10)^[CallNum].v)<>0 then begin
                          for SetuNum4 := 1 to Num9 do begin
                            if PField11(Total10)^.v[CallNum]=PField11(Total11)^.v[SetuNum4] then begin
                              PField(Total10)^[CallNum].v := 0;
                            end;
                          end;
                        end;
                      end;
                      for CallNum := 1 to Num9 do begin
                        if (PField(Total11)^[CallNum].v)<>0 then begin
                          for SetuNum4 := 1 to Num8 do begin
                            if PField11(Total11)^.v[CallNum]=PField11(Total10)^.v[SetuNum4] then begin
                              PField(Total11)^[CallNum].v := 0;
                            end;
                          end;
                        end;
                      end;
                    end else begin
                      for CallNum := 1 to Num8 do begin
                        if ((PField5(Total10)^.v[CallNum].v) and 16)<>16 then begin
                          for SetuNum4 := 1 to Num9 do begin
                            if PField11(Total10)^.v[CallNum]=PField11(Total11)^.v[SetuNum4] then begin
                              PField(Total10)^[CallNum].v := 1;
                            end;
                          end;
                        end;
                      end;
                      for CallNum := 1 to Num9 do begin
                        if ((PField5(Total11)^.v[CallNum].v) and 16)<>16 then begin
                          for SetuNum4 := 1 to Num8 do begin
                            if PField11(Total11)^.v[CallNum]=PField11(Total10)^.v[SetuNum4] then begin
                              PField(Total11)^[CallNum].v := 1;
                            end;
                          end;
                        end;
                      end;
                    end;
                    FileMgrAllocBufferFiles2;
                  end;
                end;
                66, 98: begin
                  FileFlag24View := InfoFlag79View;
                  SetFileMgr2;
                end;
                90, 122: begin
                  FileManaUpdate3;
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
    ImpoFlag8Text := FileFlag24View+PField11(Total10)^.v[FilePosn2];
  end else begin
    ImpoFlag8 := 0;
  end;
  if Val3<>0 then begin
    freemem(Addr3, 6500);                                               { Return the work area to the heap. }
  end;
  freemem(Addr, 23552);
  freemem(Addr2, 23552);
  UserFlag := 0;
end;
{ Initialise the work area. }
procedure FileMgrClearBuffer(Arg: byte);
var
  Val36: byte;
  Val37: byte absolute Val36;
begin
  Val37 := EngFlag33;
  EngFlag33 := 0;
  if ReportTermUtilPassword(4)=0 then begin
    exit;
  end;
  KeysFlag5 := 0;
  FileMgrUpdate(Arg);
  if StarFlag27=0 then begin
    chdir(copy(UtilArea11, 1, UtilArea11Value - 10));
    FidoNum3 := ioresult;
  end else begin
    if ChangeDirectory(FileFlag24View)=0 then begin
      ChangeDirectory(InfoFlag79View);
    end;
  end;
  KeysFlag5 := 1;
  EngFlag33 := Val37;
end;
begin
  FileFlag9Count := 65537;
  FilePosn2Count := 65537;
  FileArea := '*.*';
  FileArea2 := '*.*';
  fillchar(FileFlag5, 112, 0);
  fillchar(FileFlag6, 112, 0);
  FileFlag7 := 0;
  FileFlag8 := 0;
end.
