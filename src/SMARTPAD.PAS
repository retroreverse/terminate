{ SmartNote editor. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit SmartPad;
interface
uses TTypes;
procedure RunSmartPad4;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, Config, TermHelp, Dialogs, TermUI, TermUtil, TermEng, FileMgr, FileView,
  WinPick, KeyInput, Windows, MenuFmt, StrUtil, StrCase, OpCrt;
type
  TBlock0=array[1..2] of TStr10; PField=^TBlock0;
  TBlock02=array[1..2] of record v: TStr8; f: array[1..2] of byte end; PField2=^TBlock02;
  TBlock03=array[1..2] of TByteArray80; PField3=^TBlock03;
  TBlock1=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of array[0..79] of byte) end;
  PField4=^TBlock1;
  TBlock12=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of record v: byte; f: array[1..79] of byte end)
end; PField5=^TBlock12;
  TBlock13=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of record v: TStr78; f: array[1..1] of byte end)
end; PField6=^TBlock13;
  TBlock14=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of TStr79) end; PField7=^TBlock14;
  TBlock9=record case byte of 0: (p: array[0..8] of byte; v: array[1..2] of record v: word; f: array[1..9] of byte end)
end; PField8=^TBlock9;
var
  SmarAreaValue: byte absolute SmarArea;
  AllCharsView: ZSet absolute AllChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  HelpBufPtr: pointer absolute HelpBuf;
  DialBuf2Buffer: array[0..1] of TStr132 absolute DialBuf2;
  SmarFlag4Text: string absolute SmarFlag4;
  FidoStreamView: file absolute FidoStream;
  FileNum19Value: byte absolute FileNum19;
  ImpoFlag7Text: string absolute ImpoFlag7;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Run smart pad. }
