{ Terminal main screen / command-line start-up / chat. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit TermScr;
interface
uses Imports;
procedure WriteTermScr(Arg8: string; Arg7: byte);
procedure TermScrWriteClose(var Arg7);
procedure UpdateTermScr;
procedure TermScrUpdateTermScr10(Arg8: byte; Arg7: byte);
procedure TermScrUpdateTermScr12;
function TermScrFindDirectory(Arg7: TStr128): boolean;
function TermScrGetTermScr3(var Arg5; Arg6: byte; Arg8: byte; Arg7: byte): boolean;
procedure TermScrUpdateKeyboard;
procedure TermScrUpdateTermScr14;
procedure SetHistory;
procedure TermScrUpdateAbort(Arg7: byte);
procedure TermScrUpdateTermScr15(Arg6: byte; Arg8: byte; Arg7: byte);
procedure TermScrUpdateTermScr16;
procedure TermScrUpdateTermScr9;
implementation

procedure WriteTermScr(Arg8: string; Arg7: byte);

begin
  StartupUpdateStartup8;
  UserArea95 := StarArea7;
  PositionWindows2;
  if Arg7<>0 then begin
    UserArea95 := chr(135);
    writeln(StdOutput, #13#10'Fatal: '+Arg8+#10#10);                  { Finish the output line. }
  end else begin
    writeln(StdOutput, #13#10+Arg8+#10#10);
  end;
  RunWindows3;
  halt(255);
end;


procedure TermScrWriteClose(var Arg7);
var
  Value: TByteArray1;
  Temp: TStr54;
  Value2: byte absolute Temp;

begin
  Value2 := 0;
  ModemEdUpdateModemEd21('Translate', PhonArea17, 'XLT', 0, string(Arg7));
  if not GetFaxTabl(PhonArea17+string(Arg7)+'.XLT') and (byte(Arg7)<>0) then begin
    { Associate the file with its DOS name. }
    assign(ImpoArea12, ExpandEnv(PhonArea17+string(Arg7))+'.XLT');
    rewrite(ImpoArea12, 1);
    if ioresult=0 then begin
      Temp := 'Default';
      {$I+}blockwrite(ImpoArea12, Value2, 55); {$I-}
      for CallArea4 := 1 to 2 do begin
        for SetuArea12 := 0 to 255 do begin
          {$I+}blockwrite(ImpoArea12, SetuArea12, 1, PbFiArea); {$I-}
        end;
      end;
      PbFiArea2 := PadRight('', 33);
      {$I+}blockwrite(ImpoArea12, PbFiArea2, 33); {$I-}
      close(ImpoArea12);                                              { Release the file handle. }
      NodeArea7 := ioresult;
    end else begin
      TermKeysUpdateTermKeys19('Could not create default tables', 1);
    end;
  end;
end;


procedure UpdateTermScr;
var
  Addr: longint;
  Value3: word;
  Num: word absolute Addr;

  procedure TermScrUpdateBuffer;

  begin
    UserArea95 := EngArea48;
    WriteAt(1, ord(ScreenRows), PadRight(' K-Kill  I-Image  D-Buffer to disk  F-Find text  T-Tag files  G-Grab', ord(
    ScreenCols)-11)+UserArea12+'          ');
  end;


  procedure WriteBuffer;
  var
    Temp2: word;

  begin
    UserArea95 := EngArea48;
    WriteAt(ord(ScreenCols)-7, ord(ScreenRows), NumberField(Addr div word(ord(ScreenCols)), 3)+'/'+NumberField(Value3 div
  ord(ScreenCols), 3));
    { Allow for the width of the current screen. }
    if Value3-word(ord(ScreenRows)*ord(ScreenCols))>Addr then begin
      PbFiArea := Num;
      for SetuArea12 := 1 to ord(ScreenRows)-1 do begin
        Temp2 := word(ord(ScreenCols) shl 1)*(SetuArea12-1);
        for CallArea4 := 0 to ord(ScreenCols)-1 do begin
          memw[VideoSeg: CallArea4 shl 1+Temp2] := ord(PCharArray2(ScrArea8)^[PbFiArea+CallArea4])+swap(ord(PCharArray2(
  BaudRates)^[PbFiArea+CallArea4]));
        end;
        inc(PbFiArea, ord(ScreenCols));
      end;
    end else begin
      PbFiArea := Num;
      { Allow for the width of the current screen. }
      for SetuArea12 := 1 to (Value3-Addr) div word(ord(ScreenCols))-1 do begin
        Temp2 := word(ord(ScreenCols) shl 1)*(SetuArea12-1);
        for CallArea4 := 0 to ord(ScreenCols)-1 do begin
          memw[VideoSeg: CallArea4 shl 1+Temp2] := ord(PCharArray2(ScrArea8)^[PbFiArea+CallArea4])+swap(ord(PCharArray2(
  BaudRates)^[PbFiArea+CallArea4]));
        end;
        inc(PbFiArea, ord(ScreenCols));
      end;
      PbFiArea := 0;
      for SetuArea12 := (Value3-Addr) div word(ord(ScreenCols)) to ord(ScreenRows)-1 do begin
        Temp2 := word(ord(ScreenCols) shl 1)*(SetuArea12-1);
        for CallArea4 := 0 to ord(ScreenCols)-1 do begin              { Allow for the width of the current screen. }
          memw[VideoSeg: CallArea4 shl 1+Temp2] := ord(PCharArray2(ScrArea8)^[PbFiArea+CallArea4])+swap(ord(PCharArray2(
  BaudRates)^[PbFiArea+CallArea4]));
        end;
        inc(PbFiArea, ord(ScreenCols));
      end;
    end;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea31, UserArea32, 0, 0, HostArea11, '');
  RunWindows4;
  TermScrUpdateBuffer;
  if SetuArea22 mod ord(ScreenCols)=0 then begin
    Value3 := SetuArea22;
  end else begin
    Value3 := SetuArea22 div ord(ScreenCols)*ord(ScreenCols);
  end;
  Addr := EngArea45;
  dec(Addr, (ord(ScreenRows)-1)*ord(ScreenCols));
  if Addr<0 then begin
    Addr := Value3+Addr;
  end;
  WriteBuffer;
  LastKey := 0;                                                       { Check the keyboard input. }
  repeat
    SetHelpTopic('TERMINAT.HLP', '^hAlt-B^n');
    LastKey := ScreSaveGetScreSave;
    StartClock(6);
    if LastKey<>27 then begin
      case LastKey of
        315: begin
          SetupIntlUpdateSetupIntl15;
        end;
        328: begin
          dec(Addr, word(ord(ScreenCols)));
          if Addr<0 then begin
            { Allow for the width of the current screen. }
            Addr := Value3 div ord(ScreenCols)*ord(ScreenCols)-ord(ScreenCols);
          end;
          WriteBuffer;
        end;
        336: begin
          inc(Addr, word(ord(ScreenCols)));
          if Value3 div ord(ScreenCols)*ord(ScreenCols)-ord(ScreenCols)<Addr then begin
            Addr := 0;
          end;
          WriteBuffer;
        end;
        329: begin
          dec(Addr, ord(ScreenCols)*longint(ord(ScreenRows)-1));
          if Addr<0 then begin
            Addr := Value3+Addr;
          end;
          WriteBuffer;
        end;
        337: begin
          inc(Addr, ord(ScreenCols)*longint(ord(ScreenRows)-1));
          if Value3-ord(ScreenCols)<Addr then begin                   { Allow for the width of the current screen. }
            Addr := Addr-Value3;
          end;
          WriteBuffer;
        end;
        327: begin
          Addr := ord(ScreenCols) shl 1+EngArea45;
          WriteBuffer;
        end;
        335: begin
          Addr := EngArea45;
          dec(Addr, (ord(ScreenRows)-1-1)*ord(ScreenCols));
          if Addr<0 then begin
            Addr := Value3+Addr;
          end;
          WriteBuffer;
        end;
        75, 107: begin
          if ConfirmChoice('Delete buffer', 0, 1) then begin
            EngArea45 := 0;
            Addr := 0;
            for SetuArea12 := 0 to Value3-1 do begin
              PCharArray2(ScrArea8)^[SetuArea12] := chr(32);
              PCharArray2(BaudRates)^[SetuArea12] := KeysArea11;
            end;
            WriteBuffer;
          end;
        end;
        73, 105: begin
          TermScrUpdateTermScr10(ord(ScreenRows)-1, ord(ScreenCols));
        end;
        68, 100: begin
          PbFiArea2 := SetuArea93+KeysArea10+'.CAP';
          if TermKeysGetTermKeys31(PbFiArea2, ' Save buffer in which file ? ', 0) then begin
            assign(PbFiArea18, PbFiArea2);                            { Associate the file with its DOS name. }
            FidoArea9 := TermKeysSetClose2(PbFiArea18Value, PbFiArea2);
            if FidoArea9 then begin
              ImpoArea3 := PbFiArea2;
              UserArea95 := EngArea48;
              {$I+}writeln(PbFiArea18, #13#10+RepeatChar(ord(CallArea16), 79)); {$I-}
              {$I+}writeln(PbFiArea18, CentreText('Terminate scrollback buffer saved '+MenuFmtGetMenuFmt6+' '+
  MenuFmtReadTime2, 40)); {$I-}
              {$I+}writeln(PbFiArea18, RepeatChar(ord(CallArea16), 79)+#13#10); {$I-}
              SetuArea12 := 0;
              while SetuArea12<Value3 do begin
                if SetuArea12 mod 800=0 then begin
                  WriteAt(ord(ScreenCols)-7, ord(ScreenRows), NumberField(SetuArea12 div ord(ScreenCols), 3));
                end;
                PbFiArea2Ch := chr(0);
                for CallArea4 := 0 to ord(ScreenCols)-1 do begin      { Allow for the width of the current screen. }
                  PbFiArea2 := PbFiArea2+PCharArray2(ScrArea8)^[CallArea4+SetuArea12];
                end;
                {$I+}writeln(PbFiArea18, TrimRight(PbFiArea2)); {$I-}
                inc(SetuArea12, ord(ScreenCols));
              end;
              close(PbFiArea18);
              NodeArea7 := ioresult;
              if ConfirmChoice('View saved buffer', 0, 0) then begin
                ReportDialogsEditor(ImpoArea3);
              end;
              WriteAt(ord(ScreenCols)-7, ord(ScreenRows), NumberField(Addr div 80, 3));
            end else if LastKey<>27 then begin
              TermKeysUpdateTermKeys19('Unable to write to file', 1);
            end;
          end;
        end;
        70, 102: begin
          if TermKeysGetTermKeys31(ScrArea, 'Keyword', 1) then begin
            UserArea95 := EngArea48;
            SetuArea12 := 0;
            while (SetuArea12<Value3) and (LastKey<>27) do begin      { Check the keyboard input. }
              if SetuArea12 mod ord(ScreenCols)*10=0 then begin
                WriteAt(ord(ScreenCols)-7, ord(ScreenRows), NumberField(SetuArea12 div ord(ScreenCols), 3));
                if GetScreSave then begin
                  LastKey := ScreSaveGetScreSave;
                end;
              end;
              PbFiArea2Ch := ScreenCols;
              move(PCharArray2(ScrArea8)^[SetuArea12], mem[dseg: $17DB], ord(ScreenCols));
              PbFiArea2 := UpdateApmiApmo4(PbFiArea2);
              repeat
                PbFiArea := pos(ScrArea, PbFiArea2);                  { Locate the text in the string. }
                if PbFiArea<>0 then begin
                  for CallArea4 := 0 to ScrAreaValue-1 do begin
                    PCharArray2(BaudRates)^[SetuArea12+CallArea4+PbFiArea-1] := char(ord(PCharArray2(
  BaudRates)^[SetuArea12+CallArea4+PbFiArea-1]) or 128);
                  end;
                  for CallArea4 := 1 to PbFiArea do begin
                    PbFiArea2View[CallArea4] := chr(255);
                  end;
                end;
              until PbFiArea=0;
              inc(SetuArea12, ord(ScreenCols));
            end;
            WriteBuffer;
          end;
        end;
        84, 116, 364: begin
          ShowFileTagsScreen;
          WriteBuffer;
          TermScrUpdateBuffer;
        end;
        71, 103, 293: begin
          RunWinPick3;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
  RunWindows3;
end;


procedure TermScrUpdateTermScr10(Arg8: byte; Arg7: byte);
var
  Value: char;

  procedure TermScrWriteWrite(Arg17: byte; Arg18: byte; Arg19: byte; Arg20: byte);
  var
    Value4: char;
    Temp2: byte;
    Temp3: char;
    Num2: char;
    Num3: word;

  begin
    Num3 := 65535;
    for Temp2 := Arg18 to Arg20 do begin
      for Value4 := char(Arg17) to char(Arg19) do begin
        Num2 := ReadCellChar(ord(Value4), Temp2);
        Temp3 := ReadCellAttr(ord(Value4), Temp2);
        if (Value4=ScreenCols) and (Num2=' ') then begin              { Allow for the width of the current screen. }
          write(ScrArea25, FormCounGetFormCoun(ord(Temp3)));
          NodeArea7 := ioresult;
        end else begin
          if ord(Temp3)<>Num3 then begin
            write(ScrArea25, FormCounGetFormCoun(ord(Temp3)));
            NodeArea7 := ioresult;
          end;
          Num3 := ord(Temp3);
          write(ScrArea25, Num2);
          NodeArea7 := ioresult;                                      { Check the file operation. }
        end;
      end;
      writeln(ScrArea25);
      NodeArea7 := ioresult;
    end;
  end;


begin
  SetHelpTopic('TERMINAT.HLP', '^hAlt-I^n');                          { Select help for this screen. }
  UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
  Value := ShowDialogs2('Save picture to '+KeysArea10+'.CAP', 'Translate into ANSI', 'Save in ASCII', 'Skip', 0, ord(
  ScrArea23));
  case Value of
    #0, #3: begin
      exit;
    end;
  else
    ScrArea23 := Value;
  end;
  if EngArea14=0 then begin
    assign(ScrArea25, ExpandEnv(SetuArea93+KeysArea10)+'.CAP');       { Associate the file with its DOS name. }
    {$I+}settextbuf(ScrArea25, KeysArea42, 1024); {$I-}
    append(ScrArea25);
    if ioresult<>0 then begin
      rewrite(ScrArea25);
      if ioresult<>0 then begin
        TermKeysUpdateTermKeys19('Unable to open capture file', 1);
        exit;
      end;
    end;
  end;
  writeln(ScrArea25, #13#10+RepeatChar(ord(CallArea16), 79));         { Finish the output line. }
  writeln(ScrArea25, CentreText('Terminate image saved '+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2, 40));
  writeln(ScrArea25, RepeatChar(236, 79)+#13#10);
  NodeArea7 := ioresult;
  if ScrArea23=#1 then begin
    TermScrWriteWrite(1, 1, Arg7, Arg8);
  end else begin
    for SetuArea12 := 0 to Arg8-1 do begin
      PbFiArea2Ch := chr(0);
      for CallArea4 := 0 to Arg7-1 do begin
        { Access display memory directly. }
        PbFiArea2 := PbFiArea2+char(mem[VideoSeg: 160*SetuArea12+CallArea4 shl 1]);
      end;
      writeln(ScrArea25, TrimRight(PbFiArea2));
      NodeArea7 := ioresult;
    end;
  end;
  if EngArea14=0 then begin
    close(ScrArea25);
    NodeArea7 := ioresult;
  end;
  TermKeysUpdateTermKeys19('Image saved', 1);
end;


procedure TermScrUpdateTermScr12;
var
  Addr: longint;
  Temp4: longint;
  Num4: longint;
  Total: longint;
  Total2: longint;
  Num5: word;
  Num6: word;

  procedure TermScrUpdateTermScr11;
  var
    Temp5: TByteArray250;
    Value5: byte;
    Value6: byte;
    Temp6: TByteArray4;
    Temp7: TItems absolute Temp6;

  begin
    DialArea78 := 20224;
    ScrArea28 := sseg;
    ScrArea27 := ofs(Temp6);
    Intr(16, DialArea78);                                             { Call the Video BIOS. }
    if (DialArea78Value=79) and ((ScrArea26=0) and (Temp7='VESA')) then begin
      WriteAt(11, 9, LongStr(word(Value5))+'.'+LongStr(word(Value6)));
      ColourRect(2, 9, 15, 9, ord(ProtArea19));
    end;
  end;


  function TermScrGetTermScr2: longint;
  var
    Temp8: TStr15;
    Temp9: TByteArray1;
    Temp10: byte;
    Value7: byte;
    Temp11: TByteArray1;
    Total3: longint;
    Value8: byte absolute Temp8;

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), ScreenRows, char(7), char(7), 0, 0, char(0), '');
    RunWindows4;
    Total3 := 0;
    Temp10 := 0;
    StartClock(6);
    repeat
      Temp8 := ' ±±±±±±±±≤≤€€€€';
      inc(Temp10);
      for Value7 := 1 to 25 do begin
        if Temp10<16 then begin
          WriteAt(1, Value7, copy(Temp8, 16-Temp10, 15));
          inc(Total3, 1);
        end else if Temp10>81 then begin
          Temp8 := copy(Temp8, 1, 95-Temp10);                         { Extract the required part of the string. }
          if Value8=0 then begin
            Temp8 := ' ';
          end;
          WriteAt(Temp10-15, Value7, Temp8);
          inc(Total3, word(Value8));
          if (Value7=25) and (Temp10>=95) then begin
            Temp10 := 1;
          end;
        end else begin
          WriteAt(Temp10-15, Value7, Temp8);
          inc(Total3, 1);
        end;
      end;
    until ElapsedSecs(6)>4;
    CloseWindow;
    TermScrGetTermScr2 := Total3 div 5;
  end;


  procedure TermScrUpdateTermScr3(Arg19: byte; Arg20: byte);
  var
    Value4: byte;

  begin
    Value4 := Arg19+Arg20*12;
    if Arg20<0 then begin
      Arg20 := 0;
    end else if Arg20>7 then begin
      Arg20 := 7;
    end;
    RunSoundQ3(DgroArea116View[Value4]);
  end;


  procedure UpdateSound;
  var
    Temp2: integer;
    Temp3: TByteArray1;
    Temp11: TStr20;
    Temp12: TByteArray1;
    Temp13: TStr20;
    Value9: byte;
    Temp14: byte;

  begin
    SoundQUpdateSoundQ20;
    Temp11 := 'Q2W3ER5T6Y7U';
    Temp13 := 'ZSXDCVGBHNJM';
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-24, 2, char(CentreCol+23), char(24), ProtArea11, ProtArea11, 3, 1, ScrArea13,
  ' Internal/Sound-card test ');
    WriteAt(2, 2, 'Frequency');
    WriteAt(2, 4, 'Cursor up/down/pgdn/pgup to change');
    WriteAt(2, 5, '440 = The concert pitch');
    Temp2 := 440;
    UserArea95 := ProtArea12;
    WriteAt(5, 8, '⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø');
    WriteAt(5, 9, '≥                                    ≥');
    WriteAt(5, 10, '≥ ›  C# ›  D# ›  ›  F# ›  G# ›  A# › ≥');
    WriteAt(5, 11, '≥ C  ›  D  ›  E  F  ›  G  ›  A  ›  B ≥');
    WriteAt(5, 12, '≥ €  €  €  €  €  €  €  €  €  €  €  € ≥');
    WriteAt(5, 13, '≥                                    ≥');
    WriteAt(5, 14, '√ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥');
    WriteAt(5, 15, '≥    2     3        5     6     7    ≥');
    WriteAt(5, 16, '≥ Q     W     E  R     T     Y     U ≥');
    WriteAt(5, 17, '√ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥');
    WriteAt(5, 18, '≥    S     D        G     H     J    ≥');
    WriteAt(5, 19, '≥ Z     X     C  V     B     N     M ≥');
    WriteAt(5, 20, '¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ');
    repeat
      WriteColourAt(14, 2, ProtArea12, NumberField(Temp2, 5));        { Display the text with its screen attribute. }
      LastKey := GetWinPick10(ScreSaveGetScreSave);
      if LastKey=328 then begin
        inc(Temp2);
        RunSoundQ3(Temp2);
      end else if LastKey=329 then begin
        inc(Temp2, 50);
        RunSoundQ3(Temp2);
      end else if LastKey=336 then begin
        dec(Temp2);
        RunSoundQ3(Temp2);
      end else if LastKey=337 then begin
        dec(Temp2, 50);
        RunSoundQ3(Temp2);
      end else begin
        Value9 := pos(LastKeyCh, Temp11);                             { Locate the text in the string. }
        Temp14 := 3;
        if Value9=0 then begin
          Value9 := pos(LastKeyCh, Temp13);
          Temp14 := 4;
        end;
        if Value9>0 then begin
          PutCellAttr((Value9-1)*3+7, 12, ScrArea13);
          TermScrUpdateTermScr3(Value9, Temp14);
          UpdateOpCrt11(100);
          if not GetScreSave then begin
            SoundQUpdateSoundQ20;
          end;
          PutCellAttr((Value9-1)*3+7, 12, ProtArea12);
        end;
      end;
      if Temp2<0 then begin
        Temp2 := 6243;
      end else if Temp2>6243 then begin
        Temp2 := 0;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    SoundQUpdateSoundQ20;
    CloseWindow;
  end;


begin
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), ProtArea19, ProtArea18, 3, 0, ProtArea18,
  ' System information ');
  RunWindows4;
  UserArea95 := ProtArea19;
  WriteAt(48, 0, UserArea8);
  WriteAt(48, 24, UserArea9);
  ProcessWindows(48, 1, 48, 23, ord(UserArea12));
  WriteAt(36, 0, UserArea8);
  WriteAt(36, 24, UserArea9);
  ProcessWindows(36, 1, 36, 23, ord(UserArea12));
  WriteAt(21, 0, UserArea8);
  WriteAt(21, 24, UserArea9);
  ProcessWindows(21, 1, 21, 23, ord(UserArea12));
  WriteAt(1, 0, ModeArea3+' TERMINATE '+ModeArea2);
  UserArea95 := ProtArea18;
  ColourRect(2, 0, 12, 0, ord(ProtArea18));
  WriteAt(2, 2, 'Video adapter');
  WriteAt(2, 4, 'Hercules (720x348)');
  WriteAt(2, 5, 'CGA      (640x200)');
  WriteAt(2, 6, 'EGA      (640x350)');
  WriteAt(2, 7, 'MCGA     (640x480)');
  WriteAt(2, 8, 'VGA      (640x480)');
  WriteAt(2, 9, 'VESA');
  ColourRect(1, WindArea+4, 20, WindArea+4, ord(ProtArea19));
  TermScrUpdateTermScr11;
  WriteAt(23, 2, 'Multitasker');
  for CallArea4 := 1 to 8 do begin
    WriteAt(23, CallArea4+3, GetTaskEnv(CallArea4));
  end;
  if TaskArea>0 then begin
    ColourRect(22, TaskArea+3, 35, TaskArea+3, ord(ProtArea19));
  end;
  if (TaskArea in [2..3, 5]) and (TaskArea2<>0) then begin
    WriteAt(32, TaskArea+3, LongStr(word(DgroArea130))+ScrArea15+ZeroPad(word(TaskArea2Value), 2));
    ColourRect(32, TaskArea+3, 35, TaskArea+3, ord(ProtArea19));
  end;
  WriteAt(24, 20, 'Screen CPS');
  PutCellAttr(24, 20, ProtArea19);
  WriteAt(38, 2, 'Processor');
  for CallArea4 := 0 to 10 do begin
    WriteAt(38, CallArea4+4, GetCpuProbe(ord(CallArea4Ch)));
  end;
  if (ScrArea3<>(-1)) and (TaskArea<>1) then begin
    ColourRect(37, ScrArea3+4, 47, ScrArea3+4, ord(ProtArea19));
  end;
  WriteAt(38, 15, 'Cache');
  PutCellAttr(38, 15, ProtArea19);
  WriteAt(50, 1, 'Terminate        '+StarArea10);
  WriteAt(50, 2, 'Online time');
  WriteAt(50, 3, 'Date');
  WriteAt(50, 4, 'Time');
  WriteAt(50, 5, 'Operating system');
  if (lo(DosVersion)>=20) and (hi(DosVersion)>=30) then begin
    WriteAt(67, 5, 'OS/2 '+LongStr(hi(DosVersion) div 10)+ScrArea15+ZeroPad(hi(DosVersion) mod 10, 2));
  end else if lo(DosVersion)>=20 then begin
    WriteAt(67, 5, 'OS/2 '+LongStr(lo(DosVersion) div 10)+ScrArea15+ZeroPad(word(hi(DosVersion)), 2));
  end else begin
    WriteAt(67, 5, 'DOS  '+LongStr(word(lo(DosVersion)))+ScrArea15+ZeroPad(word(hi(DosVersion)), 2));
  end;
  WriteAt(50, 6, 'FILES=           '+LongStr(RunCpuProbe4));
  if (ScrArea3<>(-1)) and ((ScrArea3<>1) and (TaskArea<>1)) then begin
    WriteAt(50, 7, 'CPU speed ');
    RunCpuProbe7(Num5, Num6);
    WriteAt(67, 7, LongStr(Num5)+ScrArea15+LongStr(Num6)+' MHz');
  end;
  WriteAt(50, 8, 'Speed index');
  WriteAt(50, 9, 'MSCDEX (CD-ROM)');
  if CdPlArea<>0 then begin
    if CdPlArea2=0 then begin
      WriteAt(67, 9, '<2.00');
    end else begin
      WriteAt(67, 9, LongStr(word(DgroArea67))+ScrArea15+ZeroPad(word(CdPlArea2Value), 2));
    end;
  end else begin
    WriteAt(67, 9, 'No');
  end;
  WriteAt(50, 10, 'Mouse');
  if MousArea6<>0 then begin
    WriteAt(67, 10, 'Installed');
  end else begin
    WriteAt(67, 10, 'None');
  end;
  WriteAt(50, 11, 'Biosdate         '+ScrArea9);
  WriteAt(50, 12, 'IBM PS/2         '+YesNo(StarArea21));
  WriteAt(50, 13, 'SHARE.EXE        '+YesNo(DgroArea54));
  WriteAt(50, 14, 'SuperStor        '+YesNo(boolean(DgroArea55)));
  WriteAt(50, 15, 'Stacker          No');
  if DgroArea64<>0 then begin
    WriteAt(67, 15, LongStr(word(DgroArea65))+ScrArea15+ZeroPad(word(DgroArea64Value), 2));
  end;
  WriteAt(50, 16, 'DoubleSpace      '+YesNo(boolean(DgroArea56)));
  WriteAt(50, 17, 'Co-processor     '+YesNo(CpuPArea9));
  WriteAt(50, 18, 'Code page        '+LongStr(PbSeArea5));
  WriteAt(50, 19, 'IPX              '+YesNo(boolean(DgroArea62)));
  WriteAt(50, 20, 'Screen segment   $'+VideHelpGetVideHelp2(VideoSeg));
  WriteAt(50, 21, '4DOS             No');
  if DgroArea60<>0 then begin
    WriteAt(67, 21, LongStr(word(DgroArea60Value))+ScrArea15+ZeroPad(word(DgroArea61), 2));
  end;
  WriteAt(50, 22, 'XMS Free         0kb');
  WriteAt(50, 23, 'EMS Free         0kb');
  if GetXmsDrv and not GetXmsDrv2(CallArea4, SetuArea12) then begin
    WriteAt(67, 22, LongStr(CallArea4)+'kb');
  end;
  if DetectEms then begin
    WriteAt(67, 23, LongStr(EmsProbeGetEmsProbe3*16)+'kb');
  end;
  ColourRect(67, 1, 78, 23, ord(ProtArea19));
  WriteAt(2, 11, 'Sound (Test)');
  PutCellAttr(9, 11, ProtArea19);
  WriteAt(2, 13, 'Adlib');
  WriteAt(2, 14, 'Soundblaster');
  if (SounArea9<>0) and (ScrArea2=0) then begin
    ColourRect(2, 13, 6, 13, ord(ProtArea19));
  end;
  if ScrArea2<>0 then begin
    WriteAt(15, 14, '$'+copy(VideHelpGetVideHelp2(ScrArea2), 2, 3));
    ColourRect(2, 14, 18, 14, ord(ProtArea19));
  end;
  if CpuPArea2<>0 then begin
    WriteAt(2, 17, 'HyperDisk');
    ColourRect(2, 17, 10, 17, ord(ProtArea19));
  end else begin
    WriteAt(2, 17, 'DiskCache');
    if CpuPArea<>0 then begin
      ColourRect(2, 17, 10, 17, ord(ProtArea19));
      WriteAt(16, 17, LongStr(word(DgroArea58))+ScrArea15+ZeroPad(word(CpuPAreaValue), 2));
      CpuProbeCallDos(Temp4, Num4, Total, Total2);
      UserArea95 := ProtArea18;
      if (Temp4<>1) or (Num4<>1) then begin
        WriteAt(2, 18, 'Hits   '+NumberField(Temp4, 11));
        WriteAt(2, 19, 'Misses '+NumberField(Num4, 11));
        if Temp4+Num4<>0 then begin
          WriteAt(2, 20, '% Hits '+NumberField(Temp4*100 div (Temp4+Num4), 11));
        end;
      end;
      WriteAt(2, 21, 'Size   '+NumberField(Total, 11));
      WriteAt(2, 22, 'Windows'+NumberField(Total2, 11));
    end;
  end;
  UserArea95 := ProtArea19;
  DgroArea162 := 0;
  if ScrArea6=0 then begin
    WriteAt(67, 2, 'Offline');
  end;
  StartClock(8);                                                      { Mark the start of the interval. }
  LastKey := 0;
  repeat
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;
      if GetWinPick10(LastKey)=83 then begin
        WriteAt(22, 21, StrUtilCopyText3(TermScrGetTermScr2, 12));
        LastKey := 0;
      end else if GetWinPick10(LastKey)=84 then begin
        UpdateSound;
        LastKey := 0;                                                 { Check the keyboard input. }
      end else if GetWinPick10(LastKey)=67 then begin
        if ScrArea3>=8 then begin
          if TaskArea<>0 then begin
            TermKeysUpdateTermKeys19('Does not work under a multitasker', 1);
          end else begin
            CallArea4 := ord(ShowDialogs2('Change internal processor cache', 'On', 'Off', 'Exit', 3, 3));
            if CallArea4=1 then begin
              RunCpuProbe;
            end else if CallArea4=2 then begin
              RunCpuProbe2;
            end;
          end;
        end else begin
          TermKeysUpdateTermKeys19('Not available', 1);
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    end;
    if DgroArea162View<>MenuFmtReadTime3 then begin
      if ScrArea6<>0 then begin
        WriteAt(67, 2, GetMenuFmt(1));
      end;
      WriteAt(67, 3, TrimChars(MenuFmtGetMenuFmt6, [32])+' ');
      WriteAt(67, 4, MenuFmtReadTime3);
      DgroArea162View := MenuFmtReadTime3;
    end;
    if not GetScreSave then begin
      Addr := TermKeysGetTermKeys16;
      if not GetScreSave then begin
        WriteAt(67, 8, LongStr(Addr div 10)+ScrArea15+LongStr(Addr mod 10)+'  ');
      end;
    end;
    TaskEnvUpdateTaskEnv5;
  until LastKey=27;                                                   { Check the keyboard input. }
  WinPickUpdateWinPick20;
  CloseWindow;
end;


function TermScrFindDirectory(Arg7: TStr128): boolean;
var
  ArgView: byte absolute Arg7;
  ArgView2: TFields absolute Arg7;
  ArgView3: TFields2 absolute Arg7;

begin
  TermScrFindDirectory := false;
  if ArgView<>0 then begin
    if (ArgView>1) and (ArgView2.f=58) and (ArgView3.f in [65..90]) and (DiskSize(ArgView3.f-64)=(-1)) then begin
      TermKeysUpdateTermKeys19('Drive not found', 1);
    end else begin
      FindFirst(ExpandEnv(Arg7)+'*.*', 32, PbSeArea409);              { Start the directory search. }
      if (DosStatus=0) or (DosStatus=18) then begin
        TermScrFindDirectory := true;
      end else if ConfirmChoice('Directory not found, try to create ?', 0, 1) then begin
        if FaxTablGetFaxTabl6(Arg7) then begin
          TermScrFindDirectory := true;
        end else begin
          TermKeysUpdateTermKeys19('Could not create directory', 1);
        end;
      end;
    end;
  end else begin
    TermScrFindDirectory := true;
  end;
end;


function TermScrGetTermScr3(var Arg5; Arg6: byte; Arg8: byte; Arg7: byte): boolean;
var
  Temp15: TStr128;
  Addr2: pointer;
  Temp16: TByteArray1;
  Temp17: TStr12;
  Value10: byte;
  Value11: byte absolute Temp15;
  Temp18: TFields absolute Temp15;
  Temp19: TFields2 absolute Temp15;
  Temp20: TByteArray129 absolute Temp15;

  procedure TermScrFindFile(Arg20: TStr128);
  var
    Temp21: TStr13;
    Temp22: TByteArray8;
    Value12: byte;
    Temp23: TByteArray21;

  begin
    { Display the text with its screen attribute. }
    WriteColourAt(2, 2, ModeArea39, PadRight(copy(Arg20, 1, 70), 70));
    FindFirst(Arg20+'\'+Temp17, 39, PbSeArea409);
    while DosStatus=0 do begin
      if Value10<20 then begin
        inc(Value10);
        PItems2(Addr2)^[Value10] := Arg20+'\'+HostArea53;
        WriteColourAt(2, Value10+3, UserArea33, PItems2(Addr2)^[Value10]);
      end else begin
        for CallArea4 := 1 to 19 do begin
          PItems2(Addr2)^[CallArea4] := PItems2(Addr2)^[CallArea4+1];
        end;
        PItems2(Addr2)^[Value10] := Arg20+'\'+HostArea53;
        DispatchWindows(1, 2, 4, 70, 23, 1, ord(UserArea32));
        { Display the text with its screen attribute. }
        WriteColourAt(2, Value10+3, UserArea33, PItems2(Addr2)^[Value10]);
      end;
      FindNext(PbSeArea409);
    end;
    FindFirst(Arg20+'\*.*', 63, Temp23);
    while (DosStatus=0) and not GetScreSave do begin
      if length(Arg20+'\'+Temp21)>129 then begin
        exit;
      end;
      if (Temp21<>'.') and ((Temp21<>'..') and (Value12 and 16=16)) then begin
        TermScrFindFile(Arg20+'\'+Temp21);
      end;
      FindNext(Temp23);                                               { Continue the directory search. }
    end;
  end;


begin
  Temp15 := TStr128(Arg5);
  getmem(Addr2, 2580);
  TermScrGetTermScr3 := true;
  if Value11<>0 then begin
    if (Value11>1) and (Temp18.f=58) and (Temp19.f in [65..90]) and (DiskSize(Temp19.f-64)=(-1)) then begin
      TermKeysUpdateTermKeys19('Drive not found', 1);
      TermScrGetTermScr3 := false;
    end else begin
      assign(ImpoArea12, Temp15);                                     { Associate the file with its DOS name. }
      FileArea14 := FaxArea8;
      FaxArea8 := chr(192);
      reset(ImpoArea12, 128);
      FaxArea8 := FileArea14;
      NodeArea7 := ioresult;
      if NodeArea7=0 then begin
        close(ImpoArea12);
        NodeArea7 := ioresult;
      end;
      if (NodeArea7Value in [2..3]) and (Arg7=0) then begin
        TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea7), 1);
      end else if (NodeArea7Value in [2..3, 18]) and (Arg7<>0) then begin
        CallArea4 := Value11;
        while (CallArea4>1) and not (Temp20[CallArea4-1] in [58, 92]) do begin
          dec(CallArea4);
        end;
        Temp17 := copy(Temp15, CallArea4, 255);                       { Extract the required part of the string. }
        PbFiArea2 := copy(Temp15, 1, CallArea4-1);
        Value10 := 0;
        FindFirst(Temp15, 32, PbSeArea409);
        while (DosStatus=0) and (Value10<20) do begin
          inc(Value10);
          PItems2(Addr2)^[Value10] := PbFiArea2+HostArea53;
          FindNext(PbSeArea409);
        end;
        FidoArea9 := true;
        if (Arg8<>0) and (Value10=0) then begin
          FidoArea9 := ConfirmChoice('File not found. Scan drives for matches', 0, 1);
        end;
        if FidoArea9 then begin
          if Value10=1 then begin
            Temp15 := PString(Addr2)^;
            WinPickUpdateWinPick20;
          end else begin
            { Save the screen for the dialogue. }
            OpenWindow(1, 1, ScreenCols, char(25), UserArea31, UserArea32, 3, 0, HostArea11,
    ' File finder: Space=Next drive, Return=Select, ESC=Abort ');
            RunWindows4;
            WriteAt(2, 1, 'Searching for: ');
            WriteColourAt(17, 1, UserArea33, Temp17);
            if Value10=0 then begin
              if (PbFiArea2Ch=#0) or (ImpoArea2<>':') then begin
                PbFiArea2 := StarArea14;
              end;
              HostArea7 := UserArea16;
              TermScrFindFile(copy(PbFiArea2, 1, 2));
              if GetScreSave then begin
                LastKey := ScreSaveGetScreSave;                       { Check the keyboard input. }
              end;
              InfoArea4 := chr(66);
              while (InfoArea4<'Z') and ((LastKey<>13) and (LastKey<>27)) do begin
                if GetScreSave then begin
                  LastKey := ScreSaveGetScreSave;
                end;
                InfoArea4 := char(ord(InfoArea4)+1);
                CallArea5 := ord(InfoArea4)-64;
                CallArea6 := longint(1) shl CallArea5;
                if (HostArea7<>InfoArea4) and ((ScrArea16 and CallArea6<>0) and (DiskSize(ord(InfoArea4)-64)<>(-1))) then
  begin
                  TermScrFindFile(InfoArea4+':');
                end;
              end;
            end else if Value10>1 then begin
              for CallArea4 := 1 to Value10 do begin
                WriteAt(2, CallArea4+3, PItems2(Addr2)^[CallArea4]);
              end;
            end;
            if Value10=0 then begin
              if LastKey<>27 then begin                               { Check the keyboard input. }
                TermKeysUpdateTermKeys19('Could not find file', 1);
              end;
              TermScrGetTermScr3 := false;
            end else if Value10=1 then begin
              Temp15 := PString(Addr2)^;
              WinPickUpdateWinPick20;
            end else begin
              WinPickUpdateWinPick20;
              FileArea14 := chr(1);
              { Allow for the width of the current screen. }
              LastKey := PickItem(4, Value10, FileArea14, ord(UserArea34), 2, ord(ScreenCols)-3, 0);
              if LastKey<>27 then begin
                Temp15 := PItems2(Addr2)^[ord(FileArea14)];
              end else begin
                TermScrGetTermScr3 := false;
              end;
            end;
            CloseWindow;
          end;
        end else begin
          TermScrGetTermScr3 := false;
        end;
      end else if NodeArea7<>0 then begin
        TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea7), 1);
        TermScrGetTermScr3 := false;
      end;
    end;
  end;
  TStr128(Arg5) := copy(Temp15, 1, Arg6);                             { Extract the required part of the string. }
  freemem(Addr2, 2580);
end;


procedure TermScrUpdateKeyboard;

begin
  PbFiArea2 := ShowDialogsPassword('Lock keyboard');
  if (LastKey=13) and (PbFiArea2Ch<>#0) then begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-9, 7, char(CentreCol+9), char(11), char(112), char(112), 3, 2, char(112), '');
    RunWindows4;
    WriteAt(2, 2, 'Keyboard locked');
    StartClock(6);
    repeat
      ScreSaveGetScreSave;
      ImpoArea3 := ShowDialogsPassword('Unlock keyboard');
      if (LastKey=13) and ((ImpoArea3Value<>0) and (PbFiArea2<>ImpoArea3)) then begin
        for SetuArea12 := 1 to 3 do begin
          for CallArea4 := 1200 downto 800 do begin
            RunSoundQ3(CallArea4);
            UpdateOpCrt11(2);
            RunSoundQ3(1300-CallArea4);
            UpdateOpCrt11(2);
          end;
        end;
        SoundQUpdateSoundQ20;
      end;
      WinPickUpdateWinPick20;
    until PbFiArea2=ImpoArea3;
    CloseWindow;
  end;
end;


procedure TermScrUpdateTermScr14;

  procedure SetData;
  var
    Temp2: word;
    Num2: word;
    Temp24: TByteArray130;
    Temp25: TByteArray256;
    Num7: word;
    Temp26: TFields4 absolute Temp24;
    Temp27: TFields3 absolute Num7;

  begin
    ChangeFileMgr(2);
    if PbFiArea2Ch<>#0 then begin
      assign(Temp26, PbFiArea2);                                      { Associate the file with its DOS name. }
      reset(Temp26, 1);
      if ioresult=0 then begin
        Num7 := ord(ShowDialogs2('Select speed', 'Slowest', 'Medium', 'Fastest', 0, 1));
        if Num7<>0 then begin
          StartClock(6);
          LastKey := 0;
          repeat
            blockread(Temp26, Temp25, 256, Temp2);
            for Num2 := 1 to Temp2 do begin
              EngArea47(Temp27.f[Num2]);
              UpdateScroll;
              if Num7=1 then begin
                UpdateOpCrt11(5);
              end else if Num7=2 then begin
                UpdateOpCrt11(2);
              end;
            end;
            if GetScreSave then begin
              LastKey := ScreSaveGetScreSave;                         { Check the keyboard input. }
            end;
          until (LastKey=27) or ((Temp2=0) or (Temp2<>256));
          if LastKey<>27 then begin
            TermKeysUpdateTermKeys20('Data pumped through in '+LongStr(ElapsedSecs(6))+' seconds', 50, 1);
          end;
        end;
        close(Temp26);
        NodeArea7 := ioresult;
      end;
    end;
  end;


  procedure TermScrUpdateTermScr13;
  var
    Temp2: word;
    Temp28: TByteArray14;
    Value13: byte absolute Temp2;

    function GetWait(Arg21: byte; var Arg22): boolean;

    begin
      GetWait := false;
      TermEngWriteWrite10('ATS'+LongStr(word(Arg21))+'?'+#13, 0);
      WaitTicks(10);
      StartClock(6);                                                  { Mark the start of the interval. }
      PbFiArea2Ch := chr(0);
      ImpoArea3Value := 0;
      FidoArea9 := false;
      ImpoArea := false;
      repeat
        if TermEngGetTermEng9(InfoArea4) then begin
          if InfoArea4 in ['0'..'9'] then begin
            PbFiArea2 := PbFiArea2+InfoArea4;
            FidoArea9 := true;
          end else if FidoArea9 and not (InfoArea4 in ['0'..'9']) then begin
            ImpoArea := true;
          end;
        end;
      until ImpoArea or ((ElapsedSecs(6)>3) or GetScreSave);
      if GetScreSave then begin
        SetuArea12 := ScreSaveGetScreSave;
      end;
      if ImpoArea then begin
        GetWait := true;
        word(Arg22) := LeadingNumber(PbFiArea2);
      end;
    end;


  begin
    UpdateWindows;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-27, 1, char(CentreCol+27), char(21), UserArea31, UserArea32, 3, 1, HostArea11, ' S-registers ');
    RunWindows4;
    WriteAt(2, 1, 'Reg Default Current Command');
    WriteAt(2, 3, 'S0        0         Rings to answer');
    WriteAt(2, 4, 'S1        0         Ring counter');
    WriteAt(2, 5, 'S2       43         Escape code (ASCII 0-127)');
    WriteAt(2, 6, 'S3       13         Carriage return (ASCII 0-127)');
    WriteAt(2, 7, 'S4       10         Line feed (ASCII 0-127)');
    WriteAt(2, 8, 'S5        8         Backspace (ASCII 0-33)');
    WriteAt(2, 9, 'S6        2         Wait period for dialtone');
    WriteAt(2, 10, 'S7       30         Wait for ring-back/carrier');
    WriteAt(2, 11, 'S8        2         Comma pause time');
    WriteAt(2, 12, 'S9        6         Carrier recognize wait');
    WriteAt(2, 13, 'S10       7         Carrier loss wait');
    WriteAt(2, 14, 'S11      70         Reserved (Dial speed)');
    WriteAt(2, 15, 'S12      50         Escape code guard time');
    WriteAt(2, 17, 'S?');
    WriteAt(2, 19, 'Save in modem');
    UserArea95 := UserArea33;
    TermEngWriteWrite10('ATE0'#13, 0);
    WaitTicks(50);
    FlushInBuffer(longint(EngArea8));
    for Temp2 := 0 to 12 do begin
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;                               { Check the keyboard input. }
      end;
      if LastKey=27 then begin
        Temp2 := 12;
      end else begin
        if GetWait(Value13, PbFiArea) then begin
          Temp28[Temp2] := PbFiAreaValue;
          WriteAt(18, Temp2+3, NumberField(word(Temp28[Temp2]), 3));
        end;
        FlushInBuffer(longint(EngArea8));
        WaitTicks(20);
        while TermEngGetTermEng9(HostArea7) do begin
        end;
      end;
    end;
    FlushInBuffer(longint(EngArea8));
    ImpoArea3Value := 0;
    FileArea14 := chr(1);
    repeat
      ModeArea20 := 0;
      ModeArea21 := 0;
      SetHelpTopic('TERMINAT.HLP', '^hAlt-M^n');                      { Select help for this screen. }
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(3, 17, FileArea14, ord(UserArea34), 2, 5, 0);
      if LastKey=13 then begin
        if FileArea14=#15 then begin
          PbFiArea := 0;
          if DrawWinPick4(18, 17, ord(UserArea33), SetuArea20, 3, 999, PbFiArea)=13 then begin
            if GetWait(PbFiAreaValue, PbFiArea) then begin
              WriteAt(22, 17, '= '+NumberField(PbFiArea, 3));
            end else begin
              WriteAt(18, 17, '            ');
            end;
          end;
        end else if FileArea14=#17 then begin
          ImpoArea3 := 'AT&W'#13;
          SetuArea12 := GetTermEng3(18, 19, 30, ImpoArea3);
        end else begin
          PbFiArea := Temp28[ord(FileArea14)-1];
          SetuArea12 := DrawWinPick4(18, ord(FileArea14)+1+1, ord(UserArea33), SetuArea20, 3, 999, PbFiArea);
          TermEngWriteWrite10('ATS'+LongStr(ord(FileArea14)-1)+'='+LongStr(PbFiArea)+#13, 0);
          WaitTicks(50);
          FlushInBuffer(longint(EngArea8));
          if GetWait(ord(FileArea14)-1, PbFiArea) then begin
            Temp28[ord(FileArea14)-1] := PbFiAreaValue;
          end;
          WriteAt(18, ord(FileArea14)+1+1, NumberField(word(Temp28[ord(FileArea14)-1]), 3));
        end;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    CloseWindow;
    UpdateWindows2;
    TermEngWriteWrite10('ATE1'#13, 0);
    WaitTicks(25);
    if ImpoArea3Value<>0 then begin
      TermEngWriteWrite10(ImpoArea3, 0);
      WaitTicks(25);
    end;
    FlushInBuffer(longint(EngArea8));
  end;


  procedure TermScrWritePhone;
  var
    Value4: byte;
    Temp2: byte;
    Num2: word;
    Value14: byte;

  begin
    Value14 := ScrArea17;
    ScrArea17 := 1;
    if ScrArea19=0 then begin
      ScrArea19View := 'ATM0S0=0S7=1^M';
    end;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-30, 2, char(CentreCol+30), char(20), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Auto pickup phone ');
    WriteColourAt(0, 3, UserArea31, UserArea13+RepeatChar(ord(ProtArea), 59)+UserArea14);
    WindowsUpdateWindows44(19, 0, UserArea8+UserArea12+UserArea12+'¡');
    WriteColourAt(2, 1, UserArea32, 'Start');
    WriteAt(2, 2, 'Init string');
    WriteColourAt(21, 2, UserArea33, ScrArea19View);
    LastKey := 0;
    Temp2 := 1;
    repeat
      SetHelpTopic('TERMINAT.HLP', '^hPrivacy Insurance^n');
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      { Check the keyboard input. }
      LastKey := PickItem(1, 2, Temp2, ord(UserArea34), 1, 18, 0);
      if LastKey=13 then begin
        if Temp2=1 then begin
          randomize;
          Num2 := 0;
          OpenWindow(CentreCol-28, 6, char(CentreCol+28), char(19), UserArea31, UserArea32, 0, 0, HostArea11, '');
          repeat
            TermEngWriteWrite10(ScrArea19View, 0);
            Value4 := random(5)+1;
            {$I+}writeln(StdOutput, #13#10'Next call will be answered on ring '+LongStr(word(Value4))); {$I-}
            FidoArea9 := false;
            while not GetScreSave and not FidoArea9 do begin
              while TermEngGetTermEng9(HostArea7) do begin
                {$I+}write(StdOutput, HostArea7); {$I-}
              end;
              if UpperTermEng then begin
                dec(Value4);
                if Value4=0 then begin
                  DrawDialogsCall(PbFiArea2);
                  FidoArea9 := true;
                  ReportDialogsCarrier2(1);
                end;
                TermEngClearBuffer;
              end;
            end;
            if GetScreSave then begin
              LastKey := ScreSaveGetScreSave;                         { Check the keyboard input. }
            end;
          until LastKey=27;
          CloseWindow;
          ReportDialogsCarrier3(ModeArea40, ModeArea51, 1);
        end else begin
          LastKey := WinPickGetWinPick22(21, 2, UserArea33, char(SetuArea20), 20, ScrArea19View, SetuArea);
        end;
        LastKey := 0;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    CloseWindow;
    ScrArea17 := Value14;
  end;


  procedure TermScrReadSend;
  var
    Value4: byte;
    Temp2: TByteArray1;
    Num2: word;
    Num3: word;
    Num8: word;
    Temp29: TByteArray1;
    Temp10: TStr12;
    Temp14: TByteArray26;
    Temp30: TByteArray26;
    Temp31: TByteArray26;
    Temp32: TStr12 absolute Temp31;
    Temp33: TFields5 absolute Temp31;
    Temp34: TStr12 absolute Temp30;
    Temp35: TFields5 absolute Temp30;
    Temp36: TStr12 absolute Temp14;
    Temp37: TFields5 absolute Temp14;
    Temp38: TItems3 absolute Temp31;

  begin
    DaysToDate(UserArea58, Num8);
    Temp32 := ZeroPad(Num2, 2)+'-'+ZeroPad(Num3, 2)+'-'+ZeroPad(Num8, 2);
    Temp33.f := ZeroPad(Num8, 2)+'-'+ZeroPad(Num3, 2)+'-'+ZeroPad(Num2, 2);
    Temp34 := ZeroPad(Num3, 2)+'-'+ZeroPad(Num2, 2)+'-'+ZeroPad(Num8, 2);
    Temp35.f := ZeroPad(Num2, 2)+ZeroPad(Num3, 2)+ZeroPad(Num8, 2);
    Temp36 := ZeroPad(Num8, 2)+ZeroPad(Num3, 2)+ZeroPad(Num2, 2);
    Temp37.f := ZeroPad(Num3, 2)+ZeroPad(Num2, 2)+ZeroPad(Num8, 2);
    Temp10 := ZeroPad(Num2, 2)+'-'+MonthAbbrevView[Num3]+'-19'+ZeroPad(Num8, 2);
    SetHelpTopic('TERMINAT.HLP', '^hAlt-M^n');                        { Select help for this screen. }
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    Value4 := DialogsGetDialogs26('Send birthdate              ', 'DD-MM-YY      : '+Temp32, 'YY-MM-DD      : '+Temp33.f,
    'MM-DD-YY      : '+Temp34, 'DDMMYY        : '+Temp35.f, 'YYMMDD        : '+Temp36, 'MMDDYY        : '+
    Temp37.f, 'DD-Mon-YYYY   : '+Temp10, 0, ScrArea24);
    if Value4>0 then begin
      ScrArea24 := Value4;
      TermEngWriteWrite10(Temp38[Value4], 0);
    end;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(2, 1, char(30), char(25), UserArea31, UserArea32, 3, 0, HostArea11, ' Miscellaneous functions ');
  WriteColourAt(0, 16, UserArea31, UserArea13+RepeatChar(ord(ProtArea), 27)+UserArea14);
  UserArea95 := UserArea32;
  TermKeysUpdateTermKeys16(2, 1, 'M', 'Modem reset/Init device');
  TermKeysUpdateTermKeys16(2, 2, 'A', 'Answer call at once');
  TermKeysUpdateTermKeys16(2, 3, 'H', 'Hostmode (Alt-F8)');
  TermKeysUpdateTermKeys16(2, 4, 'F', 'Fax Manager (Alt-F12)');
  TermKeysUpdateTermKeys16(2, 5, 'R', 'Run Download Manager...');
  TermKeysUpdateTermKeys16(2, 6, 'K', 'Keyboard lock');
  TermKeysUpdateTermKeys16(2, 7, 'B', 'Blanker (screen)');
  TermKeysUpdateTermKeys16(2, 8, 'C', 'Choose char to send');
  TermKeysUpdateTermKeys16(2, 9, 'S', 'S-registers (read/write)');
  TermKeysUpdateTermKeys16(2, 10, 'T', 'Terminal mode simulation');
  TermKeysUpdateTermKeys16(2, 11, 'L', 'List of countries');
  TermKeysUpdateTermKeys16(2, 12, 'G', 'GMT & time zones');
  TermKeysUpdateTermKeys16(2, 13, 'P', 'Privacy Insurance');
  TermKeysUpdateTermKeys16(2, 14, 'D', 'Date of birth');
  TermKeysUpdateTermKeys16(2, 15, 'I', 'ISDN Fossil Menu');
  TermKeysUpdateTermKeys16(2, 17, '2', '25 lines');
  TermKeysUpdateTermKeys16(2, 18, '3', '30 lines');
  TermKeysUpdateTermKeys16(2, 19, '4', '43/50 lines');
  TermKeysUpdateTermKeys16(2, 20, 'V', 'V');
  TermKeysUpdateTermKeys16(2, 21, 'O', 'O');
  TermKeysUpdateTermKeys16(2, 22, 'E', 'E');
  TermKeysUpdateTermKeys16(2, 23, 'X', 'X');
  for CallArea4 := 1 to 4 do begin
    WriteAt(4, CallArea4+19, CnstArea37View[CallArea4]);
  end;
  SetuArea9 := 0;
  ModeArea21 := 0;
  PbFiArea2 := 'MAHFRKBCSTLGPDI'#0'234VOEX';
  move(UserArea16, UserArea18, ord(PbFiArea2Ch));                     { Copy the data to the destination. }
  SetHelpTopic('TERMINAT.HLP', '^hAlt-M^n');
  UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
  LastKey := PickItem(1, 23, ScrArea20, ord(UserArea34), 1, 0, 0);
  CloseWindow;
  if LastKey=13 then begin
    case ScrArea20 of
      1: begin
        RunTermEng7;
        ReportTermEngAddress(1);
        LastKey := ModemEdGetSend(ScrArea22, 1);                      { Check the keyboard input. }
        SessArea7 := 1;
        if LastKey=13 then begin
          TermEngWriteWrite10(StarArea42View[ScrArea22], 0);
        end else if LastKey=83 then begin
          ReportDialogsCarrier3(1, 1, 1);
        end;
        SessArea7 := 0;
      end;
      2: begin
        TermEngWriteWrite10(ModeArea47, 0);
      end;
      3: begin
        UpdateHostMail2;
      end;
      4: begin
        FaxRecvAllocBufferFile;
      end;
      5: begin
        SetHelpTopic('FILEPATH.HLP', 'Download manager^n');           { Select help for this screen. }
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        if ConfirmChoice('Powerful function! Read Online Help first! Continue ?', 0, 1) then begin
          XferWinSetDownload2(1);
        end;
      end;
      6: begin
        TermScrUpdateKeyboard;
      end;
      7: begin
        TermScrUpdateTermScr15(1, 1, 1);
      end;
      8: begin
        HostArea7 := chr(0);
        SetuArea12 := GetWindows2(40, 2, ord(UserArea34), UserArea31, UserArea33, ord(HostArea11), HostArea7, 0);
        if SetuArea12<>27 then begin
          FaxCArea35(EngArea8, ord(HostArea7));
        end;
      end;
      9: begin
        TermScrUpdateTermScr13;
      end;
      10: begin
        SetData;
      end;
      11: begin
        RunDialogs2;
      end;
      12: begin
        ShowZonesTime;
      end;
      13: begin
        TermScrWritePhone;
      end;
      14: begin
        TermScrReadSend;
      end;
      15: begin
        ProtoMsgOpenTime;
      end;
      17..23: begin
        if SessArea6 then begin
          CloseWindow;
        end;
        case ScrArea20 of
          17: begin
            WindowsUpdateWindows41;
          end;
          18: begin
            ProcessWindows4;
          end;
          19: begin
            WindowsUpdateWindows42;
          end;
          20..23: begin
            if ScrArea20=10 then begin
              DialogsUpdateSetup(1);
            end else begin
              SetuArea12 := (ScrArea20-20)*4;
              FidoArea9 := false;
              for CallArea4 := 1 to 4 do begin
                if CnstArea29View[CallArea4+SetuArea12]<>0 then begin
                  FidoArea9 := true;
                end;
              end;
              if FidoArea9 then begin
                DialArea78 := CnstArea29View[SetuArea12+1];
                DialArea79 := CnstArea29View[SetuArea12+1+1];
                DialArea80 := CnstArea29View[SetuArea12+3];
                DialArea81 := CnstArea29View[SetuArea12+4];
                Intr(16, DialArea78);                                 { Call the Video BIOS. }
              end;
              if HostArea24<>0 then begin
                WindowsCallDos6(1);
              end;
            end;
          end;
        end;
        CallArea4 := ord(ScreenCols);
        WindowsCallDos;
        if ord(ScreenCols)<>CallArea4 then begin                      { Allow for the width of the current screen. }
          EngArea45 := 0;
          for SetuArea12 := 0 to SetuArea22-1 do begin
            PCharArray2(ScrArea8)^[SetuArea12] := chr(32);
            PCharArray2(BaudRates)^[SetuArea12] := KeysArea11;
          end;
        end;
        DialogsUpdateDialogs17;
        EngArea34 := 0;
        DialogsUpdateDialogs18;
        ScrArea12 := (ord(ScreenRows)-1)*256+ord(ScreenCols)-1;       { Allow for the width of the current screen. }
        TermKeysUpdateTermKeys22;
        if SessArea6 then begin
          SessArea6 := false;
          TermScrUpdateAbort(0);
        end;
        if MousArea6<>0 then begin
          UpdateMouseDrv2;
          SetMouseDrv2;
          SetMouseDrv;
          SetMouseWindow(1, 1, ord(ScreenCols), ord(ScreenRows));
        end;
        RunWindows3;
        if KeysArea29 in [1..9, 12] then begin
          RunTermEmul11(0, 0);
        end;
      end;
    end;
  end;
  if LastKey<>65535 then begin                                        { Check the keyboard input. }
    LastKey := 0;
  end;
end;


procedure SetHistory;
var
  Value: byte;
  Temp39: TByteArray1;
  Temp40: TStr79;

begin
  { Save the screen for the dialogue. }
  OpenWindow(1, 1, ScreenCols, char(25), ProtArea11, ProtArea11, 0, 0, char(0), '');
  WriteColourAt(1, 22, ProtArea11, '⁄'+RepeatChar(ord(ProtArea), ord(ScreenCols)-1-1)+'ø');
  WriteAt(1, 23, UserArea12);
  WriteAt(ord(ScreenCols), 23, UserArea12);
  WriteAt(1, 24, UserArea12);
  WriteAt(ord(ScreenCols), 24, UserArea12);
  WriteColourAt(1, 25, ProtArea11, '¿'+RepeatChar(ord(ProtArea), ord(ScreenCols)-1-1)+'Ÿ');
  WriteColourAt(CentreCol-37, 23, ProtArea12,
  'Return edit  Space send  L Load  S Save  I Import desc.  C Clear    Esc Exit');
  WriteAt(CentreCol-37, 24, 'R Remove first word  Ins/Del  Alt-A SmartPad (Cursor-UP will recall strings)');
  ColourRect(CentreCol-37, 23, CentreCol-32, 23, ord(ScrArea13));
  ColourRect(CentreCol-24, 23, CentreCol-20, 23, ord(ScrArea13));
  PutCellAttr(CentreCol-12, 23, ScrArea13);
  PutCellAttr(CentreCol-4, 23, ScrArea13);
  PutCellAttr(CentreCol+4, 23, ScrArea13);
  PutCellAttr(CentreCol+20, 23, ScrArea13);
  ColourRect(CentreCol+31, 23, CentreCol+33, 23, ord(ScrArea13));
  PutCellAttr(CentreCol-37, 24, ScrArea13);
  ColourRect(CentreCol-16, 24, CentreCol-10, 24, ord(ScrArea13));
  ColourRect(CentreCol-7, 24, CentreCol-3, 24, ord(ScrArea13));
  UserArea95 := ProtArea12;
  for CallArea4 := 1 to 21 do begin
    WriteAt(1, ord(CallArea4Ch), CnstArea31View[CallArea4]);
  end;
  repeat
    ModeArea := 1;
    ModeArea36 := 4980768;
    SetuArea17 := 4784211;
    SetuArea18 := 5374019;
    ModeArea38 := 22217042;
    UserArea20 := 286;
    SetHelpTopic('TERMINAT.HLP', '^hAlt-F9^n');                       { Select help for this screen. }
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 21, ScrArea21, ord(UserArea34), 1, ord(ScreenCols), 0);
    if LastKey=286 then begin
      LastKey := 27;
      if SmarArea=0 then begin
        SessArea4 := 286;
      end;
    end else if LastKey=13 then begin
      UserArea7 := 0;
      { Allow for the width of the current screen. }
      LastKey := WinPickGetWinPick22(1, ScrArea21, ProtArea12, ScrArea13, ord(ScreenCols)-1, CnstArea31View[ScrArea21],
  SetuArea);
      UserArea7 := 1;
      LastKey := 0;
    end else if LastKey=338 then begin
      for CallArea4 := 21 downto ScrArea21 do begin
        CnstArea31View[CallArea4] := CnstArea31View[CallArea4-1];
      end;
      CnstArea31View3[ScrArea21].a := 0;
      for CallArea4 := 1 to 21 do begin
        WriteAt(1, ord(CallArea4Ch), PadRight(CnstArea31View[CallArea4], ord(ScreenCols)));
      end;
    end else if LastKey=339 then begin
      for CallArea4 := ScrArea21 to 20 do begin
        CnstArea31View[CallArea4] := CnstArea31View[CallArea4+1];
      end;
      ScrArea10 := 0;
      for CallArea4 := 1 to 21 do begin
        WriteAt(1, ord(CallArea4Ch), PadRight(CnstArea31View[CallArea4], ord(ScreenCols)));
      end;
    end else if GetWinPick10(LastKey)=76 then begin
      UserArea7 := 0;
      Temp40 := ScrArea18;
      ChangeFileMgr(2);
      if (PbFiArea2Ch<>#0) and ConfirmChoice('Load '+ApmiApmoGetApmiApmo6(PbFiArea2)+' into history', 0, 1) then begin
        ScrArea18 := PbFiArea2;
        if DialogsAssignFile2(1) then begin
          UserArea95 := ProtArea12;
          for CallArea4 := 1 to 21 do begin
            WriteAt(1, ord(CallArea4Ch), PadRight(CnstArea31View[CallArea4], ord(ScreenCols)));
          end;
          if (Temp40<>ScrArea18) and not ConfirmChoice('Use this as history file', 0, 0) then begin
            ScrArea18 := Temp40;
          end;
        end;
      end;
      UserArea7 := 1;
      LastKey := 0;                                                   { Check the keyboard input. }
    end else if GetWinPick10(LastKey)=83 then begin
      UserArea7 := 0;
      ImpoArea3 := ScrArea18;
      if TermKeysGetTermKeys31(ScrArea18, ' Save history in file ', 0) then begin
        DialogsSetClose5;
        if (ImpoArea3<>ScrArea18) and not ConfirmChoice('Use this as history file', 0, 0) then begin
          ScrArea18 := ImpoArea3;
        end;
      end;
      UserArea7 := 1;
      LastKey := 0;                                                   { Check the keyboard input. }
    end else if GetWinPick10(LastKey)=82 then begin
      CnstArea31View[ScrArea21] := TrimLeft(SkipWord(CnstArea31View[ScrArea21], 1));
      WriteAt(1, ScrArea21, PadRight(CnstArea31View[ScrArea21], ord(ScreenCols)));
    end else if GetWinPick10(LastKey)=67 then begin
      for CallArea4 := 1 to 21 do begin
        fillchar(WinPArea18, 3325, 0);
        WriteAt(1, ord(CallArea4Ch), PadRight(CnstArea31View[CallArea4], ord(ScreenCols)));
      end;
    end else if GetWinPick10(LastKey)=73 then begin
      ChangeFileMgr(2);
      if PbFiArea2Ch<>#0 then begin
        ImpoArea3 := PbFiArea2;
        Value := 0;
        { Associate the file with its DOS name. }
        assign(PbFiArea18, ApmiApmoGetApmiApmo9(ApmiApmoGetApmiApmo8(ImpoArea3))+'FILES.BBS');
        {$I+}settextbuf(PbFiArea18, PbFiArea19, 4096); {$I-}
        reset(PbFiArea18);
        NodeArea7 := ioresult;
        if NodeArea7<>0 then begin
          assign(PbFiArea18, ApmiApmoGetApmiApmo9(ApmiApmoGetApmiApmo8(ImpoArea3))+'DESCRIPT.ION');
          {$I+}settextbuf(PbFiArea18, PbFiArea19, 4096); {$I-}
          reset(PbFiArea18);
          NodeArea7 := ioresult;
          Value := 1;
        end;
        if NodeArea7=0 then begin
          ImpoArea3 := ApmiApmoGetApmiApmo6(ImpoArea3);
          FidoArea9 := false;
          PbFiArea2Ch := chr(0);
          {$I+}while not eof(PbFiArea18) and (pos(ImpoArea3, UpdateApmiApmo4(PbFiArea2))=0) do begin{$I-}
            {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
          end;
          { Locate the text in the string. }
          if pos(ImpoArea3, UpdateApmiApmo4(PbFiArea2))=1 then begin
            if Value=1 then begin
              WinPickCopyText(PbFiArea2);
            end else begin
              for CallArea4 := 1 to 25 do begin
                CnstArea31View3[CallArea4].a := 0;
              end;
              UserArea95 := UserArea33;
              CallArea4 := 0;
              {$I+}while not eof(PbFiArea18) and (CallArea4<25) do begin{$I-}
                if PbFiArea2Ch<>#0 then begin
                  inc(CallArea4);
                  { Allow for the width of the current screen. }
                  CnstArea31View[CallArea4] := copy(PbFiArea2, 1, ord(ScreenCols));
                end;
                {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
              end;
              for CallArea4 := 1 to 25 do begin
                WriteAt(1, ord(CallArea4Ch), PadRight(CnstArea31View[CallArea4], ord(ScreenCols)));
              end;
            end;
          end;
          close(PbFiArea18);
          NodeArea7 := ioresult;                                      { Check the file operation. }
        end;
      end;
      LastKey := 0;
    end;
  until (LastKey=27) or (LastKey=32);
  if LastKey=32 then begin
    PutString(EngArea8, CnstArea31View[ScrArea21]);
  end;
  CloseWindow;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


procedure TermScrUpdateAbort(Arg7: byte);

begin
  TermEngClearBuffer;
  SessArea6 := not SessArea6;
  if SessArea6 then begin
    UpdateDeviDial(1);
    if ExtPArea23<>0 then begin
      OpCrArea11 := 0;
      StarArea26 := 0;
    end;
    { Save the screen for the dialogue. }
    OpenWindow(1, 2, ScreenCols, char(ord(ScreenRows)-3), UserArea31, UserArea32, 0, 0, char(0), '');
    ColourRect(1, 2, ord(ScreenCols), (ord(ScreenRows)-4) shr 1, ord(ProtArea20));
    ColourRect(1, (ord(ScreenRows)-5) shr 1+1+1, ord(ScreenCols), ord(ScreenRows)-5, ord(ProtArea21));
    UserArea95 := ProtArea11;
    ProcessWindows3(1, 1, FrameBlanks, ord(ScreenCols));
    ProcessWindows3(1, (ord(ScreenRows)-5) shr 1+1, FrameBlanks, ord(ScreenCols));
    ProcessWindows3(1, ord(ScreenRows)-4, FrameBlanks, ord(ScreenCols));
    WriteColourAt(CentreCol-10, ord(ScreenRows)-4, ScrArea13, ' Alt-Y to abort chat ');
    UserArea95 := ProtArea11;
    WriteAt(CentreCol-27, (ord(ScreenRows)-5) shr 1+1, ScrArea5+' '#25' Local '#25' '+ScrArea4+RepeatChar(FrameBlanks, 5)+
  ScrArea5+
    ' Split screen chat '+ScrArea4+RepeatChar(FrameBlanks, 5)+ScrArea5+' '#24' Remote '#24' '+ScrArea4);
    ColourRect(CentreCol-26, (ord(ScreenRows)-5) shr 1+1, CentreCol-16, (ord(ScreenRows)-5) shr 1+1, ord(ProtArea12));
    ColourRect(CentreCol+18, (ord(ScreenRows)-5) shr 1+1, CentreCol+29, (ord(ScreenRows)-5) shr 1+1, ord(ProtArea12));
    ScrArea7 := EngArea31;
    EngArea31 := false;
    EngArea41 := chr(1);
    EngArea42 := 1;
    EngArea43 := chr(1);
    EngArea44 := 1;
    UpdateOpCrt5(1, 2);
    WinPArea14 := false;
    if (Arg7<>0) and (CnstArea38View[ord(IemsArea11)].a<>0) then begin
      TermEngWriteWrite10('**EMSI_CHTF5D4'#13, 0);
      StartClock(6);                                                  { Mark the start of the interval. }
      FidoArea9 := false;
      while (ElapsedSecs(6)<2) and not FidoArea9 do begin
        while TermEngGetTermEng9(HostArea7) and (ElapsedSecs(6)<3) do begin
          TaskEnvUpdateTaskEnv5;
        end;
        if pos('**EMSI_ACKA490'#13, UpdateApmiApmo4(HostLine))<>0 then begin
          FidoArea9 := true;
          TermKeysUpdateTermKeys19('IEMSI chatter started in other end', 0);
        end;
      end;
      if not FidoArea9 then begin
        PutString(EngArea8, 'Terminate full duplex chatter, please start your chatter'#13#10);
        TermKeysUpdateTermKeys19('No auto-chatter in other end', 0);
      end;
    end;
  end else begin
    UpdateDeviDial(0);
    StartupUpdateStartup7;
    CloseWindow;
    EngArea31 := ScrArea7;
  end;
  UpdateTermEng;
end;


procedure TermScrUpdateTermScr15(Arg6: byte; Arg8: byte; Arg7: byte);
var
  Addr: pointer;
  Value15: byte;
  Value3: byte;
  Value16: byte;
  Temp4: TByteArray1;
  Idx: integer;
  Num4: word;
  Temp41: TByteArray2;
  Value17: byte;

  procedure ClearTermScr;

  begin
    if ElapsedSecs(7)>5 then begin
      if GetTermEng then begin
        HostArea4 := 249;
      end;
      StartClock(7);                                                  { Mark the start of the interval. }
    end;
    if (Arg6<>0) and ((ScrArea14>0) and (ScrArea14<ElapsedSecs(6))) then begin
      HostArea4 := 250;
    end;
    if HostArea4<>0 then begin
      Value17 := 1;
    end;
    if GetScreSave or (GetMouseDrv or (GetWinPick4 or (WinPickGetWinPick19 or (GetWinPick2 or (CompArea4(
  EngArea8)<>0))))) then begin
      Value17 := 1;
    end;
  end;


begin
  ScrArea11 := longint(@UpdateWinPick);
  Value17 := 0;
  randomize;
  if ScrArea3<6 then begin
    Value16 := 5;
  end else if ScrArea3<7 then begin
    Value16 := RunStrUtil(3)+10;
  end else begin
    Value16 := ord(ScreenRows)-RunStrUtil(10);                        { Allow for the current screen height. }
  end;
  if Value16>50 then begin
    Value16 := 50;
  end;
  getmem(Addr, 9100);
  fillchar(PByte(Addr)^, 9000, 0);
  FidoArea9 := DialArea4;
  DialArea4 := true;
  Idx := RunStrUtil(4);
  case Idx of
    0: begin
      for Idx := 1 to 50 do begin
        PFields8(Addr)^.f[Idx] := char(RunStrUtil(15)+1);
      end;
    end;
    1: begin
      for Idx := 1 to 50 do begin
        PFields8(Addr)^.f[Idx] := chr(4);
      end;
      Value16 := 1;
    end;
    2: begin
      for Idx := 1 to 50 do begin
        PFields8(Addr)^.f[Idx] := chr(6);
      end;
    end;
    3: begin
      for Idx := 1 to 50 do begin
        PFields8(Addr)^.f[Idx] := chr(7);
      end;
    end;
  end;
  { Save the screen for the dialogue. }
  OpenWindow(1, 1, ScreenCols, ScreenRows, char(7), char(7), 0, 0, char(0), '');
  RunWindows4;
  Value3 := 100;
  for Idx := 1 to 50 do begin
    PFields9(Addr)^.f[Idx] := 6;
  end;
  if (HostArea19<>0) and (Arg8<>0) then begin
    RunExternalProgram('', HostArea19View, 0, 0, 1);
  end else if HostArea18<>0 then begin
    StartClock(7);
    repeat
      for Value15 := 1 to Value16 do begin
        for Idx := PFields9(Addr)^.f[Value15]+1 downto PFields9(Addr)^.f[Value15] do begin
          { Allow for the width of the current screen. }
          if (PFields11(Addr)^.f[Value15][Idx].a>0) and ((PFields12(Addr)^.f[Value15][Idx].a>0) and ((PFields11(
  Addr)^.f[Value15][Idx].a<ord(ScreenCols))
    and (PFields12(Addr)^.f[Value15][Idx].a<ord(ScreenRows)))) then begin
            WriteAt(PFields14(Addr)^.f[Value15][Idx].a, PFields15(Addr)^.f[Value15][Idx].a, '  ');
          end;
        end;
        if PItems7(Addr)^[Value15].a>=ord(ScreenCols)-4 then begin
          PFields18(Addr)^.f[Value15].a := 255;
        end;
        if PItems7(Addr)^[Value15].a<=4 then begin
          PFields18(Addr)^.f[Value15].a := 1;
        end;
        { Allow for the current screen height. }
        if PFields19(Addr)^.f[Value15].a>=ord(ScreenRows)-5 then begin
          PFields20(Addr)^.f[Value15].a := 255;
        end;
        if PFields19(Addr)^.f[Value15].a<=3 then begin
          PFields20(Addr)^.f[Value15].a := 1;
        end;
        for Idx := 30 downto 2 do begin
          PFields21(Addr)^.f[Value15][Idx] := PFields21(Addr)^.f[Value15][Idx-1];
        end;
        if random(10)=1 then begin
          PFields20(Addr)^.f[Value15].a := RunStrUtil(3)-1;
          PFields18(Addr)^.f[Value15].a := RunStrUtil(3)-1;
          Value3 := RunStrUtil(100)+50;
          Num4 := RunStrUtil(2);
          if PFields9(Addr)^.f[Value15]<=3 then begin
            inc(PFields9(Addr)^.f[Value15]);
          end else if PFields9(Addr)^.f[Value15]>=29 then begin
            dec(PFields9(Addr)^.f[Value15]);
          end else if Num4=0 then begin
            inc(PFields9(Addr)^.f[Value15]);
          end else begin
            dec(PFields9(Addr)^.f[Value15]);
          end;
        end;
        PItems7(Addr)^[Value15].a := PItems7(Addr)^[Value15].a+PFields23(Addr)^.f[Value15][Idx].a;
        PFields19(Addr)^.f[Value15].a := PFields19(Addr)^.f[Value15].a+PFields24(Addr)^.f[Value15][Idx].a;
        for Idx := PFields9(Addr)^.f[Value15] downto 1 do begin
          UserArea95 := PFields8(Addr)^.f[Value15];
          if Idx<5 then begin
            WriteAt(PFields14(Addr)^.f[Value15][Idx].a, PFields15(Addr)^.f[Value15][Idx].a, ScreenShadesView[Idx]);
          end else begin
            WriteAt(PFields14(Addr)^.f[Value15][Idx].a, PFields15(Addr)^.f[Value15][Idx].a, '∞∞');
          end;
        end;
      end;
      if TaskArea<=0 then begin
        UpdateOpCrt11(Value3);
      end else begin
        TaskEnvUpdateTaskEnv5;
      end;
      ClearTermScr;
    until Value17<>0;
  end else begin
    repeat
      for Idx := 1 to 50 do begin
        TaskEnvUpdateTaskEnv5;
      end;
      ClearTermScr;
    until Value17<>0;
  end;
  ProtoMsgUpdateProtoMsg25;
  CloseWindow;
  DialArea4 := FidoArea9;
  freemem(Addr, 9100);                                                { Return the work area to the heap. }
  if GetScreSave then begin
    LastKey := ScreSaveGetScreSave;
  end;
  if HostArea4<>0 then begin
    RunStartup3;
    halt(HostArea4);
  end else if Arg7<>0 then begin
    while not TermKeysGetTermKeys22(5) do begin
    end;
  end;
  StartClock(6);                                                      { Mark the start of the interval. }
  ScrArea11 := longint(@RunTermEng8);
end;


procedure TermScrUpdateTermScr16;

begin
  OpenWindow(1, 1, char(80), char(9), char(112), char(112), 3, 0, char(0), '');
  RunWindows4;
  WriteAt(2, 2, GetStrUtil13(']l"=◊@ˇ≠hùÔÙ:ëë'#21'CÑ‚’ÈQ˙ê'#27'òÆı÷·‘&¸', ptr(0, 2334)));
  WriteAt(2, 3, GetStrUtil13('á≈◊„ _‚Îx˘#Mj“U[◊WÄ÷Í)NHÛà'#18'ΩEùì—I™‚mﬁ'#2'é1à™ôôÏ˙…H'#11'amx7‹'#1'&KßŸaCÅò«'#25'∞',
    pointer(23453425)));
  WriteAt(2, 4, GetStrUtil13(
    '≈Á'#30'óZ⁄'#5'ÅqÁº'#18'Ωú#,∆'#21#3'O`5Ÿ'#0'´˛˙€◊'#5'Éâ∆ØÛ85*Íƒ'#13'ñwÒ%êöÃ'#18#16#28'?–¶’ì≠'#8'ê'#31, ptr(0, 999)));
  WriteAt(2, 6, GetStrUtil14('w€Òï*3hÚ™§úƒZ‰xï'#19'w7íˇ'#24'âSG`ìÆÎéÛ¡’="Ñ{p$ËÈ(í'#8#1'mˇtÙfQb'#7#21'õ°¶ŸÂrìﬂãdZx',
    23194, -1161895610));
  WriteAt(29, 8, GetStrUtil14('qm†^'#14'Üßd‰'#6'Bæõ'#27'ñ', 31665, -1161951896));
  StartClock(1);                                                      { Mark the start of the interval. }
  while not GetScreSave and (ElapsedSecs(1)<60) do begin
    TaskEnvUpdateTaskEnv5;
  end;
  WinPickUpdateWinPick20;
  CloseWindow;
end;


procedure TermScrUpdateTermScr9;

begin
  PbFiArea2Ch := chr(0);
  ModemEdUpdateModemEd21('Keyboards', PhonArea17, 'KBD', 0, PbFiArea2);
  if PbFiArea2Ch<>#0 then begin
    ClearLoad(PbFiArea2);
  end;
end;

end.
