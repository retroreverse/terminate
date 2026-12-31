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

procedure DrawFileTags;

begin
  UserArea95 := UserArea33;
  WriteAt(15, 21, NumberField(word(FileArea18), 3));
  for CallArea4 := 1 to 23 do begin
    UserArea95 := UserArea33;
    WriteAt(21, ord(CallArea4Ch), PadRight(CnstArea97View[CallArea4+0].a, 12));
    WriteAt(36, ord(CallArea4Ch), PadRight(CnstArea97View[CallArea4+23].a, 12));
    WriteAt(51, ord(CallArea4Ch), PadRight(CnstArea97View[CallArea4+46].a, 12));
    WriteAt(66, ord(CallArea4Ch), PadRight(CnstArea97View[CallArea4+69].a, 12));
    if CnstArea96View[CallArea4+0].a then begin
      { Display the text with its screen attribute. }
      WriteColourAt(20, ord(CallArea4Ch), ModeArea39, FileArea22);
    end else begin
      WriteColourAt(20, ord(CallArea4Ch), UserArea32, ' ');
    end;
    if CnstArea96View[CallArea4+23].a then begin
      WriteColourAt(35, ord(CallArea4Ch), ModeArea39, FileArea22);
    end else begin
      WriteColourAt(35, ord(CallArea4Ch), UserArea32, ' ');
    end;
    if CnstArea96View[CallArea4+46].a then begin
      { Display the text with its screen attribute. }
      WriteColourAt(50, ord(CallArea4Ch), ModeArea39, FileArea22);
    end else begin
      WriteColourAt(50, ord(CallArea4Ch), UserArea32, ' ');
    end;
    if CnstArea96View[CallArea4+69].a then begin
      WriteColourAt(65, ord(CallArea4Ch), ModeArea39, FileArea22);
    end else begin
      WriteColourAt(65, ord(CallArea4Ch), UserArea32, ' ');
    end;
  end;
  if (FileArea19=0) or (FileArea20=0) then begin
    FileArea19Count := 65557;
  end;
end;


procedure RunFileTags3(Arg3: byte);
var
  Temp: TStr21;
  Value: byte;
  Temp2: TByteArray1;
  Num: word;
  Addr: pointer;
  Value2: byte absolute Temp;

  procedure RunFileTags2(Arg14: byte);
  var
    Value3: byte;
    Idx: TByteArray1;
    Total: longint;
    Value4: byte;
    Idx2: integer absolute Total;
    Temp3: TFields6 absolute Total;
    Temp4: TFields7 absolute Total;

    procedure DrawFileTags2(Arg15: word; Arg16: word);
    var
      ArgView: byte absolute Arg15;

    begin
      if PItems(Addr)^[Arg16].a then begin
        UserArea95 := UserArea33;
      end else begin
        UserArea95 := UserArea32;
      end;
      WriteAt(1, ArgView, PadRight(PFields5(Addr)^.f[Arg16].a, 80));
    end;


    procedure ProcessFileTags;

    begin
      UserArea95 := UserArea32;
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
          WindowsUpdateWindows43(char(1), char(CallArea4+1), char(80), CallArea4Ch, UserArea32, 32);
        end;
      end;
    end;


    procedure RunFileTags(Arg15: integer; Arg16: integer);
    var
      Idx3: integer;
      Idx4: integer;
      Idx5: integer;
      Num2: word;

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


    procedure FileTagsAllocBufferFiles;

    begin
      if Idx2<Num then begin
        if Value3>Temp3.f then begin
          inc(Temp3.f);
          inc(Idx2);
        end else begin
          DispatchWindows(1, 1, 1, 80, Value3, 1, ord(UserArea32));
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
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), ScreenRows, UserArea31, UserArea32, 0, 0, HostArea11, '');
    WriteColourAt(1, ord(ScreenRows), ProtArea12, PadRight(' Space to choose,  Esc to Exit, +-* Tag.All, Total found: '+
  LongStr(
    Num), 80));
    ProcessFileTags;
    repeat
      UserArea95 := UserArea32;
      ColourRect(1, Temp4.f, length(WordAt(PFields5(Addr)^.f[Idx2].a, 1)), Temp4.f, ord(UserArea34));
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
              DispatchWindows(2, 1, 1, 80, Value3, 1, ord(UserArea32));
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
              if FileArea23<>0 then begin
                FileTagsAllocBufferFiles;
              end;
            end;
          end;
        end;
      end;
    until (LastKey=27) or (LastKey=301);                              { Check the keyboard input. }
    Value4 := ExtPArea26;
    if Value4=0 then begin
      Value4 := 1;
    end;
    if Arg14<>0 then begin
      PbFiArea2 := UserArea63;
    end else begin
      PbFiArea2 := CnstArea23View[Value4];
    end;
    FidoArea9 := SetTermKeys(PbFiArea2+'FILES.BBS', 1);
    for CallArea4 := 1 to Num do begin
      if PItems(Addr)^[CallArea4].a then begin
        inc(FileArea18);
        if FidoArea9 then begin
          writeln(PbFiArea18, PFields5(Addr)^.f[CallArea4].a);        { Finish the output line. }
        end;
        StrUtilCopyText(CnstArea97View[FileArea18].a, WordAt(PFields5(Addr)^.f[CallArea4].a, 1), 12);
        if Arg14<>0 then begin
          CnstArea96View[FileArea18].a := true;
        end else begin
          CnstArea96View[FileArea18].a := false;
        end;
      end;
      if FileArea18=92 then begin
        CallArea4 := Num;
      end;
    end;
    if FidoArea9 then begin
      close(PbFiArea18);                                              { Release the file handle. }
    end;
    if FileArea18=92 then begin
      TermKeysUpdateTermKeys19('Not room for all tagged files', 1);
    end;
    CloseWindow;
  end;


