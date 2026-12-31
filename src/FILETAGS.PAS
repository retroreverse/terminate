{ File tagging. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FileTags;
interface
uses Imports;
procedure DrawFileTags;
procedure RunFileTags3(Arg3: byte);
procedure ShowFileTagsScreen;
procedure FileTagsUpdateFileTags10(Arg3: byte);
procedure RunFileTags5(Arg3: boolean);
implementation

{ Update UserArea76, CallArea4, FileArea24Count and call WriteAt. }
procedure DrawFileTags;

begin
  UserArea76 := SetuArea17;
  WriteAt(15, 21, NumberField(word(FileArea23), 3));
  for CallArea4 := 1 to 23 do begin
    UserArea76 := SetuArea17;
    WriteAt(21, ord(CallArea4Ch), PadRight(CnstArea98View[CallArea4+0].a, 12));
    WriteAt(36, ord(CallArea4Ch), PadRight(CnstArea98View[CallArea4+23].a, 12));
    WriteAt(51, ord(CallArea4Ch), PadRight(CnstArea98View[CallArea4+46].a, 12));
    WriteAt(66, ord(CallArea4Ch), PadRight(CnstArea98View[CallArea4+69].a, 12));
    if CnstArea97View[CallArea4+0].a then begin
      { Display the text with its screen attribute. }
      WriteColourAt(20, ord(CallArea4Ch), ModeArea37, FileArea29);
    end else begin
      WriteColourAt(20, ord(CallArea4Ch), UserArea28, ' ');
    end;
    if CnstArea97View[CallArea4+23].a then begin
      WriteColourAt(35, ord(CallArea4Ch), ModeArea37, FileArea29);
    end else begin
      WriteColourAt(35, ord(CallArea4Ch), UserArea28, ' ');
    end;
    if CnstArea97View[CallArea4+46].a then begin
      { Display the text with its screen attribute. }
      WriteColourAt(50, ord(CallArea4Ch), ModeArea37, FileArea29);
    end else begin
      WriteColourAt(50, ord(CallArea4Ch), UserArea28, ' ');
    end;
    if CnstArea97View[CallArea4+69].a then begin
      WriteColourAt(65, ord(CallArea4Ch), ModeArea37, FileArea29);
    end else begin
      WriteColourAt(65, ord(CallArea4Ch), UserArea28, ' ');
    end;
  end;
  if (FileArea24=0) or (FileArea25=0) then begin
    FileArea24Count := 65557;
  end;
end;


{ Associate a path with PbFiArea18. }
procedure RunFileTags3(Arg3: byte);
var
  Temp: TStr21;  { temp }
  Value: byte;
  Temp2: TByteArray1;  { temp2 }
  Num: word;
  Addr: pointer;  { addr }
  Value2: byte absolute Temp;

  { Dispatch on LastKey and call TermKeysUpdateTermKeys18, StartClock. }
  procedure RunFileTags2(Arg14: byte);
  var
    Value3: byte;
    Idx: TByteArray1;
    Total: longint;  { total }
    Value4: byte;
    Idx2: integer absolute Total;
    Temp3: TFields6 absolute Total;
    Temp4: TFields7 absolute Total;

    { Update UserArea76 and call WriteAt. }
    procedure DrawFileTags2(Arg15: word; Arg16: word);
    var
      ArgView: byte absolute Arg15;

    begin
      if PItems(Addr)^[Arg16].a then begin
        UserArea76 := SetuArea17;
      end else begin
        UserArea76 := UserArea28;
      end;
      WriteAt(1, ArgView, PadRight(PFields5(Addr)^.f[Arg16].a, 80));
    end;


    { Update UserArea76, Idx2, Temp3.f and call DrawFileTags2. }
    procedure ProcessFileTags;

    begin
      UserArea76 := UserArea28;
      if Idx2<1 then begin
        Idx2 := 1;
      end else if Idx2>Num then begin
        Idx2 := Num;
      end;
      if Temp3.f>Idx2 then begin
        Temp3.f := Idx2;
      end else if Value3<Temp3.f then begin
        Temp3.f := Value3;
      end;
      if Temp3.f<1 then begin
        Temp3.f := 1;
      end;
      for CallArea4 := 1 to Value3 do begin
        if Num>=Idx2-Temp3.f+CallArea4 then begin
          DrawFileTags2(CallArea4, Idx2-Temp3.f+CallArea4);
        end else begin
          WindowsUpdateWindows43(char(1), char(CallArea4+1), char(80), CallArea4Ch, UserArea28, 32);
        end;
      end;
    end;


    { Update Idx3, Arg16, Idx4 and call UpperFileTags. }
    procedure RunFileTags(Arg15: integer; Arg16: integer);
    var
      Idx3: integer;
      Idx4: integer;
      Idx5: integer;
      Num2: word;

      { Update PbFiArea2, Idx3, Arg16 and call PFields5. }
      procedure UpperFileTags(Arg17: word; Arg18: word);

      begin
        PbFiArea2 := PFields5(Addr)^.f[Arg17].a;
        PFields5(Addr)^.f[Arg17].a := PFields5(Addr)^.f[Arg18].a;
        PFields5(Addr)^.f[Arg18].a := PbFiArea2;
      end;


    begin
      Idx3 := (Arg16-Arg15) div 2;
      Arg16 := Arg16-Arg15+1;
      while Idx3>0 do begin
        for Idx4 := Idx3+1 to Arg16 do begin
          Idx5 := Idx4-Idx3;
          while Idx5>0 do begin
            Num2 := Idx5+Idx3;
            if UpdateApmiApmo4(WordAt(PFields5(Addr)^.f[Idx5+Arg15-1].a, 1))<=UpdateApmiApmo4(WordAt(PFields5(
  Addr)^.f[Num2+word(
    Arg15)-1].a, 1)) then begin
              Idx5 := 0;
            end else begin
              UpperFileTags(Idx5+Arg15-1, Num2+word(Arg15)-1);
              Idx5 := Idx5-Idx3;
            end;
          end;
        end;
        Idx3 := Idx3 div 2;
      end;
    end;


    { Associate a path with PbFiArea18. }
    procedure FileTagsAllocBufferFiles;

    begin
      if Idx2<Num then begin
        if Value3>Temp3.f then begin
          inc(Temp3.f);
          inc(Idx2);
        end else begin
          DispatchWindows(1, 1, 1, 80, Value3, 1, ord(UserArea28));
          inc(Idx2);
          DrawFileTags2(Temp3.f, Idx2);
        end;
      end;
    end;


  begin
    if (Num>1) and ConfirmChoice('Sort list', 0, 1) then begin
      TermKeysUpdateTermKeys18('Sorting');
      StartClock(6);                                                  { Mark the start of the interval. }
      RunFileTags(1, Num);
      CloseWindow;
    end;
    Value3 := ord(ScreenRows)-1;
    Temp3.f := 1;
    Idx2 := 1;
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), ScreenRows, UserArea26, UserArea28, 0, 0, UserArea27, '');
    WriteColourAt(1, ord(ScreenRows), NodeArea11, PadRight(' Space to choose,  Esc to Exit, +-* Tag.All, Total found: '+
  LongStr(
    Num), 80));
    ProcessFileTags;
    repeat
      UserArea76 := UserArea28;
      ColourRect(1, Temp4.f, length(WordAt(PFields5(Addr)^.f[Idx2].a, 1)), Temp4.f, ord(ModeArea38));
      UpdateOpCrt5(1, Temp4.f);
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
      SetHelpTopic('FILETAGG.HLP', '^hTag from list^n');
      DrawFileTags2(Temp3.f, Idx2);
      if LastKey<>27 then begin
        case LastKey of
          315: begin
            SetupIntlUpdateSetupIntl15;
          end;
          328: begin
            if Temp3.f>1 then begin
              dec(Temp3.f);
              dec(Idx2);
            end else if Idx2>1 then begin
              DispatchWindows(2, 1, 1, 80, Value3, 1, ord(UserArea28));
              dec(Idx2);
              DrawFileTags2(Temp3.f, Idx2);
            end;
          end;
          336: begin
            FileTagsAllocBufferFiles;
          end;
          327: begin
            if Idx2>1 then begin
              Temp3.f := 1;
              Idx2 := 1;
              ProcessFileTags;
            end;
          end;
          335: begin
            if Idx2<Num then begin
              if Value3<Num then begin
                Temp3.f := Value3;
              end else begin
                Temp3.f := Num;
              end;
              Idx2 := Num;
              ProcessFileTags;
            end;
          end;
          329: begin
            if Idx2>1 then begin
              dec(Idx2, Value3);
              Temp3.f := 1;
              ProcessFileTags;
            end;
          end;
          337: begin
            if Idx2<Num then begin
              Temp3.f := Value3;
              inc(Idx2, Value3);
              ProcessFileTags;
            end;
          end;
          43: begin
            if Num>0 then begin
              for CallArea4 := 1 to Num do begin
                PItems(Addr)^[CallArea4].a := true;
              end;
              ProcessFileTags;
            end;
          end;
          45: begin
            if Num>0 then begin
              for CallArea4 := 1 to Num do begin
                PItems(Addr)^[CallArea4].a := false;
              end;
              ProcessFileTags;
            end;
          end;
          42: begin
            if Num>0 then begin
              for CallArea4 := 1 to Num do begin
                PItems(Addr)^[CallArea4].a := not PItems(Addr)^[CallArea4].a;
              end;
              ProcessFileTags;
            end;
          end;
          13, 32: begin
            if SetuArea10=139 then begin
              ShowDialogsConfiguration;
            end else begin
              PItems(Addr)^[Idx2].a := not PItems(Addr)^[Idx2].a;
              DrawFileTags2(Temp3.f, Idx2);
              if FileArea30<>0 then begin
                FileTagsAllocBufferFiles;
              end;
            end;
          end;
        end;
      end;
    until (LastKey=27) or (LastKey=301);                              { Check the keyboard input. }
    Value4 := ExtPArea29;
    if Value4=0 then begin
      Value4 := 1;
    end;
    if Arg14<>0 then begin
      PbFiArea2 := HostArea50;
    end else begin
      PbFiArea2 := CnstArea23View[Value4];
    end;
    FidoArea18 := SetTermKeys(PbFiArea2+'FILES.BBS', 1);
    for CallArea4 := 1 to Num do begin
      if PItems(Addr)^[CallArea4].a then begin
        inc(FileArea23);
        if FidoArea18 then begin
          writeln(PbFiArea18, PFields5(Addr)^.f[CallArea4].a);        { Finish the output line. }
        end;
        StrUtilCopyText(CnstArea98View[FileArea23].a, WordAt(PFields5(Addr)^.f[CallArea4].a, 1), 12);
        if Arg14<>0 then begin
          CnstArea97View[FileArea23].a := true;
        end else begin
          CnstArea97View[FileArea23].a := false;
        end;
      end;
      if FileArea23=92 then begin
        CallArea4 := Num;
      end;
    end;
    if FidoArea18 then begin
      close(PbFiArea18);                                              { Release the file handle. }
    end;
    if FileArea23=92 then begin
      TermKeysUpdateTermKeys19('Not room for all tagged files', 1);
    end;
    CloseWindow;
  end;