procedure RunSmartPad4;
var
  Buf190: array[1..2] of byte;
  Num6: word absolute Buf190;
  Buf191: array[1..4] of byte;
  Total8: longint absolute Buf191;
  Addr: pointer absolute Buf191;
  Val: byte;
  Val2: byte absolute Val;
  Temp: shortint absolute Val;
  Buf192: array[1..3] of byte;
  Val3: byte absolute Buf192;
  Idx: integer absolute Buf192;
  Buf193: array[1..2] of byte;
  Idx2: integer absolute Buf193;
  Total9: longint absolute Buf193;
  Buf194: array[1..2] of byte;
  Val4: byte absolute Buf194;
  Idx3: integer absolute Buf194;
  Total10: longint absolute Buf194;
  Val5: byte;
  Val6: byte absolute Val5;
  Buf195: array[1..21] of byte;
  Val7: byte absolute Buf195;
  Temp2: TStr20 absolute Buf195; label Branch;
  { Display the text with its screen attribute. }
  procedure SmartPadAssignFile(Val8: byte);
  var
    Buf196: array[1..256] of byte;
    Temp3: string absolute Buf196;
  begin
    Num6 := 0;
    fillchar(Addr^, 40000, 0);
    Idx := 1;
    Idx2 := 1;
    Idx3 := 1;
    if SmarAreaValue=0 then begin
      SmarArea := 'SMARTPAD';
    end;
    assign(FidoStream, ExpandEnv(PhonArea2)+SmarArea+'.NOT');
    settextbuf(FidoStream, UIFlag40, 4096);
    reset(FidoStream);
    if ioresult=0 then begin
      while ((byte(eof(FidoStream)))=0) and (Num6<500) do begin
        if Num6=0 then begin
          readln(FidoStream, Temp3);
          if WordAt(Temp3, 1)='SMARTPAD:' then begin
            Idx := LeadingNumber(WordAt(Temp3, 2));
            Idx2 := LeadingNumber(WordAt(Temp3, 3));
            Idx3 := LeadingNumber(WordAt(Temp3, 4));
            SmarFlag2 := byte(WordAt(Temp3, 5)='I');
            readln(FidoStream, Temp3);
          end;
        end else begin
          readln(FidoStream, Temp3);
        end;
        inc(Num6);
        PField6(Total8)^.v[Num6].v := PadRight(copy(Temp3, 1, 78), 78);
      end;
      close(FidoStream);
      FidoNum3 := ioresult;
    end;
    if Val8<>0 then begin
      WriteColourAt(3, 0, SetuFlag32, PadRight(SmarArea+'.NOT', 12));
    end;
    Num6 := 500;
  end;
  { Check the file operation. }
  procedure SmartPadAssignFileLine;
  var
    Buf197: array[1..80] of byte;
    Temp4: TStr79 absolute Buf197;
  begin
    Temp4 := ExpandEnv(PhonArea2+SmarArea);
    if SetuFlag70<>0 then begin
      if SetuFlag89<>0 then begin
        assign(FidoStream, Temp4+'.2NT');
        erase(FidoStreamView);
        FidoNum3 := ioresult;
        assign(FidoStream, Temp4+'.NBK');
        rename(FidoStreamView, Temp4+'.2NT');
      end;
      assign(FidoStream, Temp4+'.NBK');
      erase(FidoStreamView);
      FidoNum3 := ioresult;
      assign(FidoStream, Temp4+'.NOT');
      rename(FidoStreamView, ExpandEnv(PhonArea2+SmarArea)+'.NBK');
      FidoNum3 := ioresult;
    end;
    assign(FidoStream, Temp4+'.NOT');
    {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
    rewrite(FidoStream);
    if ioresult=0 then begin
      SetuNum5 := Num6;
      while (SetuNum5>1) and (TrimRight(PField7(Total8)^.v[SetuNum5])='') do begin
        dec(SetuNum5);
      end;
      if SmarFlag2<>0 then begin
        Val6 := 73;
      end else begin
        Val6 := 79;
      end;
      {$I+}writeln(FidoStream, 'SMARTPAD: '+LongStr(Idx)+' '+LongStr(Idx2)+' '+LongStr(Idx3)+' '+chr(
Val6)+'       <ÍÄÄ Do not change this line'); {$I-}
      for FileNum19 := 1 to SetuNum5 do begin
        {$I+}writeln(FidoStream, TrimRight(PField7(Total8)^.v[FileNum19])); {$I-}
      end;
      {$I+}close(FidoStream); {$I-}
    end;
  end;
  { Display the text with its screen attribute. }
  procedure DrawSmartPad(Val8: word; Num7: word);
  begin
    WriteColourAt(1, TFieldRec(Val8).v, SetuFlag33, PadRight(PField7(Total8)^.v[Num7], 78));
  end;
  { Paint smart pad. }
  procedure PaintSmartPad;
  begin
    ColourRect(1, Val3, 78, Val3, SetuFlag34);
  end;
  { Run smart pad. }
  procedure RunSmartPad;
  begin
    DrawSmartPad(Idx, Idx2);
  end;
  { Run smart pad. }
  procedure RunSmartPad2;
  begin
    if Idx>1 then begin
      RunSmartPad;
      dec(Idx);
      dec(Idx2);
      PaintSmartPad;
    end else begin
      if Idx2>1 then begin
        RunSmartPad;
        DispatchWindows(2, 1, 1, 78, Val2, 1, SetuFlag33);
        dec(Idx2);
        DrawSmartPad(Idx, Idx2);
        PaintSmartPad;
      end;
    end;
  end;
  { Run smart pad. }
  procedure RunSmartPad3(Val8: byte);
  begin
    if Idx2<Num6 then begin
      if Temp>Idx then begin
        if Val8<>0 then begin
          RunSmartPad;
        end;
        inc(Idx);
        inc(Idx2);
        PaintSmartPad;
      end else begin
        if Val8<>0 then begin
          RunSmartPad;
        end;
        DispatchWindows(1, 1, 1, 78, Val2, 1, SetuFlag33);
        inc(Idx2);
        DrawSmartPad(Idx, Idx2);
        PaintSmartPad;
      end;
    end;
  end;
  { Process smart pad. }
  procedure ProcessSmartPad;
  var
    Buf198: array[1..2] of byte;
    Val9: byte absolute Buf198;
    Idx4: integer absolute Buf198;
  begin
    if Idx2>Num6 then begin
      Idx2 := Num6;
    end;
    if Idx2<1 then begin
      Idx2 := 1;
    end;
    if Idx>Idx2 then begin
      Idx := Idx2;
    end else begin
      if Temp<Idx then begin
        Idx := Temp;
      end;
    end;
    if Idx<1 then begin
      Idx := 1;
    end;
    if Num6=0 then begin
      ProcessWindows2(1, 1, 78, Val2, SetuFlag33, 32);
    end else begin
      for Idx4 := 1 to Temp do begin
        if ((Idx2 - Idx) + Idx4)<=Num6 then begin
          DrawSmartPad(Idx4, (Idx2 - Idx) + Idx4);
        end else begin
          ProcessWindows2(1, Val9, 78, Val9, SetuFlag33, 32);
        end;
      end;
    end;
    PaintSmartPad;
  end;
  { Scan smart pad. }
  procedure ScanSmartPad;
  var
    Buf198: array[1..2] of byte;
    Idx4: integer absolute Buf198;
  begin
    Idx4 := Num6;
    while (Idx4>1) and (TrimRight(PField7(Total8)^.v[Idx4])='') do begin
      dec(Idx4);
    end;
    if Idx2<Idx4 then begin
      if Temp<Idx4 then begin
        Idx := Temp;
      end else begin
        Idx := Idx4;
      end;
      Idx2 := Idx4;
      ProcessSmartPad;
    end;
  end;
  { Write the text in the active window. }
  procedure DrawSmartPad2;
  begin
    UserFlag51 := SetuFlag32;
    if SmarFlag2<>0 then begin
      WriteAt(34, 0, 'INSERT');
    end else begin
      WriteAt(34, 0, '      ');
    end;
  end;
  { Process smart pad. }
  procedure ProcessSmartPad2;
  begin
    for FileNum19 := Idx2 to Num6 - 1 do begin
      PField3(Total8)^[FileNum19] := PField3(Total8)^[FileNum19 + 1];
    end;
    PField6(Total8)^.v[Num6].v := RepeatChar(32, 78);
    ProcessSmartPad;
  end;
  { Scan smart pad. }
  procedure ScanSmartPad2;
  begin
    FileNum19 := PField5(Total8)^.v[Idx2].v;
    while (FileNum19>1) and ((PField4(Total8)^.v[Idx2][FileNum19])=32) do begin
      dec(FileNum19);
    end;
    if FileNum19=1 then begin
      Idx3 := 1;
    end else begin
      Idx3 := FileNum19 + 1;
    end;
    if Idx3>78 then begin
      Idx3 := 78;
    end;
  end;
  { Display the text with its screen attribute. }
  procedure DrawSmartPad3;
  var
    Buf198: array[1..2] of byte;
    Idx4: integer absolute Buf198;
  begin
    Idx4 := Num6;
    while (Idx4>1) and (TrimRight(PField7(Total8)^.v[Idx4])='') do begin
      dec(Idx4);
    end;
    if Idx4<Idx2 then begin
      Idx4 := Idx2;
    end;
    WriteColourAt(25, 0, SetuFlag32, PadRight(LongStr(Idx4), 3));
    WriteColourAt(21, 0, SetuFlag32, NumberField(Idx2, 3));
  end;
  { Alt-A settings and help. }
  procedure SmartPadAllocBufferSearch;
  var
    Buf199: array[1..14] of byte;
    Temp5: string absolute Buf199;
    Buf200: array[1..30] of byte;
    Temp6: TByteArray43 absolute Buf200;
    Val10: byte;
    Val11: byte absolute Val10;
    Val12: byte;
    Val13: byte absolute Val12;
    Buf201: array[1..4] of byte;
    Total11: longint absolute Buf201;
    Addr2: pointer absolute Buf201;
  begin
    if memavail<4349 then begin
    end else begin
      UserFlag := 1;
      LastKey := ShowTermUtil2(SmarFlag4, 'Turbo Search', 30, AllCharsView);
      UserFlag := 0;
      if StarFlag16=3 then begin
        ShowDialogsConfiguration;
      end else begin
        if (SmarFlag4=0) or (LastKey=27) then begin
          LastKey := 0;
        end else begin
          SmartPadAssignFileLine;
          getmem(Addr2, 253);                                           { Allocate the work area. }
          fillchar(Addr2^, 253, 0);
          OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, SetuFlag31, SetuFlag33, 1, 0, SetuFlag32, ' Searching for '''+
  SmarFlag4Text+''' ');
          UserFlag51 := SetuFlag31;
          ProcessWindows(11, 1, 11, 23, 179);
          WriteAt(11, 0, 'Â');
          WriteAt(11, 24, 'Á');
          Val11 := 0;
          Val13 := 0;
          LastKey := 0;
          findfirst(ExpandEnv(PhonArea2)+'*.NOT', 32, SearchRec(Temp6));
          while (DosStatus=0) and (KeyReady=0) and (Val13=0) do begin
            SmarArea := StrCaseCopyText4(Temp5);
            SmartPadAssignFile(0);
            for FileNum19 := 1 to Num6 do begin
              SetuNum5 := pos(SmarFlag4Text, UpperText(PField7(Total8)^.v[FileNum19]));
              if SetuNum5<>0 then begin
                inc(Val11);
                PField2(Total11)^[Val11].v := SmarArea;
                PField8(Total11)^.v[Val11].v := FileNum19;
                WriteColourAt(2, Val11, SetuFlag33, PadRight(SmarArea, 8));
                ImpoFlag7Text := PField7(Total8)^.v[FileNum19];
                if SetuNum5>65 then begin
                  ImpoFlag7Text := copy(PField7(Total8)^.v[FileNum19], 14, 65);
                  dec(SetuNum5, 13);
                end else begin
                  ImpoFlag7Text := copy(PField7(Total8)^.v[FileNum19], 1, 65);
                end;
                WriteColourAt(13, Val11, SetuFlag34, ImpoFlag7Text);
                ColourRect(SetuNum5 + 12, Val11, (SetuNum5 + 11) + SmarFlag4, Val11, FileFlag16);
                if Val11=23 then begin
                  Val13 := 1;
                  FileNum19 := Num6;
                end;
              end;
            end;
            findnext(SearchRec(Temp6));
          end;
          PhonFlag40 := 1;
          if Val11=0 then begin
            ShowErrorMessage('No matches', 1);
          end else begin
            if Val11=1 then begin
              LastKey := 13;
            end else begin
              SetHelpTopic('TERMINAT.HLP', '^bAlt-Z^n');                { Select help for this screen. }
              HelpBufPtr := @ShowContextHelp;
              LastKey := PickItem(1, Val11, PhonFlag40, SetuFlag36, 2, 9, 2);
            end;
          end;
          CloseWindow;
          if LastKey=13 then begin
            SmarArea := PField(Total11)^[PhonFlag40];
            SmartPadAssignFile(1);
            Idx2 := PField8(Total11)^.v[PhonFlag40].v;
            Idx := 10;
          end;
          freemem(Addr2, 253);
          ProcessSmartPad;
          LastKey := 0;
        end;
      end;
    end;
  end;
begin
  if maxavail<48192 then begin
    ShowErrorMessage('Need more memory for SmartPad', 1);
  end else begin
    SmarFlag := 1;
    OpenWindow(ScreenCols - 79, 1, ScreenCols, 25, SetuFlag31, SetuFlag33, 1, 0, SetuFlag32, ' SmartPad ');
    Val2 := 23;
    WriteColourAt(1, 0, SetuFlag31, '´'+RepeatChar(32, 14)+'Ã');
    ColourRect(2, 0, 15, 0, SetuFlag32);
    WriteColourAt(19, 0, SetuFlag31, '´    /    Ã');
    ColourRect(20, 0, 28, 0, SetuFlag32);
    WriteColourAt(32, 0, SetuFlag31, '´        Ã');
    ColourRect(33, 0, 40, 0, SetuFlag32);
    WriteColourAt(1, 24, SetuFlag31, '´'+PadRight(
' F1úHelp  Alt- SúSend  GúGrabbed  IúImport  LúLoad  EúEdit  CúClear  FúFind', 76)+'Ã');
    ColourRect(2, 24, 77, 24, SetuFlag32);
    RunWindows5;
    getmem(Addr, 40000);                                                { Allocate the work area. }
    SmartPadAssignFile(1);
    DrawSmartPad2;
    ProcessSmartPad;
    repeat
      SetHelpTopic('TERMINAT.HLP', '^hAlt-A^n');
      DrawSmartPad3;
      MoveCursor(Val4, Val3);
      KeysFlag5 := 0;
      LastKey := ReadKeyCode;
      KeysFlag5 := 1;
      if LastKey<>27 then begin
        case LastKey of
          315: begin
            ShowContextHelp;
          end;
          293: begin
            WinPFlag2 := Idx3 + 1;
            WinPFlag3 := Idx + 1;
            RunWinPick3;
          end;
          289: begin
            if StarFlag16=3 then begin
              ShowDialogsConfiguration;
            end else begin
              FileNum19 := 1;
              FileFlag33 := EngFlag6;
              EngFlag6 := 0;
              Val7 := 0;
              LastKey := 0;
              repeat
                OpenWindow(CentreCol - 12, 10, CentreCol + 12, 12, InfoFlag14, InfoFlag14, 3, 1, InfoFlag15,
  ' Speed search ');
                WriteColourAt(3, 2, InfoFlag14, ' Ctrl-Enter = Next ');
                RunWindows3;
                UserFlag51 := InfoFlag15;
                ProcessWindows3(2, 1, 32, 20);
                MoveCursor(2, 1);
                {$I+}write(output, Temp2); {$I-}
                LastKey := ReadKeyCode;
                if LastKey=10 then begin
                  inc(FileNum19);
                end else begin
                  if LastKey>255 then begin
                    goto Branch;
                  end;
                  if (LastKey=8) and (Val7<>0) then begin
                    delete(Temp2, Val7, 1);
                    FileNum19 := 1;
                  end else begin
                    if (Val7<21) and (LastKey>31) then begin
                      Temp2 := Temp2+chr(WinPFlag8);
                      FileNum19 := 1;
                    end;
                  end;
                end;
                Branch: ;
                Temp2 := UpperText(Temp2);
                CloseWindow;
                RunWindows4;
                if Val7<>0 then begin
                  FidoFlag23 := 0;
                  while (FileNum19<=Num6) and (FidoFlag23=0) do begin
                    if (pos(Temp2, UpperText(PField7(Total8)^.v[FileNum19])))<>0 then begin
                      FidoFlag23 := 1;
                    end else begin
                      inc(FileNum19);
                    end;
                  end;
                  if FidoFlag23<>0 then begin
                    Idx2 := FileNum19;
                    if Num6<=integer(Temp) then begin
                      Idx := Idx2;
                    end else begin
                      if integer(Temp)<=(Num6 - Idx2) then begin
                        Idx := 1;
                      end else begin
                        Idx := integer(Temp) - (Num6 - Idx2);
                      end;
                    end;
                    ProcessSmartPad;
                  end;
                end;
              until (LastKey=13) or (LastKey=27) or (LastKey=328) or (LastKey=336) or (Val7=0);
              if LastKey<>13 then begin
                LastKey := 0;
              end;
              EngFlag6 := FileFlag33;
              RunWindows5;
            end;
          end;
          287: begin
            UpperTermEngDial(TrimRight(PField7(Total8)^.v[Idx2]), 0);
            ColourRect(1, Val3, 78, Val3, FileFlag16);
            RunSmartPad3(0);
          end;
          288: begin
            randomize;
            SetuNum5 := length(TrimRight(PField7(Total8)^.v[Idx2]));
            for FileNum19 := 1 to SetuNum5 do begin
              UpperTermEngDial(TrimRight(chr(PField4(Total8)^.v[Idx2][FileNum19])), 0);
              WaitTicks(random(10) + 2);
              PutCellAttr(FileNum19Value, Val3, FileFlag16);
            end;
            ColourRect(1, Val3, 78, Val3, FileFlag16);
            RunSmartPad3(0);
          end;
          275: begin
            UpperTermEngDial(TrimRight(copy(PField7(Total8)^.v[Idx2], Idx3, 78)), 0);
            ColourRect(Val4, Val3, 78, Val3, FileFlag16);
          end;
          276: begin
            UpperTermEngDial(TrimRight(copy(PField7(Total8)^.v[Idx2], 1, Idx3)), 0);
            ColourRect(1, Val3, Val4, Val3, FileFlag16);
          end;
          273: begin
            if (PField4(Total8)^.v[Idx2][Idx3])<>32 then begin
              FileNum19 := Idx3;
              while (FileNum19>=1) and ((PField4(Total8)^.v[Idx2][FileNum19])<>32) do begin
                dec(FileNum19);
              end;
              inc(FileNum19);
              PhonNum3 := FileNum19;
              SetuNum5 := 1;
              while (PhonNum3<=78) and ((PField4(Total8)^.v[Idx2][PhonNum3])<>32) do begin
                inc(PhonNum3);
                inc(SetuNum5);
              end;
              dec(SetuNum5);
              UpperTermEngDial(copy(PField7(Total8)^.v[Idx2], FileNum19, SetuNum5), 0);
              ColourRect(FileNum19Value, Val3, (FileNum19 + SetuNum5) - 1, Val3, FileFlag16);
            end;
          end;
          368: begin
            TermUIAssignFileSend2;
          end;
          10: begin
            if GetWinPick3<>0 then begin
              UpperTermEngDial(TrimRight(PField7(Total8)^.v[Idx2])+#13, 0);
              ColourRect(1, Val3, 78, Val3, FileFlag16);
              RunSmartPad3(0);
            end;
          end;
          376: begin
            PField6(Total8)^.v[Idx2].v := UpperText(PField7(Total8)^.v[Idx2]);
            DrawSmartPad(Idx, Idx2);
            PaintSmartPad;
          end;
          377: begin
            PField6(Total8)^.v[Idx2].v := LowerString(PField7(Total8)^.v[Idx2]);
            DrawSmartPad(Idx, Idx2);
            PaintSmartPad;
          end;
          294: begin
            ImpoFlag7 := 0;
            RunConfig3('Note Files', PhonArea2, 'NOT', ImpoFlag7Text);
            if (ImpoFlag7<>0) and (ImpoFlag7Text<>SmarArea) then begin
              SmartPadAssignFileLine;
              SmarArea := ImpoFlag7Text;
              SmartPadAssignFile(1);
              ProcessSmartPad;
            end;
          end;
          274: begin
            SmartPadAssignFileLine;
            ReportDialogsEditor(PhonArea2+SmarArea+'.NOT'+FormatTermUtilLine(Idx2 + 1));
            SmartPadAssignFile(1);
            ProcessSmartPad;
          end;
          13: begin
            if SmarFlag2<>0 then begin
              for FileNum19 := Num6 downto word(Idx2) + 1 do begin
                PField3(Total8)^[FileNum19] := PField3(Total8)^[FileNum19 - 1];
              end;
              PField6(Total8)^.v[Idx2 + 1].v := PadRight(copy(PField7(Total8)^.v[FileNum19], Idx3, 78), 78);
              delete(PField7(Total8)^.v[Idx2], Idx3, 78);
              PField6(Total8)^.v[Idx2].v := PadRight(PField7(Total8)^.v[Idx2], 78);
              Idx3 := 1;
              ProcessSmartPad;
              RunSmartPad3(1);
            end else begin
              Idx3 := 1;
              RunSmartPad3(1);
            end;
          end;
          8: begin
            if (Idx3<>1) or (Idx2<>1) then begin
              if Idx3=1 then begin
                if TrimRight(PField7(Total8)^.v[Idx2])='' then begin
                  ProcessSmartPad2;
                end;
                RunSmartPad2;
                ScanSmartPad2;
              end else begin
                DispatchWindows(3, Idx3 - 1, Val3, 78, Val3, 1, SetuFlag34);
                delete(PField7(Total8)^.v[Idx2], Idx3 - 1, 1);
                PField6(Total8)^.v[Idx2].v := PadRight(PField7(Total8)^.v[Idx2], 78);
                dec(Idx3);
              end;
            end;
          end;
          286, 16..255: begin
            if (GetWinPick3<>0) and (LastKey=25) then begin
              ProcessSmartPad2;
            end else begin
              if (GetWinPick3<>0) and (LastKey=20) then begin
                FileNum19 := Idx3;
                if TrimRight(copy(PField7(Total8)^.v[Idx2], Idx3, 78))<>'' then begin
                  if (PField4(Total8)^.v[Idx2][FileNum19])=32 then begin
                    while (PField4(Total8)^.v[Idx2][FileNum19])=32 do begin
                      delete(PField7(Total8)^.v[Idx2], FileNum19, 1);
                    end;
                  end else begin
                    while (PField4(Total8)^.v[Idx2][FileNum19])<>32 do begin
                      delete(PField7(Total8)^.v[Idx2], FileNum19, 1);
                    end;
                  end;
                  PField6(Total8)^.v[Idx2].v := PadRight(PField7(Total8)^.v[Idx2], 78);
                  DrawSmartPad(Idx, Idx2);
                end;
              end else begin
                if LastKey=286 then begin
                  Val6 := PField4(Total8)^.v[Idx2][Idx3];
                  if ShowWindows(CentreCol - 20, 2, SetuFlag36, SetuFlag31, SetuFlag34, SetuFlag32, Val6, 0)=27 then begin
                    LastKey := 4095;
                  end else begin
                    LastKey := Val6;
                  end;
                end;
                if LastKey<>4095 then begin
                  if SmarFlag2<>0 then begin
                    delete(PField7(Total8)^.v[Idx2], 78, 1);
                    insert(chr(WinPFlag8), PField6(Total8)^.v[Idx2].v, Idx3);
                    DispatchWindows(4, Val4, Val3, 78, Val3, 1, SetuFlag34);
                    WriteColourAt(Val4, Val3, SetuFlag34, chr(WinPFlag8));
                    inc(Idx3);
                    if Idx3>78 then begin
                      RunSmartPad3(1);
                      Idx3 := 1;
                    end;
                  end else begin
                    PField4(Total8)^.v[Idx2][Idx3] := WinPFlag8;
                    WriteColourAt(Val4, Val3, SetuFlag34, chr(WinPFlag8));
                    inc(Idx3);
                    if Idx3>78 then begin
                      RunSmartPad3(1);
                      Idx3 := 1;
                    end;
                  end;
                end;
              end;
            end;
          end;
          339: begin
            if TrimRight(PField7(Total8)^.v[Idx2])='' then begin
              ProcessSmartPad2;
            end else begin
              if TrimRight(copy(PField7(Total8)^.v[Idx2], Idx3, 78))='' then begin
                Idx3 := 1;
              end else begin
                delete(PField7(Total8)^.v[Idx2], Idx3, 1);
                PField6(Total8)^.v[Idx2].v := PField7(Total8)^.v[Idx2]+' ';
                DispatchWindows(3, Val4, Val3, 78, Val3, 1, SetuFlag34);
              end;
            end;
          end;
          338: begin
            SmarFlag2 := byte(SmarFlag2=0);
            DrawSmartPad2;
          end;
          328: begin
            RunSmartPad2;
          end;
          336: begin
            RunSmartPad3(1);
          end;
          388: begin
            if Idx2>1 then begin
              Total9 := 65537;
              ProcessSmartPad;
            end;
          end;
          374: begin
            ScanSmartPad;
          end;
          329: begin
            if Idx2>1 then begin
              if Temp<Idx2 then begin
                dec(Idx2, Temp);
              end else begin
                Idx2 := 1;
              end;
              Idx := 1;
              ProcessSmartPad;
            end;
          end;
          337: begin
            if Idx2<Num6 then begin
              inc(Idx2, Temp);
              if Idx2>Num6 then begin
                Idx2 := Num6;
              end;
              if integer(Temp)<Num6 then begin
                Idx := Temp;
              end else begin
                Idx := Num6;
              end;
              ProcessSmartPad;
            end;
          end;
          327: begin
            Idx3 := 1;
          end;
          335: begin
            ScanSmartPad2;
          end;
          331: begin
            dec(Idx3);
            if Idx3<1 then begin
              Idx3 := 78;
            end;
          end;
          333: begin
            inc(Idx3);
            if Idx3>78 then begin
              Idx3 := 1;
            end;
          end;
          372: begin
            inc(Idx3);
            while ((PField4(Total8)^.v[Idx2][Idx3])<>32) and (Idx3<79) do begin
              inc(Idx3);
            end;
            while ((PField4(Total8)^.v[Idx2][Idx3])=32) and (Idx3<79) do begin
              inc(Idx3);
            end;
            if Idx3<1 then begin
              Idx3 := 1;
            end else begin
              if Idx3>78 then begin
                RunSmartPad3(1);
                Idx3 := 1;
              end;
            end;
          end;
          371: begin
            if Total10<>65537 then begin
              dec(Idx3);
              if (PField4(Total8)^.v[Idx2][Idx3])=32 then begin
                while ((PField4(Total8)^.v[Idx2][Idx3])=32) and (Idx3>1) do begin
                  dec(Idx3);
                end;
              end;
              while ((PField4(Total8)^.v[Idx2][Idx3])<>32) and (Idx3>1) do begin
                dec(Idx3);
              end;
              if Idx3<1 then begin
                RunSmartPad2;
                ScanSmartPad2;
              end else begin
                if Idx3>1 then begin
                  inc(Idx3);
                end;
              end;
            end;
          end;
          375: begin
            RunSmartPad;
            FileNum19 := Idx - 1;
            dec(Idx, FileNum19);
            dec(Idx2, FileNum19);
            PaintSmartPad;
          end;
          373: begin
            RunSmartPad;
            FileNum19 := Temp - Idx;
            inc(Idx, FileNum19);
            inc(Idx2, FileNum19);
            if Idx2>Num6 then begin
              ProcessSmartPad;
            end else begin
              PaintSmartPad;
            end;
          end;
          316: begin
            for FileNum19 := Num6 downto word(Idx2) + 1 do begin
              PField3(Total8)^[FileNum19] := PField3(Total8)^[FileNum19 - 1];
            end;
            PField6(Total8)^.v[Idx2].v := RepeatChar(32, 78);
            ProcessSmartPad;
          end;
          318: begin
            for FileNum19 := Num6 downto word(Idx2) + 1 do begin
              PField3(Total8)^[FileNum19] := PField3(Total8)^[FileNum19 - 1];
            end;
            PField6(Total8)^.v[Idx2].v := PField7(Total8)^.v[Idx2 + 1];
            ProcessSmartPad;
          end;
          320: begin
            delete(PField7(Total8)^.v[Idx2], Idx3, 78);
            PField6(Total8)^.v[Idx2].v := PadRight(PField7(Total8)^.v[Idx2], 78);
            DrawSmartPad(Idx, Idx2);
          end;
          279: begin
            for SetuNum5 := 16 downto 1 do begin
              if TrimRight(DialBuf2Buffer[SetuNum5])<>'' then begin
                for FileNum19 := Num6 downto word(Idx2) + 1 do begin
                  PField3(Total8)^[FileNum19] := PField3(Total8)^[FileNum19 - 1];
                end;
                PField6(Total8)^.v[Idx2].v := DialBuf2Buffer[SetuNum5];
              end;
            end;
            ProcessSmartPad;
          end;
          290: begin
            for SetuNum5 := SmarFlag3 downto 1 do begin
              if TrimRight(DialBuf2Buffer[SetuNum5])<>'' then begin
                for FileNum19 := Num6 downto word(Idx2) + 1 do begin
                  PField3(Total8)^[FileNum19] := PField3(Total8)^[FileNum19 - 1];
                end;
                PField6(Total8)^.v[Idx2].v := DialBuf2Buffer[SetuNum5];
              end;
            end;
            ProcessSmartPad;
          end;
          302: begin
            if (ConfirmChoice('Delete the entire buffer ?', 0, 1)<>0) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then
  begin
              for FileNum19 := 1 to Num6 do begin
                PField6(Total8)^.v[FileNum19].v := RepeatChar(32, 78);
              end;
              ProcessSmartPad;
            end;
          end;
          278: begin
            FileMgrClearBuffer(2);
            PaintSmartPad;
            if (ImpoFlag7<>0) and ((ConfirmChoice('Insert '+StrCaseCopyText3(ImpoFlag7Text)+' at cursor position', 0,
  1))<>0) then
begin
              assign(FidoStream, ImpoFlag7Text);
              {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
              reset(FidoStream);
              if ioresult=0 then begin
                {$I+}while ((byte(eof(FidoStream)))=0) and (Idx2<=Num6) do begin{$I-}
                  {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
                  for FileNum19 := Num6 downto word(Idx2) + 1 do begin
                    PField3(Total8)^[FileNum19] := PField3(Total8)^[FileNum19 - 1];
                  end;
                  PField6(Total8)^.v[Idx2].v := PadRight(ImpoFlag7Text, 78);
                  inc(Idx2);
                end;
                {$I+}close(FidoStream); {$I-}
              end;
            end;
            ProcessSmartPad;
          end;
          300: begin
            SmartPadAllocBufferSearch;
          end;
          292: begin
            ShellInDirectory(PhonArea2);
          end;
          303: begin
            FileMgrClearBuffer(2);
            if ImpoFlag7<>0 then begin
              RunFileView(ImpoFlag7Text, 0, 0);
            end;
            LastKey := 0;
          end;
        end;
      end;
    until (LastKey=27) or (LastKey=301);
    LastKey := 0;
    SmartPadAssignFileLine;
    freemem(Addr, 40000);                                               { Return the work area to the heap. }
    CloseWindow;
    SmarFlag := 0;
  end;
end;
end.