begin
  if maxavail<50000 then begin                                        { Check the largest free heap block. }
    TermKeysUpdateTermKeys19('Need more memory', 1);
  end else begin
    ModemEdUpdateModemEd21('Filelists', FileArea26, '*', 1, FileArea47);
    if FileArea47Value<>0 then begin
      Value2 := 0;
      UserArea6 := 1;
      SetuArea12 := TermKeysGetTermKeys30(Value2, 'Keyword or wildcard', 21, SetuArea);
      UserArea6 := 0;
      if (SetuArea12<>27) and (SetuArea12<>65535) then begin
        getmem(Addr, 41000);                                          { Allocate the work area. }
        fillchar(PByte(Addr)^, 41000, 0);
        if (pos('*', Temp)=0) and (pos('?', Temp)=0) then begin
          Value := 0;
        end else begin
          Value := 1;
        end;
        CallArea5 := 0;
        Num := 0;
        assign(PbFiArea18, FileArea26+FileArea47);
        {$I+}settextbuf(PbFiArea18, PbFiArea19, 4096); {$I-}
        reset(PbFiArea18);                                            { Open an existing file. }
        if ioresult=0 then begin
          OpenWindow(CentreCol-39, 4, char(CentreCol+40), char(10), ProtArea11, ProtArea11, 3, 0, ScrArea13,
  ' Searching list, any key to stop ');
          UserArea95 := ProtArea11;
          for CallArea4 := 1 to 5 do begin
            WriteAt(11, ord(CallArea4Ch), UserArea12);
          end;
          WriteAt(11, 0, UserArea8);
          WriteAt(11, 6, UserArea9);
          WriteAt(2, 1, 'Filelist');
          if Value<>0 then begin
            WriteAt(2, 2, 'Wildcard');
          end else begin
            WriteAt(2, 2, 'Keyword');
          end;
          WriteAt(2, 3, 'Lines');
          WriteAt(2, 4, 'Found');
          WriteAt(2, 5, 'Last');
          UserArea95 := ProtArea12;
          WriteAt(13, 1, FileArea47);
          WriteAt(13, 2, Temp);
          FidoArea9 := false;
          {$I+}while not eof(PbFiArea18) and (not FidoArea9 and (Num<500)) do begin{$I-}
            inc(CallArea5, 1);
            if CallArea5 mod 500=0 then begin
              WriteAt(13, 3, LongStr(CallArea5));
              WriteAt(13, 4, LongStr(Num));
              FidoArea9 := GetScreSave;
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
            inc(FileArea18);
            StrUtilCopyText(CnstArea97View[FileArea18].a, WordAt(PFields8(Addr)^.f, 1), 13);
            CnstArea96View[FileArea18].a := false;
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


procedure ShowFileTagsScreen;
var
  Temp5: TByteArray1004;
  Value5: byte;
  Value6: byte;
  Value7: byte;
  Temp6: TStr12;
  Value8: byte;
  Temp7: TByteArray1;
  Idx6: integer;
  Temp8: TByteArray12;
  Value9: byte;
  Temp9: TByteArray1;
  Value10: byte;
  Flag: boolean;
  Temp10: TItems4 absolute Value9;
  Temp11: TItems5 absolute Idx6;
  Temp12: TFields12 absolute Idx6;
  Temp13: TItems3 absolute Temp7;
  Temp14: TItems6 absolute Value8;
  Temp15: TCharArray1 absolute Value10;
  Temp16: TItems3 absolute Value9;

