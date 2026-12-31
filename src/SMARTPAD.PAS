{ SmartNote editor. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit SmartPad;
interface
uses Imports;
procedure RunSmartPad4;
implementation

{ Associate a path with PbFiArea18. }
procedure RunSmartPad4;
var
  Num: word;
  Addr: pointer;  { addr }
  Temp: shortint;  { temp }
  Temp2: TByteArray7;  { temp2 }
  Letter: char;  { letter }
  Temp3: TStr20;  { temp3 }
  Flag: boolean;  { boolean for RunSmartPad4 }
  Temp4: TFields absolute Temp2;
  Temp5: TFields2 absolute Temp2;
  Idx: integer absolute Temp2;
  Temp6: TFields5 absolute Temp2;
  Value: byte absolute Temp2;
  Value2: byte absolute Temp3;
  Temp7: TFields12 absolute Temp2;
  Total: longint absolute Temp2;

  { Associate a path with PbFiArea18. }
  procedure SmartPadAssignFile(Arg12: byte);
  var
    Temp8: string;  { argument to readln }

  begin
    Num := 0;
    fillchar(PByte(Addr)^, 41000, 0);                                 { Initialise the work area. }
    Temp4.f := 1;
    Temp5.f := 1;
    Idx := 1;
    if DgroArea26=0 then begin
      DgroArea26View := 'SMART';
    end;
    assign(PbFiArea18, ExpandEnv(PhonArea16)+DgroArea26View+'.NOT');
    settextbuf(PbFiArea18, FidoArea43, 4096);
    reset(PbFiArea18);
    if ioresult=0 then begin                                          { Check the file operation. }
      while not eof(PbFiArea18) and (Num<500) do begin
        if Num=0 then begin
          readln(PbFiArea18, Temp8);
          if (WordAt(Temp8, 1)='SMARTPAD:') or (WordAt(Temp8, 1)='SMARTNOTE:') then begin
            Temp4.f := LeadingNumber(WordAt(Temp8, 2));
            Temp5.f := LeadingNumber(WordAt(Temp8, 3));
            Idx := LeadingNumber(WordAt(Temp8, 4));
            SmarArea2 := WordAt(Temp8, 5)='I';
            readln(PbFiArea18, Temp8);
          end;
        end else begin
          readln(PbFiArea18, Temp8);                                  { Read through the end of the line. }
        end;
        inc(Num);
        PFields4(Addr)^.f[Num].a := PadRight(copy(Temp8, 1, 80), 80);
      end;
      close(PbFiArea18);
      NodeArea8 := ioresult;
    end;
    if Arg12<>0 then begin
      WriteColourAt(3, 0, UserArea27, PadRight(DgroArea26View+'.NOT', 12));
    end;
    Num := 500;
  end;


  { Write "SMARTNOTE:". }
  procedure SmartPadAssignFileLine;
  var
    Temp9: TStr79;  { ExpandEnv result }

  begin
    Temp9 := ExpandEnv(PhonArea16+DgroArea26View);
    if SetuArea59<>0 then begin
      if SetuArea60<>0 then begin
        assign(PbFiArea18, Temp9+'.2NT');                             { Associate the file with its DOS name. }
        erase(PbFiArea18View);
        NodeArea8 := ioresult;
        assign(PbFiArea18, Temp9+'.NBK');
        rename(PbFiArea18View, Temp9+'.2NT');
      end;
      assign(PbFiArea18, Temp9+'.NBK');
      erase(PbFiArea18View);
      NodeArea8 := ioresult;
      assign(PbFiArea18, Temp9+'.NOT');
      { Change the DOS filename. }
      rename(PbFiArea18View, ExpandEnv(PhonArea16+DgroArea26View)+'.NBK');
      NodeArea8 := ioresult;
    end;
    assign(PbFiArea18, Temp9+'.NOT');
    {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
    rewrite(PbFiArea18);
    if ioresult=0 then begin
      UserArea12 := Num;
      while (UserArea12>1) and (length(TrimRight(PFields4(Addr)^.f[UserArea12].a))=0) do begin
        dec(UserArea12);
      end;
      if SmarArea2 then begin
        Letter := chr(73);
      end else begin
        Letter := chr(79);
      end;
      {$I+}writeln(PbFiArea18, 'SMARTNOTE: '+LongStr(Temp4.f)+' '+LongStr(Temp5.f)+' '+LongStr(Idx)+' '+Letter+
    '       <ÍÄÄ Do not change this line'); {$I-}
      for CallArea4 := 1 to UserArea12 do begin
        {$I+}writeln(PbFiArea18, TrimRight(PFields4(Addr)^.f[CallArea4].a)); {$I-}
      end;
      {$I+}close(PbFiArea18); {$I-}
    end;
  end;


  { Call WriteColourAt. }
  procedure DrawSmartPad(Arg13: word; Arg12: word);
  var
    ArgView: byte absolute Arg13;

  begin
    { Display the text with its screen attribute. }
    WriteColourAt(1, ArgView, UserArea28, PadRight(PFields4(Addr)^.f[Arg12].a, 80));
  end;


  { Call ColourRect. }
  procedure PaintSmartPad;

  begin
    ColourRect(1, Temp6.f, 80, Temp6.f, ord(SetuArea17));
  end;


  { Call DrawSmartPad. }
  procedure RunSmartPad;

  begin
    DrawSmartPad(Temp4.f, Temp5.f);
  end;


  { Call RunSmartPad and PaintSmartPad. }
  procedure RunSmartPad2;

  begin
    if Temp4.f>1 then begin
      RunSmartPad;
      dec(Temp4.f);
      dec(Temp5.f);
      PaintSmartPad;
    end else if Temp5.f>1 then begin
      RunSmartPad;
      DispatchWindows(2, 1, 1, 80, Temp, 1, ord(UserArea28));
      dec(Temp5.f);
      DrawSmartPad(Temp4.f, Temp5.f);
      PaintSmartPad;
    end;
  end;


  { Call RunSmartPad and PaintSmartPad. }
  procedure RunSmartPad3(Arg12: byte);

  begin
    if Temp5.f<Num then begin
      if Temp>Temp4.f then begin
        if Arg12<>0 then begin
          RunSmartPad;
        end;
        inc(Temp4.f);
        inc(Temp5.f);
        PaintSmartPad;
      end else begin
        if Arg12<>0 then begin
          RunSmartPad;
        end;
        DispatchWindows(1, 1, 1, 80, Temp, 1, ord(UserArea28));
        inc(Temp5.f);
        DrawSmartPad(Temp4.f, Temp5.f);
        PaintSmartPad;
      end;
    end;
  end;


  { Update Temp5.f, Temp4.f, Idx2 and call WindowsUpdateWindows43. }
  procedure ProcessSmartPad;
  var
    Idx2: integer;
    Value3: byte absolute Idx2;

  begin
    if Temp5.f>Num then begin
      Temp5.f := Num;
    end;
    if Temp5.f<1 then begin
      Temp5.f := 1;
    end;
    if Temp4.f>Temp5.f then begin
      Temp4.f := Temp5.f;
    end else if Temp<Temp4.f then begin
      Temp4.f := Temp;
    end;
    if Temp4.f<1 then begin
      Temp4.f := 1;
    end;
    if Num=0 then begin
      WindowsUpdateWindows43(char(1), char(1), char(80), char(Temp), UserArea28, 32);
    end else begin
      for Idx2 := 1 to Temp do begin
        if Temp5.f-Temp4.f+Idx2<=Num then begin
          DrawSmartPad(Idx2, Temp5.f-Temp4.f+Idx2);
        end else begin
          WindowsUpdateWindows43(char(1), char(Value3), char(80), char(Value3), UserArea28, 32);
        end;
      end;
    end;
    PaintSmartPad;
  end;


  { Update Idx2, Temp4.f, Temp5.f and call ProcessSmartPad. }
  procedure ScanSmartPad;
  var
    Idx2: integer;

  begin
    Idx2 := Num;
    while (Idx2>1) and (length(TrimRight(PFields4(Addr)^.f[Idx2].a))=0) do begin
      dec(Idx2);
    end;
    if Temp5.f<Idx2 then begin
      if Temp<Idx2 then begin
        Temp4.f := Temp;
      end else begin
        Temp4.f := Idx2;
      end;
      Temp5.f := Idx2;
      ProcessSmartPad;
    end;
  end;


  { Update UserArea76 and call WriteAt. }
  procedure DrawSmartPad2;

  begin
    UserArea76 := UserArea27;
    if SmarArea2 then begin
      WriteAt(34, 0, 'INSERT');
    end else begin
      WriteAt(34, 0, '      ');
    end;
  end;


  { Update CallArea4 and call PItems2. }
  procedure ProcessSmartPad2;

  begin
    for CallArea4 := Temp5.f to Num-1 do begin
      PItems2(Addr)^[CallArea4] := PItems2(Addr)^[CallArea4+1];
    end;
    PFields4(Addr)^.f[Num].a := RepeatChar(32, 80);
    ProcessSmartPad;
  end;


  { Update CallArea4, Idx. }
  procedure ScanSmartPad2;

  begin
    CallArea4 := PFields7(Addr)^.f[Temp5.f].a;
    while (CallArea4>1) and (PFields8(Addr)^.f[Temp5.f][CallArea4]=' ') do begin
      dec(CallArea4);
    end;
    if CallArea4=1 then begin
      Idx := 1;
    end else begin
      Idx := CallArea4+1;
    end;
    if Idx>80 then begin
      Idx := 80;
    end;
  end;


  { Call WriteColourAt. }
  procedure DrawSmartPad3;
  var
    Idx2: integer;

  begin
    Idx2 := Num;
    while (Idx2>1) and (length(TrimRight(PFields4(Addr)^.f[Idx2].a))=0) do begin
      dec(Idx2);
    end;
    if Idx2<Temp5.f then begin
      Idx2 := Temp5.f;
    end;
    WriteColourAt(25, 0, UserArea27, PadRight(LongStr(Idx2), 3));     { Display the text with its screen attribute. }
    WriteColourAt(21, 0, UserArea27, NumberField(Temp5.f, 3));
  end;


  { Allocate storage for Addr2. }
  procedure SmartPadAllocBufferSearch;
  var
    Temp10: TByteArray14;  { temp10 }
    Temp11: TByteArray30;  { argument to FindNext }
    Value4: byte;
    Value5: byte;
    Addr2: pointer;  { argument to getmem }
    Temp12: TStr13 absolute Temp10;

  begin
    if memavail<4349 then begin                                       { Check available heap space. }
      exit;
    end;
    SetuArea8 := 1;
    LastKey := TermKeysGetTermKeys30(SmarArea4, 'Turbo Search', 30, SetuArea);
    SetuArea8 := 0;
    if (SmarArea4=0) or (LastKey=27) then begin
      LastKey := 0;
    end else begin
      SmartPadAssignFileLine;
      getmem(Addr2, 253);                                             { Allocate the work area. }
      fillchar(PByte(Addr2)^, 253, 0);
      OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea26, UserArea28, 1, 0, UserArea27,
  ' Searching for '''+SmarArea4Text+''' ');
      UserArea76 := UserArea26;
      ProcessWindows(11, 1, 11, 23, ord(DialArea4));
      WriteAt(11, 0, 'Â');
      WriteAt(11, 24, 'Á');
      Value4 := 0;
      Value5 := 0;
      LastKey := 0;
      FindFirst(ExpandEnv(PhonArea16)+'*.NOT', 32, Temp11);           { Start the directory search. }
      while (DosStatus=0) and (not GetScreSave and (Value5=0)) do begin
        DgroArea26View := ApmiApmoGetApmiApmo7(Temp12);
        SmartPadAssignFile(0);
        for CallArea4 := 1 to Num do begin
          UserArea12 := pos(SmarArea4Text, UpdateApmiApmo4(PFields4(Addr)^.f[CallArea4].a));
          if UserArea12<>0 then begin
            inc(Value4);
            PItems5(Addr2)^[Value4].a := DgroArea26View;
            PFields11(Addr2)^.f[Value4].a := CallArea4;
            { Display the text with its screen attribute. }
            WriteColourAt(2, Value4, UserArea28, PadRight(DgroArea26View, 8));
            PbFiArea2 := PFields4(Addr)^.f[CallArea4].a;
            if UserArea12>65 then begin
              PbFiArea2 := copy(PFields4(Addr)^.f[CallArea4].a, 14, 65);
              dec(UserArea12, 13);
            end else begin
              PbFiArea2 := copy(PFields4(Addr)^.f[CallArea4].a, 1, 65);
            end;
            WriteColourAt(13, Value4, SetuArea17, PbFiArea2);
            ColourRect(UserArea12+12, Value4, UserArea12+11+SmarArea4, Value4, ord(ModeArea37));
            if Value4=23 then begin
              Value5 := 1;
              CallArea4 := Num;
            end;
          end;
        end;
        FindNext(Temp11);                                             { Continue the directory search. }
      end;
      FileArea19 := chr(1);
      if Value4=0 then begin
        TermKeysUpdateTermKeys19('No matches', 1);
      end else if Value4=1 then begin
        LastKey := 13;
      end else begin
        SetHelpTopic('TERMINAT.HLP', '^bAlt-Z^n');
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        { Check the keyboard input. }
        LastKey := PickItem(1, Value4, FileArea19, ord(ModeArea38), 2, 9, 2);
        if SetuArea10=139 then begin
          ShowDialogsConfiguration;
          LastKey := 27;
        end;
      end;
      CloseWindow;
      if LastKey=13 then begin
        DgroArea26View := PItems5(Addr2)^[ord(FileArea19)].a;
        SmartPadAssignFile(1);
        Temp5.f := PFields11(Addr2)^.f[ord(FileArea19)].a;
        Temp4.f := 10;
      end;
      freemem(Addr2, 253);                                            { Return the work area to the heap. }
      ProcessSmartPad;
      LastKey := 0;
    end;
  end;


  { Associate a path with PbFiArea18. }
  procedure SmartPadWriteCursor(Arg12: string);

  begin
    TermEngWriteWrite10(StrUtilGetStrUtil45(Arg12, [126], '~~'), 0);
  end;


begin
  if maxavail<49192 then begin                                        { Check the largest free heap block. }
    TermKeysUpdateTermKeys19('Need more memory for SmartNote', 1);
  end else begin
    Flag := EngArea33;
    EngArea33 := false;
    SmarArea := 1;
    OpenWindow(ord(ScreenCols)-79, 1, ScreenCols, char(25), UserArea26, UserArea28, 6, 0, UserArea27, ' SmartNote ');
    Temp := 23;
    WriteColourAt(1, 0, UserArea26, SmarArea3+RepeatChar(32, 14)+UserArea11);
    ColourRect(2, 0, 15, 0, ord(UserArea27));
    { Display the text with its screen attribute. }
    WriteColourAt(19, 0, UserArea26, SmarArea3+'    /    '+UserArea11);
    ColourRect(20, 0, 28, 0, ord(UserArea27));
    WriteColourAt(32, 0, UserArea26, SmarArea3+'        '+UserArea11);
    ColourRect(33, 0, 40, 0, ord(UserArea27));
    WriteColourAt(1, 24, UserArea26, SmarArea3+PadRight(
    ' F1úHelp  Alt- SúSend  GúGrabbed  IúImport  LúLoad  EúEdit  CúClear  FúFind', 76)+UserArea11);
    ColourRect(2, 24, 77, 24, ord(UserArea27));
    RunWindows5;
    getmem(Addr, 41000);
    SmartPadAssignFile(1);
    DrawSmartPad2;
    ProcessSmartPad;
    repeat
      SetHelpTopic('TERMINAT.HLP', '^hAlt-A^n');                      { Select help for this screen. }
      DrawSmartPad3;
      UpdateOpCrt5(Value, Temp6.f);
      FileArea10 := 0;
      if SetuArea78<>0 then begin
        MouseDrvUpdateMouseDrv16;
      end;
      StartClock(6);
      while not GetMouseDrv3 and not GetScreSave do begin
        if (EngArea51>0) and (EngArea51<ElapsedSecs(6)) then begin
          TermScrUpdateTermScr15(1, 1, 1);
        end;
        TaskEnvUpdateTaskEnv5;
      end;
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;                               { Check the keyboard input. }
      end else if GetMouseDrv then begin
        LastKey := GetMouseDrv2;
      end;
      if LastKey=60928 then begin
        LastKey := 27;
      end else if LastKey=61184 then begin
        if FileArea28=#1 then begin
          LastKey := 329;
        end else if FileArea28=ScreenRows then begin
          LastKey := 337;                                             { Check the keyboard input. }
        end else begin
          dec(FileArea28);
          if (ord(FileArea28)<=Num) and (ord(FileArea28)<=Temp) then begin
            if ord(FileArea28)<Temp4.f then begin
              dec(Temp5.f, Temp4.f-ord(FileArea28));
              dec(Temp4.f, Temp4.f-ord(FileArea28));
            end else if ord(FileArea28)>Temp4.f then begin
              inc(Temp5.f, ord(FileArea28)-Temp4.f);
              inc(Temp4.f, ord(FileArea28)-Temp4.f);
            end;
            LastKey := 0;                                             { Check the keyboard input. }
            Idx := ord(FileArea27);
          end;
        end;
      end;
      if SetuArea78<>0 then begin
        MouseDrvUpdateMouseDrv17;
      end;
      FileArea10 := 1;
      if LastKey<>27 then begin
        case LastKey of                                               { Check the keyboard input. }
          315: begin
            SetupIntlUpdateSetupIntl15;
          end;
          293: begin
            WinPArea4 := char(Idx+1);
            WinPArea5 := Temp4.f+1;
            RunWinPick3;
          end;
          289: begin
            if SetuArea10=139 then begin
              ShowDialogsConfiguration;
            end else begin
              CallArea4 := 1;
              ImpoArea := EngArea4;
              EngArea4 := false;
              Value2 := 0;
              LastKey := 0;                                           { Check the keyboard input. }
              repeat
                OpenWindow(CentreCol-12, 10, char(CentreCol+12), char(12), ProtArea10, ProtArea10, 3, 1, ScrArea17,
  ' Speed search ');
                WriteColourAt(3, 2, ProtArea10, ' Ctrl-Enter = Next ');
                RunWindows3;
                UserArea76 := NodeArea11;
                ProcessWindows3(2, 1, 32, 20);
                UpdateOpCrt5(2, 1);
                {$I+}write(StdOutput, Temp3); {$I-}
                LastKey := ScreSaveGetScreSave;
                if LastKey=10 then begin                              { Check the keyboard input. }
                  inc(CallArea4);
                end else if LastKey>255 then begin
                end else if (LastKey=8) and (Value2<>0) then begin
                  delete(Temp3, Value2, 1);
                  CallArea4 := 1;
                end else if (Value2<21) and (LastKey>31) then begin
                  Temp3 := Temp3+LastKeyCh;
                  CallArea4 := 1;
                end;
                Temp3 := UpdateApmiApmo4(Temp3);
                CloseWindow;
                RunWindows4;
                if Value2<>0 then begin
                  FidoArea18 := false;
                  while (CallArea4<=Num) and not FidoArea18 do begin
                    { Locate the text in the string. }
                    if pos(Temp3, UpdateApmiApmo4(PFields4(Addr)^.f[CallArea4].a))<>0 then begin
                      FidoArea18 := true;
                    end else begin
                      inc(CallArea4);
                    end;
                  end;
                  if FidoArea18 then begin
                    Temp5.f := CallArea4;
                    if Num<=Temp then begin
                      Temp4.f := Temp5.f;
                    end else if Temp<=Num-Temp5.f then begin
                      Temp4.f := 1;
                    end else begin
                      Temp4.f := Temp-(Num-Temp5.f);
                    end;
                    ProcessSmartPad;
                  end;
                end;
              { Check the keyboard input. }
              until (LastKey=13) or ((LastKey=27) or ((LastKey=328) or ((LastKey=336) or (Value2=0))));
              if LastKey<>13 then begin
                LastKey := 0;
              end;
              EngArea4 := ImpoArea;
              RunWindows5;
            end;
          end;
          287: begin
            SmartPadWriteCursor(TrimRight(PFields4(Addr)^.f[Temp5.f].a));
            ColourRect(1, Temp6.f, 80, Temp6.f, ord(ModeArea37));
            RunSmartPad3(0);
          end;
          288: begin
            randomize;
            UserArea12 := length(TrimRight(PFields4(Addr)^.f[Temp5.f].a));
            for CallArea4 := 1 to UserArea12 do begin
              SmartPadWriteCursor(PFields8(Addr)^.f[Temp5.f][CallArea4]);
              WaitTicks(random(10)+1+1);
              PutCellAttr(ord(CallArea4Ch), Temp6.f, ModeArea37);
            end;
            ColourRect(1, Temp6.f, 80, Temp6.f, ord(ModeArea37));
            RunSmartPad3(0);
          end;
          275: begin
            SmartPadWriteCursor(TrimRight(copy(PFields4(Addr)^.f[Temp5.f].a, Idx, 80)));
            ColourRect(Value, Temp6.f, 80, Temp6.f, ord(ModeArea37));
          end;
          276: begin
            SmartPadWriteCursor(TrimRight(copy(PFields4(Addr)^.f[Temp5.f].a, 1, Idx)));
            ColourRect(1, Temp6.f, Value, Temp6.f, ord(ModeArea37));
          end;
          273: begin
            if PFields8(Addr)^.f[Temp5.f][Idx]<>' ' then begin
              CallArea4 := Idx;
              while (CallArea4>=1) and (PFields8(Addr)^.f[Temp5.f][CallArea4]<>' ') do begin
                dec(CallArea4);
              end;
              inc(CallArea4);
              PbFiArea := CallArea4;
              UserArea12 := 1;
              while (PbFiArea<=80) and (PFields8(Addr)^.f[Temp5.f][PbFiArea]<>' ') do begin
                inc(PbFiArea);
                inc(UserArea12);
              end;
              dec(UserArea12);
              SmartPadWriteCursor(copy(PFields4(Addr)^.f[Temp5.f].a, CallArea4, UserArea12));
              ColourRect(ord(CallArea4Ch), Temp6.f, CallArea4+UserArea12-1, Temp6.f, ord(ModeArea37));
            end;
          end;
          368: begin
            SetHistory;
          end;
          10: begin
            if WinPickGetWinPick19 then begin
              SmartPadWriteCursor(TrimRight(PFields4(Addr)^.f[Temp5.f].a)+#13);
              ColourRect(1, Temp6.f, 80, Temp6.f, ord(ModeArea37));
              RunSmartPad3(0);
            end;
          end;
          376: begin
            PFields4(Addr)^.f[Temp5.f].a := UpdateApmiApmo4(PFields4(Addr)^.f[Temp5.f].a);
            DrawSmartPad(Temp4.f, Temp5.f);
            PaintSmartPad;
          end;
          377: begin
            PFields4(Addr)^.f[Temp5.f].a := UpdateApmiApmo3(PFields4(Addr)^.f[Temp5.f].a);
            DrawSmartPad(Temp4.f, Temp5.f);
            PaintSmartPad;
          end;
          294: begin
            PbFiArea2Ch := chr(0);
            UserArea6 := 0;
            ModemEdUpdateModemEd21('Note Files', PhonArea16, 'NOT', 0, PbFiArea2);
            UserArea6 := 1;
            if (PbFiArea2Ch<>#0) and (PbFiArea2<>DgroArea26View) then begin
              SmartPadAssignFileLine;
              DgroArea26View := PbFiArea2;
              SmartPadAssignFile(1);
              ProcessSmartPad;
            end;
          end;
          274: begin
            SmartPadAssignFileLine;
            ReportDialogsEditor(PhonArea16+DgroArea26View+'.NOT'+GetLine(Temp5.f+1));
            SmartPadAssignFile(1);
            ProcessSmartPad;
          end;
          13: begin
            if SmarArea2 then begin
              for CallArea4 := Num downto Temp5.f+1 do begin
                PItems2(Addr)^[CallArea4] := PItems2(Addr)^[CallArea4-1];
              end;
              { Extract the required part of the string. }
              PFields4(Addr)^.f[Temp5.f+1].a := PadRight(copy(PFields4(Addr)^.f[CallArea4].a, Idx, 80), 80);
              delete(PFields4(Addr)^.f[Temp5.f].a, Idx, 80);
              PFields4(Addr)^.f[Temp5.f].a := PadRight(PFields4(Addr)^.f[Temp5.f].a, 80);
              Idx := 1;
              ProcessSmartPad;
              RunSmartPad3(1);
            end else begin
              Idx := 1;
              RunSmartPad3(1);
            end;
          end;
          8: begin
            if (Idx<>1) or (Temp5.f<>1) then begin
              if Idx=1 then begin
                if length(TrimRight(PFields4(Addr)^.f[Temp5.f].a))=0 then begin
                  ProcessSmartPad2;
                end;
                RunSmartPad2;
                ScanSmartPad2;
              end else begin
                DispatchWindows(3, Idx-1, Temp6.f, 80, Temp6.f, 1, ord(SetuArea17));
                delete(PFields4(Addr)^.f[Temp5.f].a, Idx-1, 1);       { Remove characters from the string. }
                PFields4(Addr)^.f[Temp5.f].a := PadRight(PFields4(Addr)^.f[Temp5.f].a, 80);
                dec(Idx);
              end;
            end;
          end;
          286, 16..255: begin
            if WinPickGetWinPick19 and (LastKey=25) then begin
              ProcessSmartPad2;
            end else if WinPickGetWinPick19 and (LastKey=20) then begin
              CallArea4 := Idx;
              { Extract the required part of the string. }
              if length(TrimRight(copy(PFields4(Addr)^.f[Temp5.f].a, Idx, 80)))<>0 then begin
                if PFields8(Addr)^.f[Temp5.f][CallArea4]=' ' then begin
                  while PFields8(Addr)^.f[Temp5.f][CallArea4]=' ' do begin
                    delete(PFields4(Addr)^.f[Temp5.f].a, CallArea4, 1);
                  end;
                end else begin
                  while PFields8(Addr)^.f[Temp5.f][CallArea4]<>' ' do begin
                    delete(PFields4(Addr)^.f[Temp5.f].a, CallArea4, 1);
                  end;
                end;
                PFields4(Addr)^.f[Temp5.f].a := PadRight(PFields4(Addr)^.f[Temp5.f].a, 80);
                DrawSmartPad(Temp4.f, Temp5.f);
                PaintSmartPad;
              end;
            end else begin
              if LastKey=286 then begin                               { Check the keyboard input. }
                Letter := PFields8(Addr)^.f[Temp5.f][Idx];
                if WinPickGetAscii(CentreCol-20, 2, ord(ModeArea38), UserArea26, SetuArea17, ord(UserArea27), Letter, 0)=
  27 then begin
                  LastKey := 4095;
                end else begin
                  LastKey := ord(Letter);
                end;
              end;
              if LastKey<>4095 then begin
                if SmarArea2 then begin
                  delete(PFields4(Addr)^.f[Temp5.f].a, 80, 1);        { Remove characters from the string. }
                  insert(LastKeyCh, PFields4(Addr)^.f[Temp5.f].a, Idx);
                  DispatchWindows(4, Value, Temp6.f, 80, Temp6.f, 1, ord(SetuArea17));
                  WriteColourAt(Value, Temp6.f, SetuArea17, LastKeyCh);
                  inc(Idx);
                  if Idx>80 then begin
                    RunSmartPad3(1);
                    Idx := 1;
                  end;
                end else begin
                  PFields8(Addr)^.f[Temp5.f][Idx] := LastKeyCh;
                  { Display the text with its screen attribute. }
                  WriteColourAt(Value, Temp6.f, SetuArea17, LastKeyCh);
                  inc(Idx);
                  if Idx>80 then begin
                    RunSmartPad3(1);
                    Idx := 1;
                  end;
                end;
              end;
            end;
          end;
          339: begin
            if length(TrimRight(PFields4(Addr)^.f[Temp5.f].a))=0 then begin
              ProcessSmartPad2;
            end else if length(TrimRight(copy(PFields4(Addr)^.f[Temp5.f].a, Idx, 80)))=0 then begin
              Idx := 1;
            end else begin
              delete(PFields4(Addr)^.f[Temp5.f].a, Idx, 1);           { Remove characters from the string. }
              PFields4(Addr)^.f[Temp5.f].a := PFields4(Addr)^.f[Temp5.f].a+' ';
              DispatchWindows(3, Value, Temp6.f, 80, Temp6.f, 1, ord(SetuArea17));
            end;
          end;
          338: begin
            SmarArea2 := not SmarArea2;
            DrawSmartPad2;
          end;
          328: begin
            RunSmartPad2;
          end;
          336: begin
            RunSmartPad3(1);
          end;
          388: begin
            if Temp5.f>1 then begin
              Temp7.f := 65537;
              ProcessSmartPad;
            end;
          end;
          374: begin
            ScanSmartPad;
          end;
          329: begin
            if Temp5.f>1 then begin
              if Temp<Temp5.f then begin
                dec(Temp5.f, Temp);
              end else begin
                Temp5.f := 1;
              end;
              Temp4.f := 1;
              ProcessSmartPad;
            end;
          end;
          337: begin
            if Temp5.f<Num then begin
              inc(Temp5.f, Temp);
              if Temp5.f>Num then begin
                Temp5.f := Num;
              end;
              if Temp<Num then begin
                Temp4.f := Temp;
              end else begin
                Temp4.f := Num;
              end;
              ProcessSmartPad;
            end;
          end;
          327: begin
            Idx := 1;
          end;
          335: begin
            ScanSmartPad2;
          end;
          331: begin
            dec(Idx);
            if Idx<1 then begin
              Idx := 80;
            end;
          end;
          333: begin
            inc(Idx);
            if Idx>80 then begin
              Idx := 1;
            end;
          end;
          372: begin
            inc(Idx);
            while (PFields8(Addr)^.f[Temp5.f][Idx]<>' ') and (Idx<79) do begin
              inc(Idx);
            end;
            while (PFields8(Addr)^.f[Temp5.f][Idx]=' ') and (Idx<79) do begin
              inc(Idx);
            end;
            if Idx<1 then begin
              Idx := 1;
            end else if Idx>80 then begin
              RunSmartPad3(1);
              Idx := 1;
            end;
          end;
          371: begin
            if Total<>65537 then begin
              dec(Idx);
              if PFields8(Addr)^.f[Temp5.f][Idx]=' ' then begin
                while (PFields8(Addr)^.f[Temp5.f][Idx]=' ') and (Idx>1) do begin
                  dec(Idx);
                end;
              end;
              while (PFields8(Addr)^.f[Temp5.f][Idx]<>' ') and (Idx>1) do begin
                dec(Idx);
              end;
              if Idx<1 then begin
                RunSmartPad2;
                ScanSmartPad2;
              end else if Idx>1 then begin
                inc(Idx);
              end;
            end;
          end;
          375: begin
            RunSmartPad;
            CallArea4 := Temp4.f-1;
            dec(Temp4.f, CallArea4);
            dec(Temp5.f, CallArea4);
            PaintSmartPad;
          end;
          373: begin
            RunSmartPad;
            CallArea4 := Temp-Temp4.f;
            inc(Temp4.f, CallArea4);
            inc(Temp5.f, CallArea4);
            if Temp5.f>Num then begin
              ProcessSmartPad;
            end else begin
              PaintSmartPad;
            end;
          end;
          316: begin
            for CallArea4 := Num downto Temp5.f+1 do begin
              PItems2(Addr)^[CallArea4] := PItems2(Addr)^[CallArea4-1];
            end;
            PFields4(Addr)^.f[Temp5.f].a := RepeatChar(32, 80);
            ProcessSmartPad;
          end;
          318: begin
            for CallArea4 := Num downto Temp5.f+1 do begin
              PItems2(Addr)^[CallArea4] := PItems2(Addr)^[CallArea4-1];
            end;
            PFields4(Addr)^.f[Temp5.f].a := PFields4(Addr)^.f[Temp5.f+1].a;
            ProcessSmartPad;
          end;
          320: begin
            delete(PFields4(Addr)^.f[Temp5.f].a, Idx, 80);            { Remove characters from the string. }
            PFields4(Addr)^.f[Temp5.f].a := PadRight(PFields4(Addr)^.f[Temp5.f].a, 80);
            DrawSmartPad(Temp4.f, Temp5.f);
            PaintSmartPad;
          end;
          279: begin
            for UserArea12 := 16 downto 1 do begin
              if length(TrimRight(CnstArea31View[UserArea12]))<>0 then begin
                for CallArea4 := Num downto Temp5.f+1 do begin
                  PItems2(Addr)^[CallArea4] := PItems2(Addr)^[CallArea4-1];
                end;
                PFields4(Addr)^.f[Temp5.f].a := CnstArea31View[UserArea12];
              end;
            end;
            ProcessSmartPad;
          end;
          290: begin
            for UserArea12 := WinPArea3 downto 1 do begin
              for CallArea4 := Num downto Temp5.f+1 do begin
                PItems2(Addr)^[CallArea4] := PItems2(Addr)^[CallArea4-1];
              end;
              PFields4(Addr)^.f[Temp5.f].a := CnstArea31View[UserArea12];
            end;
            ProcessSmartPad;
          end;
          302: begin
            if ConfirmChoice('Delete the entire buffer ?', 0, 1) and ConfirmChoice('Are you sure ?', 0, 0) then begin
              for CallArea4 := 1 to Num do begin
                PFields4(Addr)^.f[CallArea4].a := RepeatChar(32, 80);
              end;
              ProcessSmartPad;
            end;
          end;
          278: begin
            ChangeFileMgr(2);
            PaintSmartPad;
            if (PbFiArea2Ch<>#0) and ConfirmChoice('Insert '+ApmiApmoGetApmiApmo6(PbFiArea2)+' at cursor position', 0, 1)
  then begin
              assign(PbFiArea18, PbFiArea2);                          { Associate the file with its DOS name. }
              {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
              reset(PbFiArea18);
              if ioresult=0 then begin
                {$I+}while not eof(PbFiArea18) and (Temp5.f<=Num) do begin{$I-}
                  {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
                  for CallArea4 := Num downto Temp5.f+1 do begin
                    PItems2(Addr)^[CallArea4] := PItems2(Addr)^[CallArea4-1];
                  end;
                  PFields4(Addr)^.f[Temp5.f].a := PadRight(PbFiArea2, 80);
                  inc(Temp5.f);
                end;
                {$I+}close(PbFiArea18); {$I-}
              end;
            end;
            ProcessSmartPad;
          end;
          300: begin
            SmartPadAllocBufferSearch;
          end;
          292: begin
            TermKeysUpdateDirectory(PhonArea16, SwapMode);
          end;
          303: begin
            ChangeFileMgr(2);
            if PbFiArea2Ch<>#0 then begin
              FileViewGetFileView3(PbFiArea2, 0, false, 0);
            end;
            LastKey := 0;                                             { Check the keyboard input. }
          end;
        end;
      end;
    until (LastKey=27) or (LastKey=301);
    LastKey := 0;
    SmartPadAssignFileLine;
    freemem(Addr, 41000);
    CloseWindow;
    SmarArea := 0;
    EngArea33 := Flag;
  end;
end;

end.
