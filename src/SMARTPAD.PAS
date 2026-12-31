{ SmartNote editor. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit SmartPad;
interface
uses TTypes;
procedure RunSmartPad4;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, Config, TermHelp, Dialogs, TermUI, TermUtil, TermEng, FileView, FileMgr,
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
  ConfBuf2View: ZSet absolute ConfBuf2;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  HelpBufPtr: pointer absolute HelpBuf;
  DialBufBuffer: array[0..1] of TStr132 absolute DialBuf;
  SmarFlag5Text: string absolute SmarFlag5;
  PhonStreamView: file absolute PhonStream;
  CallNumValue: byte absolute CallNum;
  ImpoFlag8Text: string absolute ImpoFlag8;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Run smart pad. }
procedure RunSmartPad4;
var
  Buf194: array[1..2] of byte;
  Num6: word absolute Buf194;
  Buf195: array[1..4] of byte;
  Total8: longint absolute Buf195;
  Addr: pointer absolute Buf195;
  Val: byte;
  Val2: byte absolute Val;
  Temp: shortint absolute Val;
  Buf196: array[1..3] of byte;
  Val3: byte absolute Buf196;
  Idx: integer absolute Buf196;
  Buf197: array[1..2] of byte;
  Idx2: integer absolute Buf197;
  Total9: longint absolute Buf197;
  Buf198: array[1..2] of byte;
  Val4: byte absolute Buf198;
  Idx3: integer absolute Buf198;
  Total10: longint absolute Buf198;
  Val5: byte;
  Val6: byte absolute Val5;
  Buf199: array[1..21] of byte;
  Val7: byte absolute Buf199;
  Temp2: TStr20 absolute Buf199;
  Val8: byte;
  Val9: byte absolute Val8; label Branch;
  { Display the text with its screen attribute. }
  procedure SmartPadAssignFile(Val10: byte);
  var
    Buf200: array[1..256] of byte;
    Temp3: string absolute Buf200;
  begin
    Num6 := 0;
    fillchar(Addr^, 40000, 0);
    Idx := 1;
    Idx2 := 1;
    Idx3 := 1;
    if SmarAreaValue=0 then begin
      SmarArea := 'SMART';
    end;
    assign(PhonStream, ExpandEnv(PhonArea2)+SmarArea+'.NOT');
    settextbuf(PhonStream, PhonFlag33, 4096);
    reset(PhonStream);
    if ioresult=0 then begin
      while ((byte(eof(PhonStream)))=0) and (Num6<500) do begin
        if Num6=0 then begin
          readln(PhonStream, Temp3);
          if WordAt(Temp3, 1)='SMARTPAD:' then begin
            Idx := LeadingNumber(WordAt(Temp3, 2));
            Idx2 := LeadingNumber(WordAt(Temp3, 3));
            Idx3 := LeadingNumber(WordAt(Temp3, 4));
            SmarFlag2 := byte(WordAt(Temp3, 5)='I');
            readln(PhonStream, Temp3);
          end;
        end else begin
          readln(PhonStream, Temp3);
        end;
        inc(Num6);
        PField6(Total8)^.v[Num6].v := PadRight(copy(Temp3, 1, 78), 78);
      end;
      close(PhonStream);
      FidoNum3 := ioresult;
    end;
    if Val10<>0 then begin
      WriteColourAt(3, 0, HostFlag27, PadRight(SmarArea+'.NOT', 12));
    end;
    Num6 := 500;
  end;
  { Check the file operation. }
  procedure SmartPadAssignFileLine;
  var
    Buf201: array[1..80] of byte;
    Temp4: TStr79 absolute Buf201;
  begin
    Temp4 := ExpandEnv(PhonArea2+SmarArea);
    if SetuFlag45<>0 then begin
      if SetuFlag65<>0 then begin
        assign(PhonStream, Temp4+'.2NT');
        erase(PhonStreamView);
        FidoNum3 := ioresult;
        assign(PhonStream, Temp4+'.NBK');
        rename(PhonStreamView, Temp4+'.2NT');
      end;
      assign(PhonStream, Temp4+'.NBK');
      erase(PhonStreamView);
      FidoNum3 := ioresult;
      assign(PhonStream, Temp4+'.NOT');
      rename(PhonStreamView, ExpandEnv(PhonArea2+SmarArea)+'.NBK');
      FidoNum3 := ioresult;
    end;
    assign(PhonStream, Temp4+'.NOT');
    {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
    rewrite(PhonStream);
    if ioresult=0 then begin
      SetuNum4 := Num6;
      while (SetuNum4>1) and (TrimRight(PField7(Total8)^.v[SetuNum4])='') do begin
        dec(SetuNum4);
      end;
      if SmarFlag2<>0 then begin
        Val6 := 73;
      end else begin
        Val6 := 79;
      end;
      {$I+}writeln(PhonStream, 'SMARTPAD: '+LongStr(Idx)+' '+LongStr(Idx2)+' '+LongStr(Idx3)+' '+chr(
Val6)+'       <ÍÄÄ Do not change this line'); {$I-}
      for CallNum := 1 to SetuNum4 do begin
        {$I+}writeln(PhonStream, TrimRight(PField7(Total8)^.v[CallNum])); {$I-}
      end;
      {$I+}close(PhonStream); {$I-}
    end;
  end;
  { Display the text with its screen attribute. }
  procedure DrawSmartPad(Val10: word; Num7: word);
  begin
    WriteColourAt(1, TFieldRec(Val10).v, UserFlag9, PadRight(PField7(Total8)^.v[Num7], 78));
  end;
  { Paint smart pad. }
  procedure PaintSmartPad;
  begin
    ColourRect(1, Val3, 78, Val3, SetuFlag10);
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
        DispatchWindows(2, 1, 1, 78, Val2, 1, UserFlag9);
        dec(Idx2);
        DrawSmartPad(Idx, Idx2);
        PaintSmartPad;
      end;
    end;
  end;
  { Run smart pad. }
  procedure RunSmartPad3(Val10: byte);
  begin
    if Idx2<Num6 then begin
      if Temp>Idx then begin
        if Val10<>0 then begin
          RunSmartPad;
        end;
        inc(Idx);
        inc(Idx2);
        PaintSmartPad;
      end else begin
        if Val10<>0 then begin
          RunSmartPad;
        end;
        DispatchWindows(1, 1, 1, 78, Val2, 1, UserFlag9);
        inc(Idx2);
        DrawSmartPad(Idx, Idx2);
        PaintSmartPad;
      end;
    end;
  end;
  { Process smart pad. }
  procedure ProcessSmartPad;
  var
    Buf202: array[1..2] of byte;
    Val11: byte absolute Buf202;
    Idx4: integer absolute Buf202;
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
      ProcessWindows2(1, 1, 78, Val2, UserFlag9, 32);
    end else begin
      for Idx4 := 1 to Temp do begin
        if ((Idx2 - Idx) + Idx4)<=Num6 then begin
          DrawSmartPad(Idx4, (Idx2 - Idx) + Idx4);
        end else begin
          ProcessWindows2(1, Val11, 78, Val11, UserFlag9, 32);
        end;
      end;
    end;
    PaintSmartPad;
  end;
  { Scan smart pad. }
  procedure ScanSmartPad;
  var
    Buf202: array[1..2] of byte;
    Idx4: integer absolute Buf202;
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
    UserFlag50 := HostFlag27;
    if SmarFlag2<>0 then begin
      WriteAt(34, 0, 'INSERT');
    end else begin
      WriteAt(34, 0, '      ');
    end;
  end;
  { Process smart pad. }
  procedure ProcessSmartPad2;
  begin
    for CallNum := Idx2 to Num6 - 1 do begin
      PField3(Total8)^[CallNum] := PField3(Total8)^[CallNum + 1];
    end;
    PField6(Total8)^.v[Num6].v := RepeatChar(32, 78);
    ProcessSmartPad;
  end;
  { Scan smart pad. }
  procedure ScanSmartPad2;
  begin
    CallNum := PField5(Total8)^.v[Idx2].v;
    while (CallNum>1) and ((PField4(Total8)^.v[Idx2][CallNum])=32) do begin
      dec(CallNum);
    end;
    if CallNum=1 then begin
      Idx3 := 1;
    end else begin
      Idx3 := CallNum + 1;
    end;
    if Idx3>78 then begin
      Idx3 := 78;
    end;
  end;
  { Display the text with its screen attribute. }
  procedure DrawSmartPad3;
  var
    Buf202: array[1..2] of byte;
    Idx4: integer absolute Buf202;
  begin
    Idx4 := Num6;
    while (Idx4>1) and (TrimRight(PField7(Total8)^.v[Idx4])='') do begin
      dec(Idx4);
    end;
    if Idx4<Idx2 then begin
      Idx4 := Idx2;
    end;
    WriteColourAt(25, 0, HostFlag27, PadRight(LongStr(Idx4), 3));
    WriteColourAt(21, 0, HostFlag27, NumberField(Idx2, 3));
  end;
  { Alt-A settings and help. }
  procedure SmartPadAllocBufferSearch;
  var
    Buf203: array[1..14] of byte;
    Temp5: string absolute Buf203;
    Buf204: array[1..30] of byte;
    Temp6: TByteArray43 absolute Buf204;
    Val12: byte;
    Val13: byte absolute Val12;
    Val14: byte;
    Val15: byte absolute Val14;
    Buf205: array[1..4] of byte;
    Total11: longint absolute Buf205;
    Addr2: pointer absolute Buf205;
  begin
    if memavail<4349 then begin
    end else begin
      UserFlag := 1;
      LastKey := ShowTermUtil2(SmarFlag5, 'Turbo Search', 30, ConfBuf2View);
      UserFlag := 0;
      if (SmarFlag5=0) or (LastKey=27) then begin
        LastKey := 0;
      end else begin
        SmartPadAssignFileLine;
        getmem(Addr2, 253);
        fillchar(Addr2^, 253, 0);
        OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, ConfFlag30, UserFlag9, 1, 0, HostFlag27, ' Searching for '''+
  SmarFlag5Text+''' ');
        UserFlag50 := ConfFlag30;
        ProcessWindows(11, 1, 11, 23, DialFlag4);
        WriteAt(11, 0, 'Â');
        WriteAt(11, 24, 'Á');
        Val13 := 0;
        Val15 := 0;
        LastKey := 0;
        findfirst(ExpandEnv(PhonArea2)+'*.NOT', 32, SearchRec(Temp6));  { Start the directory search. }
        while (DosStatus=0) and (KeyReady=0) and (Val15=0) do begin
          SmarArea := StrCaseCopyText4(Temp5);
          SmartPadAssignFile(0);
          for CallNum := 1 to Num6 do begin
            SetuNum4 := pos(SmarFlag5Text, UpperText(PField7(Total8)^.v[CallNum]));
            if SetuNum4<>0 then begin
              inc(Val13);
              PField2(Total11)^[Val13].v := SmarArea;
              PField8(Total11)^.v[Val13].v := CallNum;
              WriteColourAt(2, Val13, UserFlag9, PadRight(SmarArea, 8));
              ImpoFlag8Text := PField7(Total8)^.v[CallNum];
              if SetuNum4>65 then begin
                ImpoFlag8Text := copy(PField7(Total8)^.v[CallNum], 14, 65);
                dec(SetuNum4, 13);
              end else begin
                ImpoFlag8Text := copy(PField7(Total8)^.v[CallNum], 1, 65);
              end;
              WriteColourAt(13, Val13, SetuFlag10, ImpoFlag8Text);
              ColourRect(SetuNum4 + 12, Val13, (SetuNum4 + 11) + SmarFlag5, Val13, FileFlag14);
              if Val13=23 then begin
                Val15 := 1;
                CallNum := Num6;
              end;
            end;
          end;
          findnext(SearchRec(Temp6));
        end;
        FileFlag32 := 1;
        if Val13=0 then begin
          ShowErrorMessage('No matches', 1);
        end else begin
          if Val13=1 then begin
            LastKey := 13;
          end else begin
            SetHelpTopic('TERMINAT.HLP', '^bAlt-Z^n');                  { Select help for this screen. }
            HelpBufPtr := @ShowContextHelp;
            LastKey := PickItem(1, Val13, FileFlag32, ConfFlag31, 2, 9, 2);
            if StarFlag17=3 then begin
              ShowDialogsConfiguration;
              LastKey := 27;
            end;
          end;
        end;
        CloseWindow;
        if LastKey=13 then begin
          SmarArea := PField(Total11)^[FileFlag32];
          SmartPadAssignFile(1);
          Idx2 := PField8(Total11)^.v[FileFlag32].v;
          Idx := 10;
        end;
        freemem(Addr2, 253);
        ProcessSmartPad;
        LastKey := 0;
      end;
    end;
  end;
begin
  if maxavail<48192 then begin
    ShowErrorMessage('Need more memory for SmartNote', 1);
  end else begin
    Val9 := EngFlag33;
    EngFlag33 := 0;
    SmarFlag := 1;
    OpenWindow(ScreenCols - 79, 1, ScreenCols, 25, ConfFlag30, UserFlag9, 1, 0, HostFlag27, ' SmartNote ');
    Val2 := 23;
    WriteColourAt(1, 0, ConfFlag30, chr(SmarFlag4)+RepeatChar(32, 14)+chr(SmarFlag3));
    ColourRect(2, 0, 15, 0, HostFlag27);
    WriteColourAt(19, 0, ConfFlag30, chr(SmarFlag4)+'    /    '+chr(SmarFlag3));
    ColourRect(20, 0, 28, 0, HostFlag27);
    WriteColourAt(32, 0, ConfFlag30, chr(SmarFlag4)+'        '+chr(SmarFlag3));
    ColourRect(33, 0, 40, 0, HostFlag27);
    WriteColourAt(1, 24, ConfFlag30, chr(SmarFlag4)+PadRight(
' F1úHelp  Alt- SúSend  GúGrabbed  IúImport  LúLoad  EúEdit  CúClear  FúFind', 76)+chr(SmarFlag3));
    ColourRect(2, 24, 77, 24, HostFlag27);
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
            WinPFlag3 := Idx3 + 1;
            WinPFlag4 := Idx + 1;
            RunWinPick3;
          end;
          289: begin
            if StarFlag17=3 then begin
              ShowDialogsConfiguration;
            end else begin
              CallNum := 1;
              ImpoFlag7 := EngFlag6;
              EngFlag6 := 0;
              Val7 := 0;
              LastKey := 0;
              repeat
                OpenWindow(CentreCol - 12, 10, CentreCol + 12, 12, TranFlag4, TranFlag4, 3, 1, TranFlag5,
  ' Speed search ');
                WriteColourAt(3, 2, TranFlag4, ' Ctrl-Enter = Next ');
                RunWindows3;
                UserFlag50 := TranFlag5;
                ProcessWindows3(2, 1, 32, 20);
                MoveCursor(2, 1);
                {$I+}write(output, Temp2); {$I-}
                LastKey := ReadKeyCode;
                if LastKey=10 then begin
                  inc(CallNum);
                end else begin
                  if LastKey>255 then begin
                    goto Branch;
                  end;
                  if (LastKey=8) and (Val7<>0) then begin
                    delete(Temp2, Val7, 1);
                    CallNum := 1;
                  end else begin
                    if (Val7<21) and (LastKey>31) then begin
                      Temp2 := Temp2+chr(WinPFlag9);
                      CallNum := 1;
                    end;
                  end;
                end;
                Branch: ;
                Temp2 := UpperText(Temp2);
                CloseWindow;
                RunWindows4;
                if Val7<>0 then begin
                  FidoFlag25 := 0;
                  while (CallNum<=Num6) and (FidoFlag25=0) do begin
                    if (pos(Temp2, UpperText(PField7(Total8)^.v[CallNum])))<>0 then begin
                      FidoFlag25 := 1;
                    end else begin
                      inc(CallNum);
                    end;
                  end;
                  if FidoFlag25<>0 then begin
                    Idx2 := CallNum;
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
              EngFlag6 := ImpoFlag7;
              RunWindows5;
            end;
          end;
          287: begin
            UpperTermEngDial(TrimRight(PField7(Total8)^.v[Idx2]), 0);
            ColourRect(1, Val3, 78, Val3, FileFlag14);
            RunSmartPad3(0);
          end;
          288: begin
            randomize;
            SetuNum4 := length(TrimRight(PField7(Total8)^.v[Idx2]));
            for CallNum := 1 to SetuNum4 do begin
              UpperTermEngDial(chr(PField4(Total8)^.v[Idx2][CallNum]), 0);
              WaitTicks(random(10) + 2);
              PutCellAttr(CallNumValue, Val3, FileFlag14);
            end;
            ColourRect(1, Val3, 78, Val3, FileFlag14);
            RunSmartPad3(0);
          end;
          275: begin
            UpperTermEngDial(TrimRight(copy(PField7(Total8)^.v[Idx2], Idx3, 78)), 0);
            ColourRect(Val4, Val3, 78, Val3, FileFlag14);
          end;
          276: begin
            UpperTermEngDial(TrimRight(copy(PField7(Total8)^.v[Idx2], 1, Idx3)), 0);
            ColourRect(1, Val3, Val4, Val3, FileFlag14);
          end;
          273: begin
            if (PField4(Total8)^.v[Idx2][Idx3])<>32 then begin
              CallNum := Idx3;
              while (CallNum>=1) and ((PField4(Total8)^.v[Idx2][CallNum])<>32) do begin
                dec(CallNum);
              end;
              inc(CallNum);
              PhonNum3 := CallNum;
              SetuNum4 := 1;
              while (PhonNum3<=78) and ((PField4(Total8)^.v[Idx2][PhonNum3])<>32) do begin
                inc(PhonNum3);
                inc(SetuNum4);
              end;
              dec(SetuNum4);
              UpperTermEngDial(copy(PField7(Total8)^.v[Idx2], CallNum, SetuNum4), 0);
              ColourRect(CallNumValue, Val3, (CallNum + SetuNum4) - 1, Val3, FileFlag14);
            end;
          end;
          368: begin
            TermUIAssignFileSend2;
          end;
          10: begin
            if GetWinPick3<>0 then begin
              UpperTermEngDial(TrimRight(PField7(Total8)^.v[Idx2])+#13, 0);
              ColourRect(1, Val3, 78, Val3, FileFlag14);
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
            ImpoFlag8 := 0;
            UserFlag2 := 0;
            RunConfig3('Note Files', PhonArea2, 'NOT', 0, ImpoFlag8Text);
            UserFlag2 := 1;
            if (ImpoFlag8<>0) and (ImpoFlag8Text<>SmarArea) then begin
              SmartPadAssignFileLine;
              SmarArea := ImpoFlag8Text;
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
              for CallNum := Num6 downto word(Idx2) + 1 do begin
                PField3(Total8)^[CallNum] := PField3(Total8)^[CallNum - 1];
              end;
              PField6(Total8)^.v[Idx2 + 1].v := PadRight(copy(PField7(Total8)^.v[CallNum], Idx3, 78), 78);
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
                DispatchWindows(3, Idx3 - 1, Val3, 78, Val3, 1, SetuFlag10);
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
                CallNum := Idx3;
                if TrimRight(copy(PField7(Total8)^.v[Idx2], Idx3, 78))<>'' then begin
                  if (PField4(Total8)^.v[Idx2][CallNum])=32 then begin
                    while (PField4(Total8)^.v[Idx2][CallNum])=32 do begin
                      delete(PField7(Total8)^.v[Idx2], CallNum, 1);
                    end;
                  end else begin
                    while (PField4(Total8)^.v[Idx2][CallNum])<>32 do begin
                      delete(PField7(Total8)^.v[Idx2], CallNum, 1);
                    end;
                  end;
                  PField6(Total8)^.v[Idx2].v := PadRight(PField7(Total8)^.v[Idx2], 78);
                  DrawSmartPad(Idx, Idx2);
                end;
              end else begin
                if LastKey=286 then begin
                  Val6 := PField4(Total8)^.v[Idx2][Idx3];
                  if ShowWindows(CentreCol - 20, 2, ConfFlag31, ConfFlag30, SetuFlag10, HostFlag27, Val6, 0)=27 then begin
                    LastKey := 4095;
                  end else begin
                    LastKey := Val6;
                  end;
                end;
                if LastKey<>4095 then begin
                  if SmarFlag2<>0 then begin
                    delete(PField7(Total8)^.v[Idx2], 78, 1);
                    insert(chr(WinPFlag9), PField6(Total8)^.v[Idx2].v, Idx3);
                    DispatchWindows(4, Val4, Val3, 78, Val3, 1, SetuFlag10);
                    WriteColourAt(Val4, Val3, SetuFlag10, chr(WinPFlag9));
                    inc(Idx3);
                    if Idx3>78 then begin
                      RunSmartPad3(1);
                      Idx3 := 1;
                    end;
                  end else begin
                    PField4(Total8)^.v[Idx2][Idx3] := WinPFlag9;
                    WriteColourAt(Val4, Val3, SetuFlag10, chr(WinPFlag9));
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
                DispatchWindows(3, Val4, Val3, 78, Val3, 1, SetuFlag10);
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
            CallNum := Idx - 1;
            dec(Idx, CallNum);
            dec(Idx2, CallNum);
            PaintSmartPad;
          end;
          373: begin
            RunSmartPad;
            CallNum := Temp - Idx;
            inc(Idx, CallNum);
            inc(Idx2, CallNum);
            if Idx2>Num6 then begin
              ProcessSmartPad;
            end else begin
              PaintSmartPad;
            end;
          end;
          316: begin
            for CallNum := Num6 downto word(Idx2) + 1 do begin
              PField3(Total8)^[CallNum] := PField3(Total8)^[CallNum - 1];
            end;
            PField6(Total8)^.v[Idx2].v := RepeatChar(32, 78);
            ProcessSmartPad;
          end;
          318: begin
            for CallNum := Num6 downto word(Idx2) + 1 do begin
              PField3(Total8)^[CallNum] := PField3(Total8)^[CallNum - 1];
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
            for SetuNum4 := 16 downto 1 do begin
              if TrimRight(DialBufBuffer[SetuNum4])<>'' then begin
                for CallNum := Num6 downto word(Idx2) + 1 do begin
                  PField3(Total8)^[CallNum] := PField3(Total8)^[CallNum - 1];
                end;
                PField6(Total8)^.v[Idx2].v := DialBufBuffer[SetuNum4];
              end;
            end;
            ProcessSmartPad;
          end;
          290: begin
            for SetuNum4 := WinPFlag2 downto 1 do begin
              if TrimRight(DialBufBuffer[SetuNum4])<>'' then begin
                for CallNum := Num6 downto word(Idx2) + 1 do begin
                  PField3(Total8)^[CallNum] := PField3(Total8)^[CallNum - 1];
                end;
                PField6(Total8)^.v[Idx2].v := DialBufBuffer[SetuNum4];
              end;
            end;
            ProcessSmartPad;
          end;
          302: begin
            if (ConfirmChoice('Delete the entire buffer ?', 0, 1)<>0) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then
  begin
              for CallNum := 1 to Num6 do begin
                PField6(Total8)^.v[CallNum].v := RepeatChar(32, 78);
              end;
              ProcessSmartPad;
            end;
          end;
          278: begin
            FileMgrClearBuffer(2);
            PaintSmartPad;
            if (ImpoFlag8<>0) and ((ConfirmChoice('Insert '+StrCaseCopyText3(ImpoFlag8Text)+' at cursor position', 0,
  1))<>0) then
begin
              assign(PhonStream, ImpoFlag8Text);
              {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
              reset(PhonStream);
              if ioresult=0 then begin
                {$I+}while ((byte(eof(PhonStream)))=0) and (Idx2<=Num6) do begin{$I-}
                  {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
                  for CallNum := Num6 downto word(Idx2) + 1 do begin
                    PField3(Total8)^[CallNum] := PField3(Total8)^[CallNum - 1];
                  end;
                  PField6(Total8)^.v[Idx2].v := PadRight(ImpoFlag8Text, 78);
                  inc(Idx2);
                end;
                {$I+}close(PhonStream); {$I-}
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
            if ImpoFlag8<>0 then begin
              RunFileView(ImpoFlag8Text, 0, 0, 0);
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
    EngFlag33 := Val9;
  end;
end;
end.