begin
  if maxavail<50000 then begin                                        { Check the largest free heap block. }
    TermKeysUpdateTermKeys19('Need more memory', 1);
  end else begin
    ModemEdUpdateModemEd21('Filelists', FileArea33, '*', 1, FileArea55);
    if FileArea55Value<>0 then begin
      Value2 := 0;
      SetuArea8 := 1;
      UserArea12 := TermKeysGetTermKeys30(Value2, 'Keyword or wildcard', 21, SetuArea);
      SetuArea8 := 0;
      if (UserArea12<>27) and (UserArea12<>65535) then begin
        getmem(Addr, 41000);                                          { Allocate the work area. }
        fillchar(PByte(Addr)^, 41000, 0);
        if (pos('*', Temp)=0) and (pos('?', Temp)=0) then begin
          Value := 0;
        end else begin
          Value := 1;
        end;
        CallArea5 := 0;
        Num := 0;
        assign(PbFiArea18, FileArea33+FileArea55);
        {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
        reset(PbFiArea18);                                            { Open an existing file. }
        if ioresult=0 then begin
          OpenWindow(CentreCol-39, 4, char(CentreCol+40), char(10), ProtArea10, ProtArea10, 3, 0, ScrArea17,
  ' Searching list, any key to stop ');
          UserArea76 := ProtArea10;
          for CallArea4 := 1 to 5 do begin
            WriteAt(11, ord(CallArea4Ch), DialArea4);
          end;
          WriteAt(11, 0, ModeArea2);
          WriteAt(11, 6, ModeArea3);
          WriteAt(2, 1, 'Filelist');
          if Value<>0 then begin
            WriteAt(2, 2, 'Wildcard');
          end else begin
            WriteAt(2, 2, 'Keyword');
          end;
          WriteAt(2, 3, 'Lines');
          WriteAt(2, 4, 'Found');
          WriteAt(2, 5, 'Last');
          UserArea76 := NodeArea11;
          WriteAt(13, 1, FileArea55);
          WriteAt(13, 2, Temp);
          FidoArea18 := false;
          {$I+}while not eof(PbFiArea18) and (not FidoArea18 and (Num<500)) do begin{$I-}
            inc(CallArea5, 1);
            if CallArea5 mod 500=0 then begin
              WriteAt(13, 3, LongStr(CallArea5));
              WriteAt(13, 4, LongStr(Num));
              FidoArea18 := GetScreSave;
            end;
            {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
            { Extract the required part of the string. }
            if (length(WordAt(PbFiArea2, 1))<>0) and ((Value<>0) and RunStrUtil2(copy(WordAt(PbFiArea2, 1), 1, 12), Temp))
    or (Value=0) and (pos(Temp, UpdateApmiApmo4(PbFiArea2))<>0) then begin
              inc(Num);
              StrUtilCopyText(PFields5(Addr)^.f[Num].a, TrimLeft(PbFiArea2), 80);
              WriteAt(13, 5, PadRight(copy(PbFiArea2, 1, 64), 64));
            end;
          end;
          {$I+}close(PbFiArea18); {$I-}
          if Num=500 then begin
            TermKeysUpdateTermKeys19('Maximum was reached ('+LongStr(500)+')', 1);
          end;
          CloseWindow;
          if Num=1 then begin
            inc(FileArea23);
            StrUtilCopyText(CnstArea98View[FileArea23].a, WordAt(PFields8(Addr)^.f, 1), 13);
            CnstArea97View[FileArea23].a := false;
          end else if Num<>0 then begin
            RunFileTags2(Arg3);
          end else begin
            TermKeysUpdateTermKeys19('No files was found', 1);
          end;
        end;
        freemem(Addr, 41000);                                         { Return the work area to the heap. }
      end;
    end;
    DrawFileTags;
    LastKey := 0;
  end;
end;


{ Fill the buffer at Temp6. }
procedure ShowFileTagsScreen;
var
  Temp5: TByteArray1004;  { temp5 }
  Value5: byte;
  Value6: byte;
  Value7: byte;
  Temp6: TStr12;  { argument to fillchar }
  Value8: byte;
  Temp7: TByteArray1;  { temp7 }
  Idx6: integer;
  Temp8: TByteArray12;  { temp8 }
  Value9: byte;
  Temp9: TByteArray1;  { temp9 }
  Value10: byte;
  Flag: boolean;  { boolean for ShowFileTagsScreen }
  Temp10: TItems4 absolute Value9;
  Temp11: TItems5 absolute Idx6;
  Temp12: TFields12 absolute Idx6;
  Temp13: TItems3 absolute Temp7;
  Temp14: TItems6 absolute Value8;
  Temp15: TCharArray1 absolute Value10;
  Temp16: TItems3 absolute Value9;

begin
  Flag := WinPArea18;
  Idx6 := 1;
  Value8 := 0;
  fillchar(Temp6, 1020, 0);                                           { Initialise the work area. }
  Value10 := ord(ScreenRows)-1;
  if Value10>60 then begin
    Value10 := 60;
  end;
  for UserArea12 := 1 to Value10 do begin
    PbFiArea2Ch := chr(0);
    for CallArea4 := FileArea22+1 to ord(ScreenCols)-FileArea22-15 do begin
      PbFiArea2 := PbFiArea2+ReadCellChar(ord(CallArea4Ch), ord(UserArea12Ch));
    end;
    for CallArea4 := 1 to ord(PbFiArea2Ch) do begin
      if PbFiArea2View[CallArea4]<' ' then begin
        PbFiArea2View[CallArea4] := chr(0);
      end;
    end;
    FileArea19 := char(pos('.', PbFiArea2));                          { Locate the text in the string. }
    if FileArea19<>#0 then begin
      SessArea10 := FileArea19;
      while not (PbFiArea2View[ord(FileArea19)] in [#32, '*']) and (FileArea19>#0) do begin
        dec(FileArea19);
      end;
      while not (PbFiArea2View[ord(SessArea10)] in [#32, '*']) and (SessArea10<PbFiArea2Ch) do begin
        inc(SessArea10);
      end;
      ImpoArea3 := copy(PbFiArea2, ord(FileArea19)+1, ord(SessArea10)-ord(FileArea19)-1);
      { Locate the text in the string. }
      if (pos('.', ImpoArea3)<10) and ((pos('.', ImpoArea3)>1) and ((ImpoArea3Value<=13) and ((pos(#0, ImpoArea3)=0) and (
  (
    ImpoArea3Value-pos('.', ImpoArea3)<=4) and (pos('..', ImpoArea3)=0))))) then begin
        inc(Value8);
        Temp10[Value8].a := copy(TrimChars(ImpoArea3, [32, 42..43, 63]), 1, 12);
        Temp11[Value8].a := UserArea12Ch;
        Temp12.f[Value8].a := ord(FileArea19)+1+FileArea22;
        Temp13[Value8].a := ord(SessArea10)-1+FileArea22;
      end else begin
        FileArea19 := char(pos('.', PbFiArea2));
        SessArea10 := chr(1);
        while (SessArea10<#4) and (PbFiArea2View[ord(FileArea19)+ord(SessArea10)]<>' ') do begin
          inc(SessArea10);
        end;
        if SessArea10<=#4 then begin
          SessArea10 := char(ord(FileArea19)+ord(SessArea10)-1);
          while (FileArea19>#0) and (PbFiArea2View[ord(FileArea19)-1]=' ') do begin
            dec(FileArea19);
          end;
          while (FileArea19>#0) and (PbFiArea2View[ord(FileArea19)-1]<>' ') do begin
            dec(FileArea19);
          end;
          if FileArea19=#0 then begin
            FileArea19 := chr(1);
          end;
          { Extract the required part of the string. }
          ImpoArea3 := copy(PbFiArea2, ord(FileArea19), ord(SessArea10)-ord(FileArea19)+1);
          if ImpoArea3Value<=13 then begin
            inc(Value8);
            Temp10[Value8].a := TrimChars(ImpoArea3, [32, 42..43, 63]);
            Temp11[Value8].a := UserArea12Ch;
            Temp12.f[Value8].a := ord(FileArea19)+FileArea22;
            Temp13[Value8].a := ord(SessArea10)+FileArea22;
          end;
        end;
      end;
    end else if (HostArea11<>' ') and (PbFiArea2Ch<>#0) then begin
      ImpoArea3 := PadRight(copy(PbFiArea2, 1, 9), 9);                { Extract the required part of the string. }
      if MailText=32 then begin
        FileArea19 := chr(1);
        while (FileArea19<#9) and (ImpoArea3View[ord(FileArea19)]<>32) do begin
          inc(FileArea19);
        end;
        if pos(#0, ImpoArea3)=0 then begin
          inc(Value8);
          Temp10[Value8].a := copy(ImpoArea3, 1, ord(FileArea19)-1);
          Temp11[Value8].a := UserArea12Ch;
          Temp12.f[Value8].a := FileArea22+1;
          Temp13[Value8].a := ord(FileArea19)-1+FileArea22;
        end;
      end;
    end;
  end;
  if Value8=0 then begin
    TermKeysUpdateTermKeys19('No filenames identified on screen', 1);
    Value8 := 1;
    Temp6 := '            ';
    Value7 := 1;
    Value6 := FileArea22+1;
    Value5 := FileArea22+12;
  end;
  { Save the screen for the dialogue. }
  OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, UserArea26, UserArea28, 0, 0, UserArea27, '');
  WriteColourAt(1, 1, EngArea50, PadRight('Tagger: Space Tag  +-* Tag all  E Edit  left/right+Shift to adjust size/line',
  ord(
    ScreenCols)));
  OpenWindow(ord(ScreenCols)-14, 1, ScreenCols, char(ord(ScreenRows)-1), UserArea26, UserArea28, 0, 0, UserArea27, '');
  UserArea76 := UserArea26;
  for CallArea4 := 1 to ord(ScreenRows)-1 do begin
    WriteAt(1, ord(CallArea4Ch), DialArea4+'             '+DialArea4);
  end;
  WinPArea18 := false;
  RunWindows4;
  for CallArea4 := 1 to Value8 do begin
    for UserArea12 := 1 to FileArea23 do begin
      if UpdateApmiApmo4(Temp10[CallArea4].a)=CnstArea98View[UserArea12].a then begin
        Temp14[CallArea4].a := true;
      end;
    end;
  end;
  UserArea76 := UserArea28;
  for CallArea4 := 1 to Value8 do begin
    if Temp14[CallArea4].a then begin
      WriteAt(ord(ScreenCols)-12, ord(Temp11[CallArea4].a), Temp10[CallArea4].a);
    end;
  end;
  repeat
    SetHelpTopic('FILETAGG.HLP', '');                                 { Select help for this screen. }
    for CallArea4 := 1 to Temp13[Idx6].a-Temp12.f[Idx6].a+1 do begin
      Temp15[CallArea4] := ReadCellAttr(Temp12.f[Idx6].a+CallArea4-1, ord(Temp11[Idx6].a));
      PutCellAttr(Temp12.f[Idx6].a+CallArea4-1, ord(Temp11[Idx6].a), ModeArea38);
    end;
    UpdateOpCrt5(Temp12.f[Idx6].a+1+1, ord(Temp11[Idx6].a));
    UserArea76 := ModeArea37;
    WriteAt(ord(ScreenCols)-13, ord(Temp11[Idx6].a), #26);
    if WinPArea8<>0 then begin
      MouseDrvUpdateMouseDrv16;
    end;
    while not GetMouseDrv3 and not GetScreSave do begin
      TaskEnvUpdateTaskEnv5;
    end;
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
    end else begin
      LastKey := GetMouseDrv2;
    end;
    if LastKey=60928 then begin
      LastKey := 27;
    end;
    MouseDrvUpdateMouseDrv17;
    for CallArea4 := 1 to Temp13[Idx6].a-Temp12.f[Idx6].a+1 do begin
      PutCellAttr(Temp12.f[Idx6].a+CallArea4-1, ord(Temp11[Idx6].a), Temp15[CallArea4]);
    end;
    UserArea76 := UserArea28;
    WriteAt(ord(ScreenCols)-13, ord(Temp11[Idx6].a), ' ');
    case LastKey of                                                   { Check the keyboard input. }
      315: begin
        SetupIntlUpdateSetupIntl15;
      end;
      328: begin
        if GetWinPick4 then begin
          if Temp11[Idx6].a>#1 then begin
            dec(Temp11[Idx6].a);
            Temp16[Idx6].a := 0;
            for CallArea4 := Temp12.f[Idx6].a to Temp13[Idx6].a do begin
              Temp10[Idx6].a := Temp10[Idx6].a+ReadCellChar(ord(CallArea4Ch), ord(Temp11[Idx6].a));
            end;
          end;
        end else begin
          dec(Idx6);
          if Idx6<1 then begin
            Idx6 := Value8;
          end;
        end;
      end;
      336: begin
        if GetWinPick4 then begin
          if ord(Temp11[Idx6].a)<ord(ScreenRows)-1 then begin         { Allow for the current screen height. }
            inc(Temp11[Idx6].a);
            Temp16[Idx6].a := 0;
            for CallArea4 := Temp12.f[Idx6].a to Temp13[Idx6].a do begin
              Temp10[Idx6].a := Temp10[Idx6].a+ReadCellChar(ord(CallArea4Ch), ord(Temp11[Idx6].a));
            end;
          end;
        end else begin
          inc(Idx6);
          if Value8<Idx6 then begin
            Idx6 := 1;
          end;
        end;
      end;
      333: begin
        if GetWinPick4 then begin
          if Temp13[Idx6].a-Temp12.f[Idx6].a+1<12 then begin
            inc(Temp13[Idx6].a);
            Temp16[Idx6].a := 0;
            for CallArea4 := Temp12.f[Idx6].a to Temp13[Idx6].a do begin
              Temp10[Idx6].a := Temp10[Idx6].a+ReadCellChar(ord(CallArea4Ch), ord(Temp11[Idx6].a));
            end;
          end;
        end else if Temp12.f[Idx6].a<ord(ScreenCols)-14-(Temp13[Idx6].a-Temp12.f[Idx6].a)-1 then begin
          inc(Temp12.f[Idx6].a);
          inc(Temp13[Idx6].a);
          Temp16[Idx6].a := 0;
          for CallArea4 := Temp12.f[Idx6].a to Temp13[Idx6].a do begin
            Temp10[Idx6].a := Temp10[Idx6].a+ReadCellChar(ord(CallArea4Ch), ord(Temp11[Idx6].a));
          end;
        end;
      end;
      331: begin
        if GetWinPick4 then begin
          if Temp13[Idx6].a-Temp12.f[Idx6].a+1>1 then begin
            dec(Temp13[Idx6].a);
            Temp16[Idx6].a := 0;
            for CallArea4 := Temp12.f[Idx6].a to Temp13[Idx6].a do begin
              Temp10[Idx6].a := Temp10[Idx6].a+ReadCellChar(ord(CallArea4Ch), ord(Temp11[Idx6].a));
            end;
          end;
        end else if Temp12.f[Idx6].a>1 then begin
          dec(Temp12.f[Idx6].a);
          dec(Temp13[Idx6].a);
          Temp16[Idx6].a := 0;
          for CallArea4 := Temp12.f[Idx6].a to Temp13[Idx6].a do begin
            Temp10[Idx6].a := Temp10[Idx6].a+ReadCellChar(ord(CallArea4Ch), ord(Temp11[Idx6].a));
          end;
        end;
      end;
      327: begin
        Idx6 := 1;
      end;
      335: begin
        Idx6 := Value8;
      end;
      329: begin
        dec(Idx6, ord(ScreenRows) shr 1);
        if Idx6<1 then begin
          Idx6 := 1;
        end;
      end;
      337: begin
        inc(Idx6, ord(ScreenRows) shr 1);
        if Value8<Idx6 then begin
          Idx6 := Value8;
        end;
      end;
      69, 101: begin
        WinPArea18 := true;
        UserArea12 := WinPickGetWinPick22(3, ord(Temp11[Idx6].a), UserArea28, SetuArea17, 12, Temp10[Idx6].a, SetuArea);
        LastKey := 0;                                                 { Check the keyboard input. }
        Temp14[Idx6].a := Temp16[Idx6].a<>0;
        WinPArea18 := false;
      end;
      61184, 13, 32: begin
        FidoArea18 := false;
        if LastKey=61184 then begin
          for CallArea4 := 1 to Value8 do begin
            if Temp11[CallArea4].a=FileArea28 then begin
              Idx6 := CallArea4;
              FidoArea18 := true;
            end;
          end;
        end else begin
          FidoArea18 := true;
        end;
        if FidoArea18 then begin
          Temp14[Idx6].a := not Temp14[Idx6].a;
          UserArea76 := UserArea28;
          if Temp14[Idx6].a then begin
            WriteAt(ord(ScreenCols)-12, ord(Temp11[Idx6].a), Temp10[Idx6].a);
          end else begin
            WriteAt(ord(ScreenCols)-12, ord(Temp11[Idx6].a), '            ');
          end;
          if (FileArea30<>0) and (LastKey<>61184) then begin          { Check the keyboard input. }
            inc(Idx6);
            if Value8<Idx6 then begin
              Idx6 := 1;
            end;
          end;
        end;
      end;
      43: begin
        for CallArea4 := 1 to Value8 do begin
          Temp14[CallArea4].a := true;
          WriteAt(ord(ScreenCols)-12, ord(Temp11[CallArea4].a), Temp10[CallArea4].a);
        end;
      end;
      45: begin
        for CallArea4 := 1 to Value8 do begin
          Temp14[CallArea4].a := false;
          WriteAt(ord(ScreenCols)-12, ord(Temp11[CallArea4].a), '            ');
        end;
      end;
      42: begin
        for CallArea4 := 1 to Value8 do begin
          Temp14[CallArea4].a := not Temp14[CallArea4].a;
          if Temp14[CallArea4].a then begin
            WriteAt(ord(ScreenCols)-12, ord(Temp11[CallArea4].a), Temp10[CallArea4].a);
          end else begin
            WriteAt(ord(ScreenCols)-12, ord(Temp11[CallArea4].a), '            ');
          end;
        end;
      end;
    end;
  until (LastKey=27) or (LastKey=301);                                { Check the keyboard input. }
  for CallArea4 := 1 to Value8 do begin
    if Temp14[CallArea4].a and (FileArea23<92) then begin
      Temp10[CallArea4].a := UpdateApmiApmo4(TrimChars(Temp10[CallArea4].a, [32]));
      FidoArea18 := true;
      for UserArea12 := 1 to FileArea23 do begin
        if UpdateApmiApmo4(Temp10[CallArea4].a)=UpdateApmiApmo4(CnstArea98View[UserArea12].a) then begin
          FidoArea18 := false;
        end;
      end;
      if FidoArea18 then begin
        inc(FileArea23);
        CnstArea98View[FileArea23].a := Temp10[CallArea4].a;
        if FileArea20<>(-1) then begin
          FileArea25View[FileArea23].a := FileArea20;
        end;
      end;
    end else if Temp14[CallArea4].a and (FileArea23>=92) then begin
      TermKeysUpdateTermKeys19('Not room for all tagged files', 1);
      CallArea4 := Value8;
    end;
  end;
  CloseWindow;
  CloseWindow;
  EngArea36 := 0;
  WinPArea18 := Flag;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


{ Dispatch on CallArea4 and call SetHelpTopic, FileTagsUpdateFile. }
procedure FileTagsUpdateFileTags10(Arg3: byte);
var
  Temp17: TStr13;  { temp17 }
  Temp18: TByteArray30;  { temp18 }
  Value11: byte;
  Value12: byte;
  Addr2: pointer;  { addr2 }
  Temp19: TByteArray1;  { temp19 }
  Temp20: TStr12;  { temp20 }
  Flag2: boolean;  { boolean for FileTagsUpdateFileTags10 }
  Value13: byte;
  Total2: longint;  { total2 }
  Temp21: TByteArray1;  { temp21 }
  Temp22: TStr4;  { temp22 }
  Temp23: TByteArray1;  { temp23 }
  Temp24: TStr4;  { temp24 }

  { Associate a path with PbFiArea18. }
  procedure FileTagsClearSearch;

  begin
    SetuArea8 := 1;
    { Check the keyboard input. }
    LastKey := TermKeysGetTermKeys30(FileArea34, 'Wildcard/Keyword', 20, SetuArea);
    SetuArea8 := 0;
    if (length(TrimRight(FileArea34))=0) or (LastKey=27) then begin
      LastKey := 0;
      exit;
    end;
    Flag2 := GetStrUtil8([42, 63], FileArea34);
    getmem(Addr2, 391);
    fillchar(PString(Addr2)^, 391, 0);
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea26, UserArea28, 1, 0, UserArea27,
  ' Searching for '''+FileArea34+''' ');
    UserArea76 := UserArea26;
    ProcessWindows(15, 1, 15, 23, ord(DialArea4));
    WriteAt(15, 0, 'Â');
    WriteAt(15, 24, 'Á');
    WriteAt(19, 24, SmarArea3+RepeatChar(32, 55)+UserArea11);
    ColourRect(20, 24, 74, 24, ord(UserArea27));
    WriteColourAt(39, 24, UserArea27, 'Space=Next   Lines');          { Display the text with its screen attribute. }
    Value11 := 0;
    Value12 := 0;
    LastKey := 0;
    Value13 := 0;
    Total2 := 0;
    FindFirst(ExpandEnv(FileArea33)+'*.*', 32, Temp18);
    while (DosStatus=0) and ((LastKey=0) and (Value12=0)) do begin
      if pos('LISTPACK', Temp17)=0 then begin
        Temp20 := Temp17;
        assign(PbFiArea18, FileArea33+Temp17);                        { Associate the file with its DOS name. }
        {$I+}settextbuf(PbFiArea18, FidoArea43, 4096); {$I-}
        reset(PbFiArea18);
        if ioresult=0 then begin
          inc(Value13);
          WriteColourAt(21, 24, UserArea27, NumberField(word(Value13), 2));
          WriteAt(24, 24, PadRight(Temp20, 12));
          CallArea5 := 0;
          LastKey := 0;
          {$I+}while not eof(PbFiArea18) and (not UpdateOpCrt and (Value12=0)) do begin{$I-}
            inc(CallArea5, 1);
            inc(Total2, 1);
            if Total2 mod 1000=0 then begin
              { Display the text with its screen attribute. }
              WriteColourAt(58, 24, UserArea27, NumberField(Total2, 7));
              WriteColourAt(66, 24, UserArea27, NumberField(CallArea5, 7));
            end;
            {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
            UserArea12 := 0;
            if length(WordAt(PbFiArea2, 1))<>0 then begin
              if Flag2 and RunStrUtil2(copy(WordAt(PbFiArea2, 1), 1, 12), FileArea34) then begin
                UserArea12 := 1;
                while (PbFiArea2View[UserArea12]=' ') and (UserArea12<60) do begin
                  inc(UserArea12);
                end;
              end else if not Flag2 and (pos(FileArea34, UpdateApmiApmo4(PbFiArea2))<>0) then begin
                { Locate the text in the string. }
                UserArea12 := pos(FileArea34, UpdateApmiApmo4(PbFiArea2));
              end;
            end;
            if UserArea12<>0 then begin
              inc(Value11);
              PItems7(Addr2)^[Value11].a := Temp20;
              PFields16(Addr2)^.f[Value11].a := CallArea5;
              WriteColourAt(2, Value11, UserArea28, PadRight(Temp20, 12));
              if UserArea12>61 then begin
                PbFiArea2 := copy(PbFiArea2, 19, 61);
                dec(UserArea12, 18);
              end else begin
                PbFiArea2 := copy(PbFiArea2, 1, 61);                  { Extract the required part of the string. }
              end;
              WriteColourAt(17, Value11, SetuArea17, PbFiArea2);
              if Flag2 then begin
                CallArea4 := 1;
                while (PbFiArea2View[CallArea4]<>' ') and (CallArea4<60) do begin
                  inc(CallArea4);
                end;
                ColourRect(UserArea12+16, Value11, UserArea12+14+CallArea4, Value11, ord(ModeArea37));
              end else begin
                ColourRect(UserArea12+16, Value11, UserArea12+15+FileArea34Value, Value11, ord(ModeArea37));
              end;
              if Value11=23 then begin
                Value12 := 1;
              end;
            end;
          end;
          if UpdateOpCrt then begin
            LastKey := ScreSaveGetScreSave;                           { Check the keyboard input. }
            if LastKey=32 then begin
              LastKey := 0;
            end;
          end;
          close(PbFiArea18);
          NodeArea8 := ioresult;
        end;
      end;
      FindNext(Temp18);
    end;
    WriteColourAt(39, 24, UserArea27, '          ');                  { Display the text with its screen attribute. }
    WriteAt(58, 24, NumberField(Total2, 7));
    WriteAt(66, 24, '       ');
    FileArea19 := chr(1);
    if Value11=0 then begin
      TermKeysUpdateTermKeys19('No matches', 1);
    end else if Value11=1 then begin
      FileViewGetFileView3(FileArea33+PString(Addr2)^, 0, false, PFields17(Addr2)^.f);
    end else begin
      repeat
        SetHelpTopic('FILETAGG.HLP', '^hTurbo Search^n');             { Select help for this screen. }
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        LastKey := PickItem(1, Value11, FileArea19, ord(ModeArea38), 1, 14, 2);
        if LastKey=13 then begin
          if SetuArea10=139 then begin
            ShowDialogsConfiguration;
          end else begin
            FileViewGetFileView3(FileArea33+PItems7(Addr2)^[ord(FileArea19)].a, 0, false, PFields16(Addr2)^.f[ord(
  FileArea19)].a);
          end;
        end;
      until LastKey=27;                                               { Check the keyboard input. }
    end;
    CloseWindow;
    freemem(Addr2, 391);
    DrawFileTags;
  end;


  { Dispatch on CallArea4 and call FindFirst, TermKeysUpdateTermKeys19. }
  procedure FileTagsUpdateFile(Arg14: byte);

  begin
    CallArea4 := 0;
    FindFirst(FileArea33+'LISTPACK.*', 32, PbSeArea408);              { Start the directory search. }
    if (DosStatus<>0) and (Arg14=0) then begin
      exit;
    end else if (DosStatus<>0) and (Arg14<>0) then begin
      TermKeysUpdateTermKeys19('Filelists were not packed', 1);
    end else begin
      FidoArea18 := true;
      if Arg14=0 then begin
        FidoArea18 := ConfirmChoice('Unpack filelists ?', 0, 1);
      end;
      if FidoArea18 then begin
        ChangeFaxTabl(FileArea33);
        if RunExternalProgram('', SetuArea110+' LISTPACK', 0, 1, 1) and ConfirmChoice('Erase packed file', 0, 1) then
  begin
          SetFaxTabl(FileArea33+FileArea51);
        end;
      end;
    end;
  end;


begin
  if memavail<4487 then begin                                         { Check available heap space. }
    exit;
  end;
  repeat
    SetHelpTopic('FILETAGG.HLP', '^hF Filelist^n');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    HostArea27 := 84;
    ModeArea22 := 86;
    ModeArea23 := 65;
    ModeArea24 := 80;
    ModeArea25 := 85;
    ModeArea26 := 70;
    Temp22 := '^'+LongStr(word(ord(ModeArea37)));
    Temp24 := '^'+LongStr(word(ord(UserArea28)));
    CallArea4 := DialogsGetDialogs25('Select filelist action', Temp22+'T'+Temp24+'urbo Search', Temp22+'V'+Temp24+
  'iew filelist', 'T'+Temp22+'a'+
    Temp24+'g from list', Temp22+'P'+Temp24+'ack filelists', Temp22+'U'+Temp24+'npack filelists', Temp22+'F'+Temp24+
  'ilemanager', 0, 1);
    case CallArea4 of
      0: begin
        exit;
      end;
      1: begin
        FileTagsUpdateFile(0);
        FileTagsClearSearch;
      end;
      2: begin
        FileTagsUpdateFile(0);
        ModemEdUpdateModemEd21('Filelists', FileArea33, '*', 1, PbFiArea2);
        if PbFiArea2Ch<>#0 then begin
          if SetuArea10=139 then begin
            ShowDialogsConfiguration;
          end else begin
            FileViewGetFileView3(FileArea33+PbFiArea2, 0, false, 0);
            DrawFileTags;
          end;
        end;
      end;
      3: begin
        RunFileTags3(Arg3);
      end;
      4: begin
        CallArea4 := 0;
        FindFirst(FileArea33+'*.*', 32, PbSeArea408);                 { Start the directory search. }
        while DosStatus=0 do begin
          if copy(FileArea51, 1, 8)<>'LISTPACK' then begin
            inc(CallArea4);
          end;
          FindNext(PbSeArea408);
        end;
        if CallArea4=0 then begin
          TermKeysUpdateTermKeys19('No more files to pack', 1);
        end else begin
          ChangeFaxTabl(FileArea33);
          if RunExternalProgram('', SetuArea109+' LISTPACK', 0, 1, 1) then begin
          end;
        end;
      end;
      5: begin
        FileTagsUpdateFile(1);
      end;
      6: begin
        FileArea55 := ShellDirectory;
        ShellDirectory := FExpand(FileArea33);
        ChangeFileMgr(1);
        ShellDirectory := FileArea55;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    end;
  until LastKey=27;
  LastKey := 0;
end;


{ Write "File exists, select action". }
procedure RunFileTags5(Arg3: boolean);
var
  Flag3: boolean;  { boolean for RunFileTags5 }
  Temp25: TByteArray1;  { temp25 }
  Idx7: integer;
  Idx8: integer;
  Value14: byte absolute Idx7;

  { Fill the buffer at Temp26. }
  function ShowFileTagsList(var Arg19: openstring): boolean;
  var
    Temp26: TByteArray261;  { argument to fillchar }
    Value15: byte;
    Temp27: TItems9 absolute Temp26;

  begin
    ShowFileTagsList := false;
    fillchar(Temp26, 260, 0);                                         { Initialise the work area. }
    Value15 := 0;
    if TermKeysSetReset3('MAGIC.TXT') then begin
      {$I+}while (Value15<20) and not eof(PbFiArea18) do begin{$I-}
        {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
        if (PbFiArea2Ch<>#0) and (HostArea11<>'%') then begin
          inc(Value15);
          Temp27[Value15] := copy(WordAt(PbFiArea2, 1), 1, 12);
        end;
      end;
      {$I+}close(PbFiArea18); {$I-}
      { Save the screen for the dialogue. }
      OpenWindow(CentreCol+20, 3, char(CentreCol+35), char(Value15+4), UserArea26, UserArea28, 1, 0, UserArea27,
  ' Magic list ');
      WriteColourAt(3, Value15+1, UserArea26, '´ E Edit Ã');
      ColourRect(4, Value15+1, 11, Value15+1, ord(UserArea27));
      UserArea76 := UserArea28;
      for CallArea4 := 1 to Value15 do begin
        WriteAt(2, ord(CallArea4Ch), Temp27[CallArea4]);
      end;
      ProtArea2 := 1;
      ModeArea := 1;
      ModeArea35 := 6619205;
      { Check the keyboard input. }
      LastKey := PickItem(1, Value15, ProtArea2, ord(ModeArea38), 1, 14, 0);
      if LastKey=13 then begin
        ShowFileTagsList := true;
        Arg19 := Temp27[ProtArea2];
      end else if (LastKey=69) or (LastKey=101) then begin
        ReportDialogsEditor(SetuArea94+'MAGIC.TXT');
      end;
      LastKey := 0;
      CloseWindow;
    end else if ConfirmChoice('Create MAGIC.TXT in utility path', 0, 1) then begin
      ReportDialogsEditor(SetuArea94+'MAGIC.TXT');
    end;
  end;


  { Update Idx, Idx9 and call FileTagsFindFileEntry. }
  procedure FileTagsUpdateFileTags11;
  var
    Idx: integer;
    Idx9: integer;

    { Write "File exists, select action". }
    procedure FileTagsFindFileEntry(var Arg20; var Arg16);
    var
      Temp28: TByteArray16;  { temp28 }
      Temp29: TByteArray16 absolute Temp28;  { TByteArray16 result }

    begin
      Temp29 := TByteArray16(Arg20);
      TByteArray16(Arg20) := TByteArray16(Arg16);
      TByteArray16(Arg16) := Temp29;
    end;


  begin
    for Idx := 2 to FileArea23 do begin
      for Idx9 := FileArea23 downto Idx do begin
        if CnstArea98View[Idx9-1].a>CnstArea98View[Idx9].a then begin
          FileTagsFindFileEntry(CnstArea98View[Idx9].a, CnstArea98View[Idx9-1].a);
        end;
      end;
    end;
  end;


begin
  Flag3 := EngArea33;
  EngArea33 := false;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea26, UserArea28, 3, 0, UserArea27, ' Tag menu ');
  RunWindows4;
  UserArea76 := UserArea26;
  WriteAt(19, 0, ModeArea2);
  WriteAt(34, 0, ModeArea2);
  WriteAt(49, 0, ModeArea2);
  WriteAt(64, 0, ModeArea2);
  for Idx7 := 1 to 23 do begin
    WriteAt(19, Value14, DialArea4+'              '+DialArea4+'              '+DialArea4+'              '+DialArea4);
  end;
  WriteAt(19, 24, ModeArea3);
  WriteAt(34, 24, ModeArea3);
  WriteAt(49, 24, ModeArea3);
  WriteAt(64, 24, ModeArea3);
  { Display the text with its screen attribute. }
  WriteColourAt(2, 0, UserArea27, HostArea4+' Tag options '+HostArea3);
  PutCellAttr(2, 0, UserArea26);
  PutCellAttr(16, 0, UserArea26);
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'A Edit tagfile');
  WriteAt(2, 2, 'C Clear All');
  WriteAt(2, 3, 'D Delete ('+FileArea29+')');
  WriteAt(2, 4, 'L Load tagfile');
  WriteAt(2, 5, 'S Save tagfile');
  WriteAt(2, 6, 'E Edit entry');
  WriteAt(2, 7, 'I Import dir');
  WriteAt(2, 8, 'F Filelists');
  WriteAt(2, 10, 'M Magic G GenTag');
  WriteAt(2, 11, 'B Sort  U Untag');
  ColourRect(2, 1, 2, 11, ord(ModeArea37));
  ColourRect(10, 10, 10, 11, ord(ModeArea37));
  WriteAt(2, 12, 'Del Remove entry');
  ColourRect(2, 12, 4, 12, ord(ModeArea37));
  WriteAt(2, 15, 'Space');
  ColourRect(2, 15, 6, 15, ord(ModeArea37));
  WriteAt(2, 17, 'Return');
  ColourRect(2, 17, 7, 17, ord(ModeArea37));
  if Arg3 then begin
    WriteAt(2, 14, FileArea29+'=Request');
    PutCellAttr(2, 14, ModeArea37);
    WriteAt(2, 16, 'Toggle request');
    WriteAt(2, 18, 'Accept request');
    WriteAt(2, 19, '+-* Toggle All');
    ColourRect(2, 19, 4, 19, ord(ModeArea37));
    WriteAt(2, 20, 'Esc to abort');
  end else begin
    WriteAt(2, 14, FileArea29+'=Sent');
    ColourRect(2, 14, 2, 14, ord(ModeArea37));
    WriteAt(2, 16, 'Send name+Space');
    WriteAt(2, 18, 'Send name+Return');
    WriteAt(2, 19, '+ Tag+13 - Tag+32');
    PutCellAttr(2, 19, ModeArea37);
    PutCellAttr(11, 19, ModeArea37);
    WriteAt(2, 20, 'Esc to exit');
  end;
  ColourRect(2, 20, 4, 20, ord(ModeArea37));
  WriteAt(2, 21, 'Tagged files');
  WriteAt(2, 22, 'Tagged from:');
  DrawFileTags;
  WinPickUpdateWinPick20;
  repeat
    if FidoArea16<>0 then begin
      Idx7 := (FileArea24-21) div 15*23;
      Idx7 := FileArea25View[Idx7+FileArea25].a;
      if (Idx7=0) or (Idx7>PbFiArea3) then begin
        PbFiArea2Ch := chr(0);
      end else begin
        { Extract the required part of the string. }
        PbFiArea2 := copy(PFields18(FidoArea32View[Idx7])^.f, 1, 16);
      end;
      WriteColourAt(2, 23, SetuArea17, PadRight(PbFiArea2, 16));
    end;
    for Idx7 := 0 to 11 do begin
      PutCellAttr(FileArea24+Idx7, FileArea25Value, ModeArea38);
    end;
    UpdateOpCrt5(FileArea24Value, FileArea25Value);
    LastKey := GetWinPick10(ScreSaveGetScreSave);
    SetHelpTopic('FILETAGG.HLP', '^hTag menu^n');
    for Idx7 := 0 to 11 do begin
      PutCellAttr(FileArea24+Idx7, FileArea25Value, SetuArea17);
    end;
    case LastKey of                                                   { Check the keyboard input. }
      315: begin
        SetupIntlUpdateSetupIntl15;
      end;
      328: begin
        dec(FileArea25);
        if FileArea25<1 then begin
          FileArea25 := 23;
        end;
      end;
      336: begin
        inc(FileArea25);
        if FileArea25>23 then begin
          FileArea25 := 1;
        end;
      end;
      327: begin
        if FileArea25=1 then begin
          FileArea24 := 21;
        end else begin
          FileArea25 := 1;
        end;
      end;
      335: begin
        if FileArea25=23 then begin
          FileArea24 := 66;
        end else begin
          FileArea25 := 23;
        end;
      end;
      329: begin
        dec(FileArea25, 5);
        if FileArea25<1 then begin
          FileArea25 := 1;
        end;
      end;
      337: begin
        inc(FileArea25, 5);
        if FileArea25>23 then begin
          FileArea25 := 23;
        end;
      end;
      331: begin
        dec(FileArea24, 15);
        if FileArea24<21 then begin
          FileArea24 := 66;
        end;
      end;
      333: begin
        inc(FileArea24, 15);
        if FileArea24>66 then begin
          FileArea24 := 21;
        end;
      end;
      13, 32: begin
        if not Arg3 or (LastKey=32) then begin                        { Check the keyboard input. }
          Idx7 := (FileArea24-21) div 15*23;
          if CnstArea98View2[Idx7+FileArea25].a<>0 then begin
            if not Arg3 then begin
              if LastKey=13 then begin
                TermEngWriteWrite10(CnstArea98View[Idx7+FileArea25].a+#13, 0);
              end else begin
                TermEngWriteWrite10(CnstArea98View[Idx7+FileArea25].a+' ', 0);
              end;
              CnstArea97View[Idx7+FileArea25].a := true;
            end else begin
              CnstArea97View[Idx7+FileArea25].a := not CnstArea97View[Idx7+FileArea25].a;
            end;
            UserArea76 := ModeArea37;
            if CnstArea97View[Idx7+FileArea25].a then begin
              WriteAt(FileArea24-1, FileArea25Value, FileArea29);
            end else begin
              WriteAt(FileArea24-1, FileArea25Value, ' ');
            end;
          end;
          if FileArea30<>0 then begin
            inc(FileArea25);
            if FileArea25>23 then begin
              FileArea25 := 1;
              inc(FileArea24, 15);
              if FileArea24>66 then begin
                FileArea24 := 21;
              end;
            end;
          end;
        end;
      end;
      85: begin
        Idx7 := (FileArea24-21) div 15*23;
        CnstArea97View[Idx7+FileArea25].a := false;
        UserArea76 := ModeArea37;
        WriteAt(FileArea24-1, FileArea25Value, ' ');
      end;
      67: begin
        FileArea23 := 0;
        fillchar(FileArea23, 1477, 0);                                { Initialise the work area. }
        DrawFileTags;
      end;
      42, 43, 45: begin
        if Arg3 then begin
          case LastKey of
            42: begin
              for Idx7 := 1 to FileArea23 do begin
                CnstArea97View[Idx7].a := not CnstArea97View[Idx7].a;
              end;
            end;
            43: begin
              for Idx7 := 1 to FileArea23 do begin
                CnstArea97View[Idx7].a := true;
              end;
            end;
            45: begin
              for Idx7 := 1 to FileArea23 do begin
                CnstArea97View[Idx7].a := false;
              end;
            end;
          end;
          DrawFileTags;
        end else if LastKey<>42 then begin
          TermKeysUpdateTermKeys18('  ');
          for Idx7 := 1 to FileArea23 do begin
            WriteAt(3, 2, NumberField(Idx7, 2));
            if LastKey=43 then begin                                  { Check the keyboard input. }
              TermEngWriteWrite10(CnstArea98View[Idx7].a+#13, 0);
            end else begin
              TermEngWriteWrite10(CnstArea98View[Idx7].a+' ', 0);
            end;
            CnstArea97View[Idx7].a := true;
            WaitTicks(10);
            if UpdateOpCrt then begin
              Idx7 := FileArea23;
            end;
          end;
          CloseWindow;
          DrawFileTags;
          WinPickUpdateWinPick20;
        end;
      end;
      66: begin
        FileTagsUpdateFileTags11;
        DrawFileTags;
      end;
      68: begin
        for Idx7 := 92 downto 1 do begin
          if CnstArea97View[Idx7].a then begin
            for Idx8 := Idx7 to 91 do begin
              CnstArea98View3[Idx8] := CnstArea98View3[Idx8+1];
            end;
            fillchar(FileArea26, 16, 0);                              { Initialise the work area. }
            dec(FileArea23);
          end;
        end;
        if FileArea25=1 then begin
          FileArea24 := 21;
        end else begin
          FileArea25 := 1;
        end;
        DrawFileTags;
      end;
      69: begin
        Idx7 := (FileArea24-21) div 15*23;
        if Idx7+FileArea25>FileArea23 then begin
          if TermKeysGetTermKeys31(CnstArea98View[FileArea23+1].a, 'Edit entry', 1) then begin
            inc(FileArea23);
            CnstArea97View[FileArea23].a := Arg3;
          end;
        end else begin
          if TermKeysGetTermKeys31(CnstArea98View[Idx7+FileArea25].a, 'Edit entry', 1) then begin
          end;
          CnstArea97View[Idx7+FileArea25].a := Arg3;
        end;
        DrawFileTags;
      end;
      77: begin
        if FileArea23>=92 then begin
          TermKeysUpdateTermKeys19('Menu is full', 1);
        end else begin
          if ShowFileTagsList(CnstArea98View[FileArea23+1].a) then begin
            inc(FileArea23);
            CnstArea97View[FileArea23].a := Arg3;
          end;
          DrawFileTags;
        end;
      end;
      83: begin
        if (FileArea20>0) and (PFields20(FidoArea32View[FileArea20])^.f<>0) then begin
          PbFiArea2 := PhonArea16+PFields21(FidoArea32View[FileArea20])^.f+'.NOT';
        end else begin
          PbFiArea2 := SetuArea94+'TERMINAT.TAG';
        end;
        if TermKeysGetTermKeys31(PbFiArea2, ' Tag filename ', 0) then begin
          assign(PbFiArea18, PbFiArea2);                              { Associate the file with its DOS name. }
          reset(PbFiArea18);
          NodeArea8 := ioresult;
          FileArea19 := chr(0);
          if NodeArea8<>0 then begin
            rewrite(PbFiArea18);
            NodeArea8 := ioresult;
          end else begin
            NodeArea8 := 99;
            FileArea19 := ShowDialogs2('File exists, select action', 'Append', 'Overwrite', 'Cancel', 3, 1);
            if FileArea19<#3 then begin
              if FileArea19=#1 then begin
                append(PbFiArea18);                                   { Position at the end of the text file. }
              end else begin
                rewrite(PbFiArea18);
              end;
              NodeArea8 := ioresult;
            end;
          end;
          if NodeArea8=0 then begin
            for Idx7 := 1 to FileArea23 do begin
              {$I+}writeln(PbFiArea18, CnstArea98View[Idx7].a); {$I-}
            end;
            {$I+}close(PbFiArea18); {$I-}
          end else if NodeArea8<>99 then begin
            TermKeysUpdateTermKeys19('Could not write tagfile', 1);
          end;
        end;
      end;
      286, 65: begin
        if (FileArea20>0) and (PFields20(FidoArea32View[FileArea20])^.f<>0) then begin
          PbFiArea2 := PhonArea16+PFields21(FidoArea32View[FileArea20])^.f+'.NOT';
        end else begin
          PbFiArea2 := SetuArea94+'TERMINAT.TAG';
        end;
        if TermKeysGetTermKeys31(PbFiArea2, ' Tag filename ', 0) and ReportDialogsEditor(PbFiArea2) then begin
          DrawFileTags;
        end;
      end;
      76: begin
        if (FileArea20>0) and (PFields20(FidoArea32View[FileArea20])^.f<>0) then begin
          PbFiArea2 := PhonArea16+PFields21(FidoArea32View[FileArea20])^.f+'.NOT';
        end else begin
          PbFiArea2 := SetuArea94+'TERMINAT.TAG';
        end;
        if TermKeysGetTermKeys31(PbFiArea2, ' Tag filename ', 0) then begin
          assign(PbFiArea18, PbFiArea2);                              { Associate the file with its DOS name. }
          reset(PbFiArea18);
          if ioresult=0 then begin
            {$I+}while not eof(PbFiArea18) and (FileArea23<92) do begin{$I-}
              {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
              if (PbFiArea2Ch<>#0) and (HostArea11>' ') and not (HostArea11 in ['%', ';']) then begin
                inc(FileArea23);
                Idx7 := 1;
                while (PbFiArea2View[Idx7]<>' ') and ((CnstArea98View2[FileArea23].a<12) and (ord(PbFiArea2Ch)>=Idx7)) do
  begin
                  CnstArea98View[FileArea23].a := CnstArea98View[FileArea23].a+PbFiArea2View[Idx7];
                  inc(Idx7);
                end;
              end;
            end;
            {$I+}close(PbFiArea18); {$I-}
            DrawFileTags;
          end else begin
            TermKeysUpdateTermKeys19('Could not read tagfile', 1);
          end;
        end;
      end;
      339: begin
        if FileArea23>0 then begin
          Idx7 := (FileArea24-21) div 15*23+FileArea25;
          if CnstArea98View2[Idx7].a<>0 then begin
            for Idx8 := Idx7 to FileArea23-1 do begin
              CnstArea98View3[Idx8] := CnstArea98View3[Idx8+1];
            end;
            CnstArea98View2[FileArea23].a := 0;
            CnstArea97View[FileArea23].a := false;
            FileArea25View[FileArea23].a := 0;
            dec(FileArea23);
            DrawFileTags;
          end;
        end;
      end;
      73: begin
        PbFiArea2 := SetuArea88+'*.*';
        SetuArea8 := 1;
        Idx8 := TermKeysGetTermKeys30(PbFiArea2, 'Enter path+filename, wildcards allowed (*,?)', 70, SetuArea);
        SetuArea8 := 0;
        if Idx8<>27 then begin
          if (PbFiArea2Ch=#0) or (PbFiArea2View[ord(PbFiArea2Ch)] in [':', '\']) then begin
            PbFiArea2 := PbFiArea2+'*.*';
          end;
          FindFirst(PbFiArea2, 32, PbSeArea408);                      { Start the directory search. }
          if DosStatus=0 then begin
            while (DosStatus=0) and (FileArea23<92) do begin
              inc(FileArea23);
              CnstArea98View[FileArea23].a := FileArea51;
              CnstArea97View[FileArea23].a := false;
              FindNext(PbSeArea408);
            end;
          end else begin
            TermKeysUpdateTermKeys19(FormatDialogsError(DosStatus), 1);
          end;
          DrawFileTags;
        end;
      end;
      71: begin
        SetuArea8 := 1;
        Idx8 := TermKeysGetTermKeys30(FileArea36, 'Tagfile generator', 40, SetuArea-SetuArea2);
        SetuArea8 := 0;
        if Idx8=13 then begin
          RunExternalProgram(FileArea36, '', 1, 0, 1);
        end;
      end;
      70: begin
        FileTagsUpdateFileTags10(ord(Arg3));
        DrawFileTags;
      end;
    end;
  until (LastKey=27) or ((LastKey=301) or Arg3 and (LastKey=13));     { Check the keyboard input. }
  CloseWindow;
  RunWindows3;
  EngArea33 := Flag3;
end;

end.