begin
  Flag := WinPArea14;
  Idx6 := 1;
  Value8 := 0;
  fillchar(Temp6, 1020, 0);                                           { Initialise the work area. }
  Value10 := ord(ScreenRows)-1;
  if Value10>60 then begin
    Value10 := 60;
  end;
  for SetuArea12 := 1 to Value10 do begin
    PbFiArea2Ch := chr(0);
    for CallArea4 := FileArea17+1 to ord(ScreenCols)-FileArea17-15 do begin
      PbFiArea2 := PbFiArea2+ReadCellChar(ord(CallArea4Ch), SetuArea12Value);
    end;
    for CallArea4 := 1 to ord(PbFiArea2Ch) do begin
      if PbFiArea2View[CallArea4]<' ' then begin
        PbFiArea2View[CallArea4] := chr(0);
      end;
    end;
    FileArea14 := char(pos('.', PbFiArea2));                          { Locate the text in the string. }
    if FileArea14<>#0 then begin
      SessArea9 := FileArea14;
      while not (PbFiArea2View[ord(FileArea14)] in [#32, '*']) and (FileArea14>#0) do begin
        dec(FileArea14);
      end;
      while not (PbFiArea2View[ord(SessArea9)] in [#32, '*']) and (SessArea9<PbFiArea2Ch) do begin
        inc(SessArea9);
      end;
      ImpoArea3 := copy(PbFiArea2, ord(FileArea14)+1, ord(SessArea9)-ord(FileArea14)-1);
      { Locate the text in the string. }
      if (pos('.', ImpoArea3)<10) and ((pos('.', ImpoArea3)>1) and ((ImpoArea3Value<=13) and ((pos(#0, ImpoArea3)=0) and (
  (
    ImpoArea3Value-pos('.', ImpoArea3)<=4) and (pos('..', ImpoArea3)=0))))) then begin
        inc(Value8);
        Temp10[Value8].a := copy(TrimChars(ImpoArea3, [32, 42..43, 63]), 1, 12);
        Temp11[Value8].a := char(SetuArea12Value);
        Temp12.f[Value8].a := ord(FileArea14)+1+FileArea17;
        Temp13[Value8].a := ord(SessArea9)-1+FileArea17;
      end else begin
        FileArea14 := char(pos('.', PbFiArea2));
        SessArea9 := chr(1);
        while (SessArea9<#4) and (PbFiArea2View[ord(FileArea14)+ord(SessArea9)]<>' ') do begin
          inc(SessArea9);
        end;
        if SessArea9<=#4 then begin
          SessArea9 := char(ord(FileArea14)+ord(SessArea9)-1);
          while (FileArea14>#0) and (PbFiArea2View[ord(FileArea14)-1]=' ') do begin
            dec(FileArea14);
          end;
          while (FileArea14>#0) and (PbFiArea2View[ord(FileArea14)-1]<>' ') do begin
            dec(FileArea14);
          end;
          if FileArea14=#0 then begin
            FileArea14 := chr(1);
          end;
          { Extract the required part of the string. }
          ImpoArea3 := copy(PbFiArea2, ord(FileArea14), ord(SessArea9)-ord(FileArea14)+1);
          if ImpoArea3Value<=13 then begin
            inc(Value8);
            Temp10[Value8].a := TrimChars(ImpoArea3, [32, 42..43, 63]);
            Temp11[Value8].a := char(SetuArea12Value);
            Temp12.f[Value8].a := ord(FileArea14)+FileArea17;
            Temp13[Value8].a := ord(SessArea9)+FileArea17;
          end;
        end;
      end;
    end else if (UserArea16<>' ') and (PbFiArea2Ch<>#0) then begin
      ImpoArea3 := PadRight(copy(PbFiArea2, 1, 9), 9);                { Extract the required part of the string. }
      if MailText=32 then begin
        FileArea14 := chr(1);
        while (FileArea14<#9) and (ImpoArea3View[ord(FileArea14)]<>32) do begin
          inc(FileArea14);
        end;
        if pos(#0, ImpoArea3)=0 then begin
          inc(Value8);
          Temp10[Value8].a := copy(ImpoArea3, 1, ord(FileArea14)-1);
          Temp11[Value8].a := char(SetuArea12Value);
          Temp12.f[Value8].a := FileArea17+1;
          Temp13[Value8].a := ord(FileArea14)-1+FileArea17;
        end;
      end;
    end;
  end;
  if Value8=0 then begin
    TermKeysUpdateTermKeys19('No filenames identified on screen', 1);
    Value8 := 1;
    Temp6 := '            ';
    Value7 := 1;
    Value6 := FileArea17+1;
    Value5 := FileArea17+12;
  end;
  { Save the screen for the dialogue. }
  OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, UserArea31, UserArea32, 0, 0, HostArea11, '');
  WriteColourAt(1, 1, EngArea48, PadRight('Tagger: Space Tag  +-* Tag all  E Edit  left/right+Shift to adjust size/line',
  ord(
    ScreenCols)));
  OpenWindow(ord(ScreenCols)-14, 1, ScreenCols, char(ord(ScreenRows)-1), UserArea31, UserArea32, 0, 0, HostArea11, '');
  UserArea95 := UserArea31;
  for CallArea4 := 1 to ord(ScreenRows)-1 do begin
    WriteAt(1, ord(CallArea4Ch), UserArea12+'             '+UserArea12);
  end;
  WinPArea14 := false;
  RunWindows4;
  for CallArea4 := 1 to Value8 do begin
    for SetuArea12 := 1 to FileArea18 do begin
      if UpdateApmiApmo4(Temp10[CallArea4].a)=CnstArea97View[SetuArea12].a then begin
        Temp14[CallArea4].a := true;
      end;
    end;
  end;
  UserArea95 := UserArea32;
  for CallArea4 := 1 to Value8 do begin
    if Temp14[CallArea4].a then begin
      WriteAt(ord(ScreenCols)-12, ord(Temp11[CallArea4].a), Temp10[CallArea4].a);
    end;
  end;
  repeat
    SetHelpTopic('FILETAGG.HLP', '');                                 { Select help for this screen. }
    for CallArea4 := 1 to Temp13[Idx6].a-Temp12.f[Idx6].a+1 do begin
      Temp15[CallArea4] := ReadCellAttr(Temp12.f[Idx6].a+CallArea4-1, ord(Temp11[Idx6].a));
      PutCellAttr(Temp12.f[Idx6].a+CallArea4-1, ord(Temp11[Idx6].a), UserArea34);
    end;
    UpdateOpCrt5(Temp12.f[Idx6].a+1+1, ord(Temp11[Idx6].a));
    UserArea95 := ModeArea39;
    WriteAt(ord(ScreenCols)-13, ord(Temp11[Idx6].a), #26);
    if DialArea2<>0 then begin
      UpdateMouseDrv;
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
    UpdateMouseDrv2;
    for CallArea4 := 1 to Temp13[Idx6].a-Temp12.f[Idx6].a+1 do begin
      PutCellAttr(Temp12.f[Idx6].a+CallArea4-1, ord(Temp11[Idx6].a), Temp15[CallArea4]);
    end;
    UserArea95 := UserArea32;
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
        WinPArea14 := true;
        SetuArea12 := WinPickGetWinPick22(3, ord(Temp11[Idx6].a), UserArea32, UserArea33, 12, Temp10[Idx6].a, SetuArea);
        LastKey := 0;                                                 { Check the keyboard input. }
        Temp14[Idx6].a := Temp16[Idx6].a<>0;
        WinPArea14 := false;
      end;
      61184, 13, 32: begin
        FidoArea9 := false;
        if LastKey=61184 then begin
          for CallArea4 := 1 to Value8 do begin
            if Temp11[CallArea4].a=UserArea22 then begin
              Idx6 := CallArea4;
              FidoArea9 := true;
            end;
          end;
        end else begin
          FidoArea9 := true;
        end;
        if FidoArea9 then begin
          Temp14[Idx6].a := not Temp14[Idx6].a;
          UserArea95 := UserArea32;
          if Temp14[Idx6].a then begin
            WriteAt(ord(ScreenCols)-12, ord(Temp11[Idx6].a), Temp10[Idx6].a);
          end else begin
            WriteAt(ord(ScreenCols)-12, ord(Temp11[Idx6].a), '            ');
          end;
          if (FileArea23<>0) and (LastKey<>61184) then begin          { Check the keyboard input. }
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
    if Temp14[CallArea4].a and (FileArea18<92) then begin
      Temp10[CallArea4].a := UpdateApmiApmo4(TrimChars(Temp10[CallArea4].a, [32]));
      FidoArea9 := true;
      for SetuArea12 := 1 to FileArea18 do begin
        if UpdateApmiApmo4(Temp10[CallArea4].a)=UpdateApmiApmo4(CnstArea97View[SetuArea12].a) then begin
          FidoArea9 := false;
        end;
      end;
      if FidoArea9 then begin
        inc(FileArea18);
        CnstArea97View[FileArea18].a := Temp10[CallArea4].a;
        if FileArea15<>(-1) then begin
          FileArea20View[FileArea18].a := FileArea15;
        end;
      end;
    end else if Temp14[CallArea4].a and (FileArea18>=92) then begin
      TermKeysUpdateTermKeys19('Not room for all tagged files', 1);
      CallArea4 := Value8;
    end;
  end;
  CloseWindow;
  CloseWindow;
  EngArea34 := 0;
  WinPArea14 := Flag;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


procedure FileTagsUpdateFileTags10(Arg3: byte);
var
  Temp17: TStr13;
  Temp18: TByteArray30;
  Value11: byte;
  Value12: byte;
  Addr2: pointer;
  Temp19: TByteArray1;
  Temp20: TStr12;
  Flag2: boolean;
  Value13: byte;
  Total2: longint;
  Temp21: TByteArray1;
  Temp22: TStr4;
  Temp23: TByteArray1;
  Temp24: TStr4;

  procedure FileTagsClearSearch;

  begin
    UserArea6 := 1;
    { Check the keyboard input. }
    LastKey := TermKeysGetTermKeys30(FileArea27, 'Wildcard/Keyword', 20, SetuArea);
    UserArea6 := 0;
    if (length(TrimRight(FileArea27))=0) or (LastKey=27) then begin
      LastKey := 0;
      exit;
    end;
    Flag2 := GetStrUtil8([42, 63], FileArea27);
    getmem(Addr2, 391);
    fillchar(PString(Addr2)^, 391, 0);
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea31, UserArea32, 1, 0, HostArea11,
  ' Searching for '''+FileArea27+''' ');
    UserArea95 := UserArea31;
    ProcessWindows(15, 1, 15, 23, ord(UserArea12));
    WriteAt(15, 0, 'Â');
    WriteAt(15, 24, 'Á');
    WriteAt(19, 24, UserArea14+RepeatChar(32, 55)+UserArea13);
    ColourRect(20, 24, 74, 24, ord(HostArea11));
    WriteColourAt(39, 24, HostArea11, 'Space=Next   Lines');          { Display the text with its screen attribute. }
    Value11 := 0;
    Value12 := 0;
    LastKey := 0;
    Value13 := 0;
    Total2 := 0;
    FindFirst(ExpandEnv(FileArea26)+'*.*', 32, Temp18);
    while (DosStatus=0) and ((LastKey=0) and (Value12=0)) do begin
      if pos('LISTPACK', Temp17)=0 then begin
        Temp20 := Temp17;
        assign(PbFiArea18, FileArea26+Temp17);                        { Associate the file with its DOS name. }
        {$I+}settextbuf(PbFiArea18, PbFiArea19, 4096); {$I-}
        reset(PbFiArea18);
        if ioresult=0 then begin
          inc(Value13);
          WriteColourAt(21, 24, HostArea11, NumberField(word(Value13), 2));
          WriteAt(24, 24, PadRight(Temp20, 12));
          CallArea5 := 0;
          LastKey := 0;
          {$I+}while not eof(PbFiArea18) and (not UpdateOpCrt and (Value12=0)) do begin{$I-}
            inc(CallArea5, 1);
            inc(Total2, 1);
            if Total2 mod 1000=0 then begin
              { Display the text with its screen attribute. }
              WriteColourAt(58, 24, HostArea11, NumberField(Total2, 7));
              WriteColourAt(66, 24, HostArea11, NumberField(CallArea5, 7));
            end;
            {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
            SetuArea12 := 0;
            if length(WordAt(PbFiArea2, 1))<>0 then begin
              if Flag2 and RunStrUtil2(copy(WordAt(PbFiArea2, 1), 1, 12), FileArea27) then begin
                SetuArea12 := 1;
                while (PbFiArea2View[SetuArea12]=' ') and (SetuArea12<60) do begin
                  inc(SetuArea12);
                end;
              end else if not Flag2 and (pos(FileArea27, UpdateApmiApmo4(PbFiArea2))<>0) then begin
                { Locate the text in the string. }
                SetuArea12 := pos(FileArea27, UpdateApmiApmo4(PbFiArea2));
              end;
            end;
            if SetuArea12<>0 then begin
              inc(Value11);
              PItems7(Addr2)^[Value11].a := Temp20;
              PFields16(Addr2)^.f[Value11].a := CallArea5;
              WriteColourAt(2, Value11, UserArea32, PadRight(Temp20, 12));
              if SetuArea12>61 then begin
                PbFiArea2 := copy(PbFiArea2, 19, 61);
                dec(SetuArea12, 18);
              end else begin
                PbFiArea2 := copy(PbFiArea2, 1, 61);                  { Extract the required part of the string. }
              end;
              WriteColourAt(17, Value11, UserArea33, PbFiArea2);
              if Flag2 then begin
                CallArea4 := 1;
                while (PbFiArea2View[CallArea4]<>' ') and (CallArea4<60) do begin
                  inc(CallArea4);
                end;
                ColourRect(SetuArea12+16, Value11, SetuArea12+14+CallArea4, Value11, ord(ModeArea39));
              end else begin
                ColourRect(SetuArea12+16, Value11, SetuArea12+15+FileArea27Value, Value11, ord(ModeArea39));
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
          NodeArea7 := ioresult;
        end;
      end;
      FindNext(Temp18);
    end;
    WriteColourAt(39, 24, HostArea11, '          ');                  { Display the text with its screen attribute. }
    WriteAt(58, 24, NumberField(Total2, 7));
    WriteAt(66, 24, '       ');
    FileArea14 := chr(1);
    if Value11=0 then begin
      TermKeysUpdateTermKeys19('No matches', 1);
    end else if Value11=1 then begin
      FileViewGetFileView3(FileArea26+PString(Addr2)^, 0, false, PFields17(Addr2)^.f);
    end else begin
      repeat
        SetHelpTopic('FILETAGG.HLP', '^hTurbo Search^n');             { Select help for this screen. }
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        LastKey := PickItem(1, Value11, FileArea14, ord(UserArea34), 1, 14, 2);
        if LastKey=13 then begin
          if SetuArea10=139 then begin
            ShowDialogsConfiguration;
          end else begin
            FileViewGetFileView3(FileArea26+PItems7(Addr2)^[ord(FileArea14)].a, 0, false, PFields16(Addr2)^.f[ord(
  FileArea14)].a);
          end;
        end;
      until LastKey=27;                                               { Check the keyboard input. }
    end;
    CloseWindow;
    freemem(Addr2, 391);
    DrawFileTags;
  end;


  procedure FileTagsUpdateFile(Arg14: byte);

  begin
    CallArea4 := 0;
    FindFirst(FileArea26+'LISTPACK.*', 32, PbSeArea409);              { Start the directory search. }
    if (DosStatus<>0) and (Arg14=0) then begin
      exit;
    end else if (DosStatus<>0) and (Arg14<>0) then begin
      TermKeysUpdateTermKeys19('Filelists were not packed', 1);
    end else begin
      FidoArea9 := true;
      if Arg14=0 then begin
        FidoArea9 := ConfirmChoice('Unpack filelists ?', 0, 1);
      end;
      if FidoArea9 then begin
        ChangeFaxTabl(FileArea26);
        if RunExternalProgram('', SetuArea111+' LISTPACK', 0, 1, 1) and ConfirmChoice('Erase packed file', 0, 1) then
  begin
          SetFaxTabl(FileArea26+HostArea53);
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
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    UserArea18 := 84;
    ModeArea24 := 86;
    UserArea19 := 65;
    ModeArea25 := 80;
    ModeArea26 := 85;
    ModeArea27 := 70;
    Temp22 := '^'+LongStr(word(ord(ModeArea39)));
    Temp24 := '^'+LongStr(word(ord(UserArea32)));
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
        ModemEdUpdateModemEd21('Filelists', FileArea26, '*', 1, PbFiArea2);
        if PbFiArea2Ch<>#0 then begin
          if SetuArea10=139 then begin
            ShowDialogsConfiguration;
          end else begin
            FileViewGetFileView3(FileArea26+PbFiArea2, 0, false, 0);
            DrawFileTags;
          end;
        end;
      end;
      3: begin
        RunFileTags3(Arg3);
      end;
      4: begin
        CallArea4 := 0;
        FindFirst(FileArea26+'*.*', 32, PbSeArea409);                 { Start the directory search. }
        while DosStatus=0 do begin
          if copy(HostArea53, 1, 8)<>'LISTPACK' then begin
            inc(CallArea4);
          end;
          FindNext(PbSeArea409);
        end;
        if CallArea4=0 then begin
          TermKeysUpdateTermKeys19('No more files to pack', 1);
        end else begin
          ChangeFaxTabl(FileArea26);
          if RunExternalProgram('', SetuArea110+' LISTPACK', 0, 1, 1) then begin
          end;
        end;
      end;
      5: begin
        FileTagsUpdateFile(1);
      end;
      6: begin
        FileArea47 := ShellDirectory;
        ShellDirectory := FExpand(FileArea26);
        ChangeFileMgr(1);
        ShellDirectory := FileArea47;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    end;
  until LastKey=27;
  LastKey := 0;
end;


procedure RunFileTags5(Arg3: boolean);
var
  Flag3: boolean;
  Temp25: TByteArray1;
  Idx7: integer;
  Idx8: integer;
  Value14: byte absolute Idx7;

  function ShowFileTagsList(var Arg19: openstring): boolean;
  var
    Temp26: TByteArray261;
    Value15: byte;
    Temp27: TItems9 absolute Temp26;

  begin
    ShowFileTagsList := false;
    fillchar(Temp26, 260, 0);                                         { Initialise the work area. }
    Value15 := 0;
    if TermKeysSetReset3('MAGIC.TXT') then begin
      {$I+}while (Value15<20) and not eof(PbFiArea18) do begin{$I-}
        {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
        if (PbFiArea2Ch<>#0) and (UserArea16<>'%') then begin
          inc(Value15);
          Temp27[Value15] := copy(WordAt(PbFiArea2, 1), 1, 12);
        end;
      end;
      {$I+}close(PbFiArea18); {$I-}
      { Save the screen for the dialogue. }
      OpenWindow(CentreCol+20, 3, char(CentreCol+35), char(Value15+4), UserArea31, UserArea32, 1, 0, HostArea11,
  ' Magic list ');
      WriteColourAt(3, Value15+1, UserArea31, '´ E Edit Ã');
      ColourRect(4, Value15+1, 11, Value15+1, ord(HostArea11));
      UserArea95 := UserArea32;
      for CallArea4 := 1 to Value15 do begin
        WriteAt(2, ord(CallArea4Ch), Temp27[CallArea4]);
      end;
      ProtArea3 := 1;
      ModeArea := 1;
      ModeArea36 := 6619205;
      { Check the keyboard input. }
      LastKey := PickItem(1, Value15, ProtArea3, ord(UserArea34), 1, 14, 0);
      if LastKey=13 then begin
        ShowFileTagsList := true;
        Arg19 := Temp27[ProtArea3];
      end else if (LastKey=69) or (LastKey=101) then begin
        ReportDialogsEditor(SetuArea96+'MAGIC.TXT');
      end;
      LastKey := 0;
      CloseWindow;
    end else if ConfirmChoice('Create MAGIC.TXT in utility path', 0, 1) then begin
      ReportDialogsEditor(SetuArea96+'MAGIC.TXT');
    end;
  end;


  procedure FileTagsUpdateFileTags11;
  var
    Idx: integer;
    Idx9: integer;

    procedure FileTagsFindFileEntry(var Arg20; var Arg16);
    var
      Temp28: TByteArray16;
      Temp29: TByteArray16 absolute Temp28;

    begin
      Temp29 := TByteArray16(Arg20);
      TByteArray16(Arg20) := TByteArray16(Arg16);
      TByteArray16(Arg16) := Temp29;
    end;


  begin
    for Idx := 2 to FileArea18 do begin
      for Idx9 := FileArea18 downto Idx do begin
        if CnstArea97View[Idx9-1].a>CnstArea97View[Idx9].a then begin
          FileTagsFindFileEntry(CnstArea97View[Idx9].a, CnstArea97View[Idx9-1].a);
        end;
      end;
    end;
  end;


begin
  Flag3 := EngArea31;
  EngArea31 := false;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea31, UserArea32, 3, 0, HostArea11, ' Tag menu ');
  RunWindows4;
  UserArea95 := UserArea31;
  WriteAt(19, 0, UserArea8);
  WriteAt(34, 0, UserArea8);
  WriteAt(49, 0, UserArea8);
  WriteAt(64, 0, UserArea8);
  for Idx7 := 1 to 23 do begin
    WriteAt(19, Value14, UserArea12+'              '+UserArea12+'              '+UserArea12+'              '+UserArea12);
  end;
  WriteAt(19, 24, UserArea9);
  WriteAt(34, 24, UserArea9);
  WriteAt(49, 24, UserArea9);
  WriteAt(64, 24, UserArea9);
  { Display the text with its screen attribute. }
  WriteColourAt(2, 0, HostArea11, ModeArea3+' Tag options '+ModeArea2);
  PutCellAttr(2, 0, UserArea31);
  PutCellAttr(16, 0, UserArea31);
  UserArea95 := UserArea32;
  WriteAt(2, 1, 'A Edit tagfile');
  WriteAt(2, 2, 'C Clear All');
  WriteAt(2, 3, 'D Delete ('+FileArea22+')');
  WriteAt(2, 4, 'L Load tagfile');
  WriteAt(2, 5, 'S Save tagfile');
  WriteAt(2, 6, 'E Edit entry');
  WriteAt(2, 7, 'I Import dir');
  WriteAt(2, 8, 'F Filelists');
  WriteAt(2, 10, 'M Magic G GenTag');
  WriteAt(2, 11, 'B Sort  U Untag');
  ColourRect(2, 1, 2, 11, ord(ModeArea39));
  ColourRect(10, 10, 10, 11, ord(ModeArea39));
  WriteAt(2, 12, 'Del Remove entry');
  ColourRect(2, 12, 4, 12, ord(ModeArea39));
  WriteAt(2, 15, 'Space');
  ColourRect(2, 15, 6, 15, ord(ModeArea39));
  WriteAt(2, 17, 'Return');
  ColourRect(2, 17, 7, 17, ord(ModeArea39));
  if Arg3 then begin
    WriteAt(2, 14, FileArea22+'=Request');
    PutCellAttr(2, 14, ModeArea39);
    WriteAt(2, 16, 'Toggle request');
    WriteAt(2, 18, 'Accept request');
    WriteAt(2, 19, '+-* Toggle All');
    ColourRect(2, 19, 4, 19, ord(ModeArea39));
    WriteAt(2, 20, 'Esc to abort');
  end else begin
    WriteAt(2, 14, FileArea22+'=Sent');
    ColourRect(2, 14, 2, 14, ord(ModeArea39));
    WriteAt(2, 16, 'Send name+Space');
    WriteAt(2, 18, 'Send name+Return');
    WriteAt(2, 19, '+ Tag+13 - Tag+32');
    PutCellAttr(2, 19, ModeArea39);
    PutCellAttr(11, 19, ModeArea39);
    WriteAt(2, 20, 'Esc to exit');
  end;
  ColourRect(2, 20, 4, 20, ord(ModeArea39));
  WriteAt(2, 21, 'Tagged files');
  WriteAt(2, 22, 'Tagged from:');
  DrawFileTags;
  WinPickUpdateWinPick20;
  repeat
    if FidoArea8<>0 then begin
      Idx7 := (FileArea19-21) div 15*23;
      Idx7 := FileArea20View[Idx7+FileArea20].a;
      if (Idx7=0) or (Idx7>PbFiArea3) then begin
        PbFiArea2Ch := chr(0);
      end else begin
        { Extract the required part of the string. }
        PbFiArea2 := copy(PFields18(DialArea27View[Idx7])^.f, 1, 16);
      end;
      WriteColourAt(2, 23, UserArea33, PadRight(PbFiArea2, 16));
    end;
    for Idx7 := 0 to 11 do begin
      PutCellAttr(FileArea19+Idx7, FileArea20Value, UserArea34);
    end;
    UpdateOpCrt5(FileArea19Value, FileArea20Value);
    LastKey := GetWinPick10(ScreSaveGetScreSave);
    SetHelpTopic('FILETAGG.HLP', '^hTag menu^n');
    for Idx7 := 0 to 11 do begin
      PutCellAttr(FileArea19+Idx7, FileArea20Value, UserArea33);
    end;
    case LastKey of                                                   { Check the keyboard input. }
      315: begin
        SetupIntlUpdateSetupIntl15;
      end;
      328: begin
        dec(FileArea20);
        if FileArea20<1 then begin
          FileArea20 := 23;
        end;
      end;
      336: begin
        inc(FileArea20);
        if FileArea20>23 then begin
          FileArea20 := 1;
        end;
      end;
      327: begin
        if FileArea20=1 then begin
          FileArea19 := 21;
        end else begin
          FileArea20 := 1;
        end;
      end;
      335: begin
        if FileArea20=23 then begin
          FileArea19 := 66;
        end else begin
          FileArea20 := 23;
        end;
      end;
      329: begin
        dec(FileArea20, 5);
        if FileArea20<1 then begin
          FileArea20 := 1;
        end;
      end;
      337: begin
        inc(FileArea20, 5);
        if FileArea20>23 then begin
          FileArea20 := 23;
        end;
      end;
      331: begin
        dec(FileArea19, 15);
        if FileArea19<21 then begin
          FileArea19 := 66;
        end;
      end;
      333: begin
        inc(FileArea19, 15);
        if FileArea19>66 then begin
          FileArea19 := 21;
        end;
      end;
      13, 32: begin
        if not Arg3 or (LastKey=32) then begin                        { Check the keyboard input. }
          Idx7 := (FileArea19-21) div 15*23;
          if CnstArea97View2[Idx7+FileArea20].a<>0 then begin
            if not Arg3 then begin
              if LastKey=13 then begin
                TermEngWriteWrite10(CnstArea97View[Idx7+FileArea20].a+#13, 0);
              end else begin
                TermEngWriteWrite10(CnstArea97View[Idx7+FileArea20].a+' ', 0);
              end;
              CnstArea96View[Idx7+FileArea20].a := true;
            end else begin
              CnstArea96View[Idx7+FileArea20].a := not CnstArea96View[Idx7+FileArea20].a;
            end;
            UserArea95 := ModeArea39;
            if CnstArea96View[Idx7+FileArea20].a then begin
              WriteAt(FileArea19-1, FileArea20Value, FileArea22);
            end else begin
              WriteAt(FileArea19-1, FileArea20Value, ' ');
            end;
          end;
          if FileArea23<>0 then begin
            inc(FileArea20);
            if FileArea20>23 then begin
              FileArea20 := 1;
              inc(FileArea19, 15);
              if FileArea19>66 then begin
                FileArea19 := 21;
              end;
            end;
          end;
        end;
      end;
      85: begin
        Idx7 := (FileArea19-21) div 15*23;
        CnstArea96View[Idx7+FileArea20].a := false;
        UserArea95 := ModeArea39;
        WriteAt(FileArea19-1, FileArea20Value, ' ');
      end;
      67: begin
        FileArea18 := 0;
        fillchar(FileArea18, 1477, 0);                                { Initialise the work area. }
        DrawFileTags;
      end;
      42, 43, 45: begin
        if Arg3 then begin
          case LastKey of
            42: begin
              for Idx7 := 1 to FileArea18 do begin
                CnstArea96View[Idx7].a := not CnstArea96View[Idx7].a;
              end;
            end;
            43: begin
              for Idx7 := 1 to FileArea18 do begin
                CnstArea96View[Idx7].a := true;
              end;
            end;
            45: begin
              for Idx7 := 1 to FileArea18 do begin
                CnstArea96View[Idx7].a := false;
              end;
            end;
          end;
          DrawFileTags;
        end else if LastKey<>42 then begin
          TermKeysUpdateTermKeys18('  ');
          for Idx7 := 1 to FileArea18 do begin
            WriteAt(3, 2, NumberField(Idx7, 2));
            if LastKey=43 then begin                                  { Check the keyboard input. }
              TermEngWriteWrite10(CnstArea97View[Idx7].a+#13, 0);
            end else begin
              TermEngWriteWrite10(CnstArea97View[Idx7].a+' ', 0);
            end;
            CnstArea96View[Idx7].a := true;
            WaitTicks(10);
            if UpdateOpCrt then begin
              Idx7 := FileArea18;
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
          if CnstArea96View[Idx7].a then begin
            for Idx8 := Idx7 to 91 do begin
              CnstArea97View3[Idx8] := CnstArea97View3[Idx8+1];
            end;
            fillchar(FileArea21, 16, 0);                              { Initialise the work area. }
            dec(FileArea18);
          end;
        end;
        if FileArea20=1 then begin
          FileArea19 := 21;
        end else begin
          FileArea20 := 1;
        end;
        DrawFileTags;
      end;
      69: begin
        Idx7 := (FileArea19-21) div 15*23;
        if Idx7+FileArea20>FileArea18 then begin
          if TermKeysGetTermKeys31(CnstArea97View[FileArea18+1].a, 'Edit entry', 1) then begin
            inc(FileArea18);
            CnstArea96View[FileArea18].a := Arg3;
          end;
        end else begin
          if TermKeysGetTermKeys31(CnstArea97View[Idx7+FileArea20].a, 'Edit entry', 1) then begin
          end;
          CnstArea96View[Idx7+FileArea20].a := Arg3;
        end;
        DrawFileTags;
      end;
      77: begin
        if FileArea18>=92 then begin
          TermKeysUpdateTermKeys19('Menu is full', 1);
        end else begin
          if ShowFileTagsList(CnstArea97View[FileArea18+1].a) then begin
            inc(FileArea18);
            CnstArea96View[FileArea18].a := Arg3;
          end;
          DrawFileTags;
        end;
      end;
      83: begin
        if (FileArea15>0) and (PFields20(DialArea27View[FileArea15])^.f<>0) then begin
          PbFiArea2 := PhonArea17+PFields21(DialArea27View[FileArea15])^.f+'.NOT';
        end else begin
          PbFiArea2 := SetuArea96+'TERMINAT.TAG';
        end;
        if TermKeysGetTermKeys31(PbFiArea2, ' Tag filename ', 0) then begin
          assign(PbFiArea18, PbFiArea2);                              { Associate the file with its DOS name. }
          reset(PbFiArea18);
          NodeArea7 := ioresult;
          FileArea14 := chr(0);
          if NodeArea7<>0 then begin
            rewrite(PbFiArea18);
            NodeArea7 := ioresult;
          end else begin
            NodeArea7 := 99;
            FileArea14 := ShowDialogs2('File exists, select action', 'Append', 'Overwrite', 'Cancel', 3, 1);
            if FileArea14<#3 then begin
              if FileArea14=#1 then begin
                append(PbFiArea18);                                   { Position at the end of the text file. }
              end else begin
                rewrite(PbFiArea18);
              end;
              NodeArea7 := ioresult;
            end;
          end;
          if NodeArea7=0 then begin
            for Idx7 := 1 to FileArea18 do begin
              {$I+}writeln(PbFiArea18, CnstArea97View[Idx7].a); {$I-}
            end;
            {$I+}close(PbFiArea18); {$I-}
          end else if NodeArea7<>99 then begin
            TermKeysUpdateTermKeys19('Could not write tagfile', 1);
          end;
        end;
      end;
      286, 65: begin
        if (FileArea15>0) and (PFields20(DialArea27View[FileArea15])^.f<>0) then begin
          PbFiArea2 := PhonArea17+PFields21(DialArea27View[FileArea15])^.f+'.NOT';
        end else begin
          PbFiArea2 := SetuArea96+'TERMINAT.TAG';
        end;
        if TermKeysGetTermKeys31(PbFiArea2, ' Tag filename ', 0) and ReportDialogsEditor(PbFiArea2) then begin
          DrawFileTags;
        end;
      end;
      76: begin
        if (FileArea15>0) and (PFields20(DialArea27View[FileArea15])^.f<>0) then begin
          PbFiArea2 := PhonArea17+PFields21(DialArea27View[FileArea15])^.f+'.NOT';
        end else begin
          PbFiArea2 := SetuArea96+'TERMINAT.TAG';
        end;
        if TermKeysGetTermKeys31(PbFiArea2, ' Tag filename ', 0) then begin
          assign(PbFiArea18, PbFiArea2);                              { Associate the file with its DOS name. }
          reset(PbFiArea18);
          if ioresult=0 then begin
            {$I+}while not eof(PbFiArea18) and (FileArea18<92) do begin{$I-}
              {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
              if (PbFiArea2Ch<>#0) and (UserArea16>' ') and not (UserArea16 in ['%', ';']) then begin
                inc(FileArea18);
                Idx7 := 1;
                while (PbFiArea2View[Idx7]<>' ') and ((CnstArea97View2[FileArea18].a<12) and (ord(PbFiArea2Ch)>=Idx7)) do
  begin
                  CnstArea97View[FileArea18].a := CnstArea97View[FileArea18].a+PbFiArea2View[Idx7];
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
        if FileArea18>0 then begin
          Idx7 := (FileArea19-21) div 15*23+FileArea20;
          if CnstArea97View2[Idx7].a<>0 then begin
            for Idx8 := Idx7 to FileArea18-1 do begin
              CnstArea97View3[Idx8] := CnstArea97View3[Idx8+1];
            end;
            CnstArea97View2[FileArea18].a := 0;
            CnstArea96View[FileArea18].a := false;
            FileArea20View[FileArea18].a := 0;
            dec(FileArea18);
            DrawFileTags;
          end;
        end;
      end;
      73: begin
        PbFiArea2 := SetuArea91+'*.*';
        UserArea6 := 1;
        Idx8 := TermKeysGetTermKeys30(PbFiArea2, 'Enter path+filename, wildcards allowed (*,?)', 70, SetuArea);
        UserArea6 := 0;
        if Idx8<>27 then begin
          if (PbFiArea2Ch=#0) or (PbFiArea2View[ord(PbFiArea2Ch)] in [':', '\']) then begin
            PbFiArea2 := PbFiArea2+'*.*';
          end;
          FindFirst(PbFiArea2, 32, PbSeArea409);                      { Start the directory search. }
          if DosStatus=0 then begin
            while (DosStatus=0) and (FileArea18<92) do begin
              inc(FileArea18);
              CnstArea97View[FileArea18].a := HostArea53;
              CnstArea96View[FileArea18].a := false;
              FindNext(PbSeArea409);
            end;
          end else begin
            TermKeysUpdateTermKeys19(FormatDialogsError(DosStatus), 1);
          end;
          DrawFileTags;
        end;
      end;
      71: begin
        UserArea6 := 1;
        Idx8 := TermKeysGetTermKeys30(FileArea29, 'Tagfile generator', 40, SetuArea-SetuArea2);
        UserArea6 := 0;
        if Idx8=13 then begin
          RunExternalProgram(FileArea29, '', 1, 0, 1);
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
  EngArea31 := Flag3;
end;

end.
