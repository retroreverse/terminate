{ Terminal helpers, keyboard translation, status line. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit TermUI;
interface
uses TTypes;
procedure TermUIWriteLine(Arg: string; Arg2: byte);
procedure TermUIWriteBlock(var Arg);
procedure RunTermUI2;
procedure RunTermUI3(Arg: byte; Arg2: byte);
procedure RunTermUI4;
procedure RunTermUI6;
function TermUIFindFileDirectory(Arg: TStr128): byte;
function RunTermUI5(var Arg; Arg2: byte; Arg3: byte; Arg4: byte): byte;
procedure TermUIAssignFileSend2;
procedure ShowTermUIScreen(Arg: byte);
procedure RunTermUI7(Arg: byte);
procedure ShowTermUI;
procedure SetTermUI;
procedure ShowTermUIKeyboard2;
implementation
uses Dos, Overlay, TermCnst, TermVars, Config, TermHelp, Dialogs, Zones, EmsProbe, Startup, TermUtil, HostMode, AnsiAttr,
  TransEd, FaxRecv, TermEng, TermEmul, SoundQ, CpuProbe, ExtProto, FileTags, FileMgr, FileUtil, ApCom, WinPick, KeyInput,
  TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil, HexTools, StrCase, XmsDrv, OpCrt;
type
  TBlock0=array[1..2] of TStr128; PField=^TBlock0;
  TBlock02=array[1..2] of array[1..30] of record v: byte; f: array[1..5] of byte end; PField2=^TBlock02;
  TBlock03=array[1..2] of array[1..30] of record v: integer; f: array[1..4] of byte end;
  PField3=^TBlock03;
  TBlock04=array[1..2] of array[1..30] of TByteArray6; PField4=^TBlock04;
  TBlock05=array[1..2] of record v: integer; f: array[1..178] of byte end; PField5=^TBlock05;
  TBlock06=array[1..2] of record v: word; f: array[1..178] of byte end; PField6=^TBlock06;
  TBlock07=array[0..1] of TByteArray1; PField7=^TBlock07;
TBlock08=TStr128; PField8=^TBlock08;
  TBlock2327=record case byte of 0: (p: array[0..8998] of byte; v: array[0..1] of byte) end; PField9=^TBlock2327;
  TBlock23272=record case byte of 0: (p: array[0..8998] of byte; v: array[0..1] of shortint) end; PField10=^TBlock23272;
  TBlock2359=record case byte of 0: (p: array[0..9048] of byte; v: array[0..1] of byte) end; PField11=^TBlock2359;
  TBlock2=record case byte of 0: (p: array[0..1] of byte; v: array[1..2] of array[1..30] of record v: byte;
  f: array[1..5] of byte end) end; PField12=^TBlock2;
  TBlock22=record case byte of 0: (p: array[0..1] of byte; v: array[1..2] of array[1..30] of record v: integer;
  f: array[1..4] of byte end) end; PField13=^TBlock22;
  TBlock23=record case byte of 0: (p: array[0..1] of byte; v: array[1..2] of record v: integer; f: array[1..178] of byte
end) end; PField14=^TBlock23;
  TBlock24=record case byte of 0: (p: array[0..1] of byte; v: array[1..2] of record v: word; f: array[1..178] of byte end)
end; PField15=^TBlock24;
  TBlock4=record case byte of 0: (p: array[0..3] of byte; v: array[1..2] of array[1..30] of record v: shortint;
  f: array[1..5] of byte end) end; PField16=^TBlock4;
  TBlock42=record case byte of 0: (p: array[0..3] of byte; v: array[1..2] of record v: byte; f: array[1..179] of byte end)
end; PField17=^TBlock42;
  TBlock5=record case byte of 0: (p: array[0..4] of byte; v: array[1..2] of array[1..30] of record v: shortint;
  f: array[1..5] of byte end) end; PField18=^TBlock5;
  TBlock52=record case byte of 0: (p: array[0..4] of byte; v: array[1..2] of record v: byte; f: array[1..179] of byte end)
end; PField19=^TBlock52;
  TFields=record case byte of 0: (Val: byte); 99: (Buf194: array[1..1] of byte) end;
  TFields2=record case byte of 0: (Val2: byte); 99: (Buf195: array[1..1] of byte) end;
  TFields3=record case byte of 0: (Val3: byte); 99: (Buf196: array[1..1] of byte) end;
  TDataFields=record case byte of 0: (z: array[1..129] of byte); 1: (v: byte) end;
  TDataFields2=record case byte of 0: (z: array[1..129] of byte); 1: (p: array[1..1] of byte; v: byte) end;
  TDataFields3=record case byte of 0: (z: array[1..129] of byte); 1: (p: array[1..2] of byte; v: byte) end;
var
  UIFlagBuffer: array[0..1] of TStr2 absolute UIFlag;
  UIFlag5Word: word absolute UIFlag5;
  UIFlag7Word: word absolute UIFlag7;
  UIFlag10Word: word absolute UIFlag10;
  ConfBuf2View: ZSet absolute ConfBuf2;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  Slot28: byte absolute FileMode;
  UIFlag15Text: string absolute UIFlag15;
  UIFlag16Word: word absolute UIFlag16;
  HelpBufPtr: pointer absolute HelpBuf;
  Slot23: array[0..1] of record v: byte; f: array[1..132] of byte end absolute DialBuf;
  DialBufBuffer: array[0..1] of TStr132 absolute DialBuf;
  ConfNumCount: longint absolute ConfNum;
  PhonTotalWord: word absolute PhonTotal;
  TaskFlagView: shortint absolute TaskFlag;
  UIFlag27Word: word absolute UIFlag27;
  EngTotalPtr: pointer absolute EngTotal;
  DialAddrCount: longint absolute DialAddr;
  KeysFlag10Text: string absolute KeysFlag10;
  HostFlag23Buffer: array[0..1] of word absolute HostFlag23;
  UIFlag30Buffer: array[0..1] of TStr20 absolute UIFlag30;
  MainFlag6Word: word absolute MainFlag6;
  UIFlag31View: TStr1 absolute UIFlag31;
  DialFlag13Buffer: array[0..1] of TStr50 absolute DialFlag13;
  DialBuf2View: TStr20 absolute DialBuf2;
  Slot29: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag24;
  DialBuf3View: TStr60 absolute DialBuf3;
  UIFlag33View: TStr20 absolute UIFlag33;
  CallNumValue: byte absolute CallNum;
  SetuNum4Value: byte absolute SetuNum4;
  PhonNum3Value: byte absolute PhonNum3;
  FidoNum3Value: byte absolute FidoNum3;
  UIFlag38View: TStr8 absolute UIFlag38;
  UIFlag39Word: word absolute UIFlag39;
  UIFlag39View: TByteArray20 absolute UIFlag39;
  ImpoFlag8Buffer: array[0..1] of byte absolute ImpoFlag8;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag28Text: string absolute FidoFlag28;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Write a line of text. }
procedure TermUIWriteLine(Arg: string; Arg2: byte);
begin
  UserFlag50 := StarFlag14;
  PositionWindows2;
  if Arg2<>0 then begin
    UserFlag50 := 140;
    writeln(output, 'Fatal: '+Arg+#10#10);
  end else begin
    writeln(output, Arg+#10#10);
  end;
  RunWindows3;
  halt(255);
end;
{ Write the buffered data. }
procedure TermUIWriteBlock(var Arg);
begin
  RunConfig3('Translate', PhonArea2, 'XLT', 0, Arg);
  if ((FileExists(PhonArea2+string(Arg)+'.XLT'))=0) and (byte(Arg)<>0) then begin
    assign(ImpoArea5, ExpandEnv(PhonArea2+string(Arg))+'.XLT');
    rewrite(ImpoArea5, 1);
    if ioresult=0 then begin
      {$I+}blockwrite(ImpoArea5, TranArea, 55); {$I-}
      for CallNum := 1 to 2 do begin
        for SetuNum4 := 0 to 255 do begin
          {$I+}blockwrite(ImpoArea5, SetuNum4Value, 1, PhonNum3); {$I-}
        end;
      end;
      ImpoFlag8Text := PadRight('', 33);
      {$I+}blockwrite(ImpoArea5, ImpoFlag8Text, 33); {$I-}
      close(ImpoArea5);
      FidoNum3 := ioresult;
    end else begin
      ShowErrorMessage('Could not create default tables', 1);
    end;
  end;
end;
{ Call the screen settings. }
procedure RunTermUI2;
var
  Buf197: array[1..4] of byte;
  Total8: longint absolute Buf197;
  Num6: word absolute Buf197;
  Val4: array[1..2] of byte;
  Num7: word absolute Val4;
  { Allow for the width of the current screen. }
  procedure DrawTermUIText;
  begin
    UserFlag50 := TranFlag6;
    WriteAt(1, ScreenRows, PadRight(' K-Kill  I-Image  D-Buffer to disk  F-Find text  T-Tag files  G-Grab', ScreenCols -
11)+chr(DialFlag4)+'          ');
  end;
  { Alt-B settings and help. }
  procedure ShowTermUIFile;
  var
    Val5: array[1..2] of byte;
    Num8: word absolute Val5;
  begin
    UserFlag50 := TranFlag6;
    WriteAt(ScreenCols - 7, ScreenRows, NumberField(Total8 div ScreenCols, 3)+'/'+NumberField(Num7 div ScreenCols, 3));
    if (Num7 - (word(ScreenRows) * ScreenCols))>Total8 then begin
      PhonNum3 := Num6;
      for SetuNum4 := 1 to word(ScreenRows) - 1 do begin
        Num8 := word(ScreenCols shl 1) * (SetuNum4 - 1);
        for CallNum := 0 to word(ScreenCols) - 1 do begin
          with TFields(PField7(DialAddrCount)^[PhonNum3 + CallNum]) do begin
            memw[VideoSeg: (CallNum shl 1) + Num8] := (POctetAt02(UITotal)^[PhonNum3 + CallNum]) + swap(Val);
          end;
        end;
        inc(PhonNum3, ScreenCols);
      end;
    end else begin
      PhonNum3 := Num6;
      for SetuNum4 := 1 to word(((Num7 - Total8) div ScreenCols) - 1) do begin
        Num8 := word(ScreenCols shl 1) * (SetuNum4 - 1);
        for CallNum := 0 to word(ScreenCols) - 1 do begin
          with TFields2(PField7(DialAddrCount)^[PhonNum3 + CallNum]) do begin
            memw[VideoSeg: (CallNum shl 1) + Num8] := (POctetAt02(UITotal)^[PhonNum3 + CallNum]) + swap(Val2);
          end;
        end;
        inc(PhonNum3, ScreenCols);
      end;
      PhonNum3 := 0;
      for SetuNum4 := word((Num7 - Total8) div ScreenCols) to word(ScreenRows) - 1 do begin
        Num8 := word(ScreenCols shl 1) * (SetuNum4 - 1);
        for CallNum := 0 to word(ScreenCols) - 1 do begin
          with TFields3(PField7(DialAddrCount)^[PhonNum3 + CallNum]) do begin
            memw[VideoSeg: (CallNum shl 1) + Num8] := (POctetAt02(UITotal)^[PhonNum3 + CallNum]) + swap(Val3);
          end;
        end;
        inc(PhonNum3, ScreenCols);
      end;
    end;
  end;
begin
  OpenWindow(1, 1, ScreenCols, ScreenRows, ConfFlag30, UserFlag9, 0, 0, HostFlag27, '');
  RunWindows4;
  DrawTermUIText;
  if (MainFlag6Word mod ScreenCols)=0 then begin
    Num7 := MainFlag6Word;
  end else begin
    Num7 := (MainFlag6Word div ScreenCols) * ScreenCols;
  end;
  Total8 := EngNum4;
  dec(Total8, (ScreenRows - 1) * ScreenCols);
  if Total8<0 then begin
    Total8 := Num7 + Total8;
  end;
  ShowTermUIFile;
  LastKey := 0;
  repeat
    SetHelpTopic('TERMINAT.HLP', '^hAlt-B^n');                          { Select help for this screen. }
    LastKey := ReadKeyCode;
    StartClock(6);
    if LastKey<>27 then begin
      case LastKey of
        315: begin
          ShowContextHelp;
        end;
        328: begin
          dec(Total8, ScreenCols);
          if Total8<0 then begin
            Total8 := ((Num7 div ScreenCols) * ScreenCols) - ScreenCols;
          end;
          ShowTermUIFile;
        end;
        336: begin
          inc(Total8, ScreenCols);
          if (((Num7 div ScreenCols) * ScreenCols) - ScreenCols)<Total8 then begin
            Total8 := 0;
          end;
          ShowTermUIFile;
        end;
        329: begin
          dec(Total8, longint(ScreenCols) * (ScreenRows - 1));
          if Total8<0 then begin
            Total8 := Num7 + Total8;
          end;
          ShowTermUIFile;
        end;
        337: begin
          inc(Total8, longint(ScreenCols) * (ScreenRows - 1));
          if (Num7 - ScreenCols)<Total8 then begin
            Total8 := Total8 - Num7;
          end;
          ShowTermUIFile;
        end;
        327: begin
          Total8 := word(ScreenCols shl 1) + EngNum4;
          ShowTermUIFile;
        end;
        335: begin
          Total8 := EngNum4;
          dec(Total8, (ScreenRows - 2) * ScreenCols);
          if Total8<0 then begin
            Total8 := Num7 + Total8;
          end;
          ShowTermUIFile;
        end;
        75, 107: begin
          if ConfirmChoice('Delete buffer', 0, 1)<>0 then begin
            EngNum4 := 0;
            Total8 := 0;
            for SetuNum4 := 0 to Num7 - 1 do begin
              POctetAt02(UITotal)^[SetuNum4] := 32;
              POctetAt02(DialAddrCount)^[SetuNum4] := SetuFlag9;
            end;
            ShowTermUIFile;
          end;
        end;
        73, 105: begin
          RunTermUI3(ScreenRows - 1, ScreenCols);
        end;
        68, 100: begin
          ImpoFlag8Text := UtilArea12;
          if ShowTermUtil3(ImpoFlag8Text, 'Save buffer in which file ?', 0)<>0 then begin
            if TermUtilAssignFile2(ImpoFlag8Text, 1)<>0 then begin
              UserFlag50 := TranFlag6;
              {$I+}writeln(PhonStream, #13#10+RepeatChar(236, 79)); {$I-}
              {$I+}writeln(PhonStream, CentreText('Terminate scrollback buffer saved '+MenuFmtReadDate+' '+
  MenuFmtReadTime2, 40));
{$I-}
              {$I+}writeln(PhonStream, RepeatChar(236, 79)+#13#10); {$I-}
              SetuNum4 := 0;
              while SetuNum4<Num7 do begin
                if (SetuNum4 mod 800)=0 then begin
                  WriteAt(ScreenCols - 7, ScreenRows, NumberField(SetuNum4 div ScreenCols, 3));
                end;
                ImpoFlag8 := 0;
                for CallNum := 0 to word(ScreenCols) - 1 do begin
                  ImpoFlag8Text := ImpoFlag8Text+chr(POctetAt02(UITotal)^[CallNum + SetuNum4]);
                end;
                {$I+}writeln(PhonStream, TrimRight(ImpoFlag8Text)); {$I-}
                inc(SetuNum4, ScreenCols);
              end;
              close(PhonStream);
              FidoNum3 := ioresult;
              WriteAt(ScreenCols - 7, ScreenRows, NumberField(Total8 div 80, 3));
            end else begin
              ShowErrorMessage('Unable to write to file', 1);
            end;
          end;
        end;
        70, 102: begin
          if ShowTermUtil3(UIFlag15, 'Keyword', 1)<>0 then begin
            UserFlag50 := TranFlag6;
            SetuNum4 := 0;
            while (SetuNum4<Num7) and (LastKey<>27) do begin
              if ((SetuNum4 mod ScreenCols) * 10)=0 then begin
                WriteAt(ScreenCols - 7, ScreenRows, NumberField(SetuNum4 div ScreenCols, 3));
                if KeyReady<>0 then begin
                  LastKey := ReadKeyCode;
                end;
              end;
              ImpoFlag8 := ScreenCols;
              move(POctetAt02(UITotal)^[SetuNum4], mem[dseg: ofs(ImpoFlag9)], ScreenCols);
              ImpoFlag8Text := UpperText(ImpoFlag8Text);
              repeat
                PhonNum3 := pos(UIFlag15Text, ImpoFlag8Text);
                if PhonNum3<>0 then begin
                  for CallNum := 0 to word(UIFlag15) - 1 do begin
                    POctetAt02(DialAddrCount)^[((SetuNum4 + CallNum) + PhonNum3) - 1] := (POctetAt02(DialAddrCount)^[((
  SetuNum4 + CallNum) +
PhonNum3) - 1]) or 128;
                  end;
                  for CallNum := 1 to PhonNum3 do begin
                    ImpoFlag8Buffer[CallNum] := 255;
                  end;
                end;
              until PhonNum3=0;
              inc(SetuNum4, ScreenCols);
            end;
            ShowTermUIFile;
          end;
        end;
        84, 116, 364: begin
          ShowFileTagsScreen;
          ShowTermUIFile;
          DrawTermUIText;
        end;
        71, 103, 293: begin
          RunWinPick3;
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
  RunWindows3;
end;
{ Call the screen settings. }
procedure RunTermUI3(Arg: byte; Arg2: byte);
var
  Val6: byte;
  Val7: byte absolute Val6;
  { Alt-I settings and help. }
  procedure TermUIAssignFileCapture(Temp: byte; Val8: byte; Val9: byte; Val10: byte);
  var
    Val11: byte;
    Val12: byte absolute Val11;
    Val5: byte;
    Val13: byte absolute Val5;
    Val14: byte;
    Val15: byte absolute Val14;
    Buf198: byte;
    Val16: byte absolute Buf198;
    Buf199: array[1..2] of byte;
    Num9: word absolute Buf199;
  begin
    Num9 := 65535;
    for Val13 := Val8 to Val10 do begin
      for Val12 := Temp to Val9 do begin
        Val16 := ReadCellChar(Val12, Val13);
        Val15 := ReadCellAttr(Val12, Val13);
        if (Val12=ScreenCols) and (Val16=32) then begin
          write(UtilStream, RunAnsiAttr(Val15));
          FidoNum3 := ioresult;
        end else begin
          if Val15<>Num9 then begin
            write(UtilStream, RunAnsiAttr(Val15));
            FidoNum3 := ioresult;
          end;
          Num9 := Val15;
          write(UtilStream, chr(Val16));
          FidoNum3 := ioresult;
        end;
      end;
      writeln(UtilStream);
      FidoNum3 := ioresult;
    end;
  end;
begin
  SetHelpTopic('TERMINAT.HLP', '^hAlt-I^n');                            { Select help for this screen. }
  HelpBufPtr := @ShowContextHelp;
  Val7 := ShowDialogs2('Save picture to '+UtilArea12+'.CAP', 'Translate into ANSI', 'Save in ASCII', 'Skip', 0, UIFlag37);
  if Val7 in [0, 3] then begin
    exit;
  end else begin
    UIFlag37 := Val7;
  end;
  if UtilFlag24=0 then begin
    assign(UtilStream, ExpandEnv(SetuArea2+UtilArea12)+'.CAP');
    {$I+}settextbuf(UtilStream, UtilFlag23, 2048); {$I-}
    append(UtilStream);
    if ioresult<>0 then begin
      rewrite(UtilStream);
      if ioresult<>0 then begin
        ShowErrorMessage('Unable to open capture file', 1);
        exit;
      end;
    end;
  end;
  writeln(UtilStream, #13#10+RepeatChar(CallFlag3, 79));
  writeln(UtilStream, CentreText('Terminate image saved '+MenuFmtReadDate+' '+MenuFmtReadTime2, 40));
  writeln(UtilStream, RepeatChar(236, 79)+#13#10);
  FidoNum3 := ioresult;
  if UIFlag37=1 then begin
    TermUIAssignFileCapture(1, 1, Arg2, Arg);
  end else begin
    for SetuNum4 := 0 to word(Arg) - 1 do begin
      ImpoFlag8 := 0;
      for CallNum := 0 to word(Arg2) - 1 do begin
        ImpoFlag8Text := ImpoFlag8Text+chr(mem[VideoSeg: (160 * SetuNum4) + (CallNum shl 1)]);
      end;
      writeln(UtilStream, TrimRight(ImpoFlag8Text));
      FidoNum3 := ioresult;
    end;
  end;
  if UtilFlag24=0 then begin
    close(UtilStream);
    FidoNum3 := ioresult;
  end;
  ShowErrorMessage('Image saved', 1);
end;
{ Call the screen settings. }
procedure RunTermUI4;
var
  Buf197: array[1..4] of byte;
  Total8: longint absolute Buf197;
  Buf200: array[1..4] of byte;
  Val17: byte absolute Buf200;
  Total9: longint absolute Buf200;
  Buf201: array[1..4] of byte;
  Val18: byte absolute Buf201;
  Total10: longint absolute Buf201;
  Buf202: array[1..4] of byte;
  Val19: byte absolute Buf202;
  Total11: longint absolute Buf202;
  Buf203: array[1..4] of byte;
  Val20: byte absolute Buf203;
  Total12: longint absolute Buf203;
  Buf204: array[1..2] of byte;
  Val21: byte absolute Buf204;
  Num10: word absolute Buf204;
  Buf205: array[1..2] of byte;
  Val22: byte absolute Buf205;
  Num11: word absolute Buf205;
  { Write the text in the active window. }
  procedure TermUICallDos;
  var
    Buf206: array[1..250] of byte;
    Val23: byte;
    Val24: byte absolute Val23;
    Val25: byte;
    Val26: byte absolute Val25;
    Buf207: array[1..4] of byte;
    Val27: byte absolute Buf207;
    Temp2: TCharArray4 absolute Buf207;
  begin
    UIFlag39Word := 20224;
    UINum7 := sseg;
    UINum6 := ofs(Val27);
    intr(16, Registers(UIFlag39View));
    if (UIFlag39=79) and (UIFlag40=0) and (Temp2='VESA') then begin
      WriteAt(11, 9, LongStr(Val24)+'.'+LongStr(Val26));
      ColourRect(2, 9, 15, 9, TranFlag13);
    end;
  end;
  { Save the screen for the dialogue. }
  function ShowTermUI2: longint;
  var
    Buf208: array[1..16] of byte;
    Val28: byte absolute Buf208;
    Temp3: TStr15 absolute Buf208;
    Buf209: array[1..2] of byte;
    Val29: byte absolute Buf209;
    Val30: byte;
    Val31: byte absolute Val30;
    Buf210: array[1..5] of byte;
    Total13: longint absolute Buf210;
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, 7, 7, 0, 0, 0, '');
    RunWindows4;
    Total13 := 0;
    Val29 := 0;
    StartClock(6);
    repeat
      Temp3 := ' ±±±±±±±±≤≤€€€€';
      inc(Val29);
      for Val31 := 1 to 25 do begin
        if Val29<16 then begin
          WriteAt(1, Val31, copy(Temp3, 16 - Val29, 15));
          inc(Total13, 1);
        end else begin
          if Val29>81 then begin
            Temp3 := copy(Temp3, 1, 95 - Val29);
            if Val28=0 then begin
              Temp3 := ' ';
            end;
            WriteAt(Val29 - 15, Val31, Temp3);
            inc(Total13, Val28);
            if (Val31=25) and (Val29>=95) then begin
              Val29 := 1;
            end;
          end else begin
            WriteAt(Val29 - 15, Val31, Temp3);
            inc(Total13, 1);
          end;
        end;
      end;
    until ElapsedSecs(6)>4;
    CloseWindow;
    ShowTermUI2 := Total13 div 5;
  end;
  { Window for Sound test. }
  procedure ShowTermUISound;
  var
    Val5: array[1..2] of byte;
    Idx: integer absolute Val5;
  begin
    OpenWindow(CentreCol - 19, 3, CentreCol + 20, 10, TranFlag4, TranFlag4, 3, 1, TranFlag4, ' Sound test ');
    WriteAt(2, 2, 'Frequency');
    WriteAt(2, 4, 'Cursor up/down to change');
    WriteAt(2, 5, '440 = The concert pitch');
    Idx := 440;
    repeat
      WriteColourAt(14, 2, TranFlag5, NumberField(Idx, 5));
      RunSoundQ3(Idx);
      LastKey := ReadKeyCode;
      if LastKey=328 then begin
        inc(Idx);
      end else begin
        if LastKey=336 then begin
          dec(Idx);
        end;
      end;
      if Idx<0 then begin
        Idx := 6243;
      end else begin
        if Idx>6243 then begin
          Idx := 0;
        end;
      end;
    until LastKey=27;
    RunSoundQ6;
    CloseWindow;
  end;
begin
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, TranFlag13, TranFlag12, 3, 0, TranFlag12, ' System information ');
  RunWindows4;
  UserFlag50 := TranFlag13;
  WriteAt(48, 0, chr(UserFlag3));
  WriteAt(48, 24, chr(UserFlag4));
  ProcessWindows(48, 1, 48, 23, DialFlag4);
  WriteAt(36, 0, chr(UserFlag3));
  WriteAt(36, 24, chr(UserFlag4));
  ProcessWindows(36, 1, 36, 23, DialFlag4);
  WriteAt(21, 0, chr(UserFlag3));
  WriteAt(21, 24, chr(UserFlag4));
  ProcessWindows(21, 1, 21, 23, DialFlag4);
  WriteAt(1, 0, chr(HelpFlag3)+' TERMINATE '+chr(HelpFlag2));
  UserFlag50 := TranFlag12;
  ColourRect(2, 0, 12, 0, TranFlag12);
  WriteAt(2, 2, 'Video adapter');
  WriteAt(2, 4, 'Hercules (720x348)');
  WriteAt(2, 5, 'CGA      (640x200)');
  WriteAt(2, 6, 'EGA      (640x350)');
  WriteAt(2, 7, 'MCGA     (640x480)');
  WriteAt(2, 8, 'VGA      (640x480)');
  WriteAt(2, 9, 'VESA');
  ColourRect(1, WindFlag13 + 4, 20, WindFlag13 + 4, TranFlag13);
  TermUICallDos;
  WriteAt(23, 2, 'Multitasker');
  for CallNum := 1 to 7 do begin
    WriteAt(23, CallNum + 3, GetTaskEnv(CallNum));
  end;
  if TaskFlagView>0 then begin
    ColourRect(22, TaskFlagView + 3, 35, TaskFlagView + 3, TranFlag13);
  end;
  if (TaskFlag in [2..3, 5]) and (UIFlag27Word<>0) then begin
    WriteAt(32, TaskFlagView + 3, LongStr(UIFlag28)+UIFlag31View+ZeroPad(UIFlag27, 2));
    ColourRect(32, TaskFlagView + 3, 35, TaskFlagView + 3, TranFlag13);
  end;
  WriteAt(24, 20, 'Screen CPS');
  PutCellAttr(24, 20, TranFlag13);
  WriteAt(38, 2, 'Processor');
  for CallNum := 0 to 10 do begin
    WriteAt(38, CallNum + 4, GetCpuProbe(CallNumValue));
  end;
  if CpuPPosn<>(-1) then begin
    ColourRect(37, CpuPPosn + 4, 47, CpuPPosn + 4, TranFlag13);
  end;
  WriteAt(38, 15, 'Cache');
  PutCellAttr(38, 15, TranFlag13);
  WriteAt(50, 1, 'Terminate        '+UtilArea);
  WriteAt(50, 2, 'Online time');
  WriteAt(50, 3, 'Date');
  WriteAt(50, 4, 'Time');
  WriteAt(50, 5, 'Operating system');
  if (byte(dosversion)>=20) and (hi(dosversion)>=30) then begin
    WriteAt(67, 5, 'OS/2 '+LongStr(hi(dosversion) div 10)+UIFlag31View+ZeroPad(hi(dosversion) mod 10, 2));
  end else begin
    if byte(dosversion)>=20 then begin
      WriteAt(67, 5, 'OS/2 '+LongStr(lo(dosversion) div 10)+UIFlag31View+ZeroPad(word(hi(dosversion)), 2));
    end else begin
      WriteAt(67, 5, 'DOS  '+LongStr(word(lo(dosversion)))+UIFlag31View+ZeroPad(word(hi(dosversion)), 2));
    end;
  end;
  WriteAt(50, 6, 'FILES=           '+LongStr(RunCpuProbe4));
  WriteAt(50, 7, 'CPU speed ');
  if (CpuPPosn<>(-1)) and (CpuPPosn<>1) and (TaskFlag<>1) then begin
    RunCpuProbe7(Val21, Val22);
    WriteAt(67, 7, LongStr(Num10)+UIFlag31View+LongStr(Num11)+' MHz');
  end;
  WriteAt(50, 8, 'Speed index');
  WriteAt(50, 9, 'MSCDEX (CD-ROM)');
  if CdPlFlag2<>0 then begin
    if UIFlag10Word=0 then begin
      WriteAt(67, 9, '<2.00');
    end else begin
      WriteAt(67, 9, LongStr(UIFlag11)+UIFlag31View+ZeroPad(UIFlag10, 2));
    end;
  end else begin
    WriteAt(67, 9, 'No');
  end;
  WriteAt(50, 10, 'Mouse');
  if MousFlag4<>0 then begin
    WriteAt(67, 10, 'Installed');
  end else begin
    WriteAt(67, 10, 'None');
  end;
  WriteAt(50, 11, 'Biosdate         '+CpuPArea);
  WriteAt(50, 12, 'IBM PS/2         '+YesNo(StarFlag28));
  WriteAt(50, 13, 'SHARE.EXE        '+YesNo(UIFlag2));
  WriteAt(50, 14, 'SuperStor        '+YesNo(UIFlag3));
  WriteAt(50, 15, 'Stacker          No');
  if UIFlag16Word<>0 then begin
    WriteAt(67, 15, LongStr(UIFlag17)+UIFlag31View+ZeroPad(UIFlag16, 2));
  end;
  WriteAt(50, 16, 'DoubleSpace      '+YesNo(UIFlag4));
  WriteAt(50, 17, 'Co-processor     '+YesNo(CpuPFlag8));
  WriteAt(50, 18, 'Code page        '+LongStr(InfoNum3));
  WriteAt(50, 19, 'IPX              '+YesNo(UIFlag9));
  WriteAt(50, 20, 'Screen segment   $'+HexWord(VideoSeg));
  WriteAt(50, 21, '4DOS             No');
  if UIFlag7Word<>0 then begin
    WriteAt(67, 21, LongStr(UIFlag7)+UIFlag31View+ZeroPad(UIFlag8, 2));
  end;
  WriteAt(50, 22, 'XMS Free         0kb');
  WriteAt(50, 23, 'EMS Free         0kb');
  if (GetXmsDrv<>0) and (GetXmsDrv2(CallNumValue, SetuNum4Value)=0) then begin
    WriteAt(67, 22, LongStr(CallNum)+'kb');
  end;
  if DetectEms<>0 then begin
    WriteAt(67, 23, LongStr(FreeEmsPagesCount * 16)+'kb');
  end;
  ColourRect(67, 1, 78, 23, TranFlag13);
  WriteAt(2, 11, 'Sound (Test)');
  PutCellAttr(9, 11, TranFlag13);
  WriteAt(2, 13, 'Adlib');
  WriteAt(2, 14, 'Soundblaster');
  if (SounFlag5<>0) and (UINum=0) then begin
    ColourRect(2, 13, 6, 13, TranFlag13);
  end;
  if UINum<>0 then begin
    WriteAt(15, 14, '$'+copy(HexWord(UINum), 2, 3));
    ColourRect(2, 14, 18, 14, TranFlag13);
  end;
  if CpuPFlag<>0 then begin
    WriteAt(2, 17, 'HyperDisk');
    ColourRect(2, 17, 10, 17, TranFlag13);
  end else begin
    WriteAt(2, 17, 'DiskCache');
    if UIFlag5Word<>0 then begin
      ColourRect(2, 17, 10, 17, TranFlag13);
      WriteAt(16, 17, LongStr(UIFlag6)+UIFlag31View+ZeroPad(UIFlag5, 2));
      CpuProbeCallDos(Val17, Val18, Val19, Val20);
      UserFlag50 := TranFlag12;
      if (Total9<>1) or (Total10<>1) then begin
        WriteAt(2, 18, 'Hits   '+NumberField(Total9, 11));
        WriteAt(2, 19, 'Misses '+NumberField(Total10, 11));
        if (Total9 + Total10)<>0 then begin
          WriteAt(2, 20, '% Hits '+NumberField((Total9 * 100) div (Total9 + Total10), 11));
        end;
      end;
      WriteAt(2, 21, 'Size   '+NumberField(Total11, 11));
      WriteAt(2, 22, 'Windows'+NumberField(Total12, 11));
    end;
  end;
  UserFlag50 := TranFlag13;
  UIFlag38 := 0;
  if KeysFlag18=0 then begin
    WriteAt(67, 2, 'Offline');
  end;
  StartClock(8);                                                        { Mark the start of the interval. }
  LastKey := 0;
  repeat
    if KeyReady<>0 then begin
      LastKey := ReadKeyCode;
      if GetWinPick10(LastKey)=83 then begin
        WriteAt(22, 21, StrUtilCopyText3(ShowTermUI2, 12));
        LastKey := 0;
      end else begin
        if GetWinPick10(LastKey)=84 then begin
          ShowTermUISound;
          LastKey := 0;
        end else begin
          if GetWinPick10(LastKey)=67 then begin
            if CpuPPosn>=8 then begin
              if TaskFlag<>0 then begin
                ShowErrorMessage('Does not work under a multitasker', 1);
              end else begin
                CallNum := ShowDialogs2('Change internal 486 8kb cache', 'On', 'Off', 'Exit', 3, 3);
                if CallNum=1 then begin
                  RunCpuProbe;
                end else begin
                  if CallNum=2 then begin
                    RunCpuProbe2;
                  end;
                end;
              end;
            end else begin
              ShowErrorMessage('There is no internal cache on this CPU', 1);
            end;
            LastKey := 0;
          end;
        end;
      end;
    end;
    if UIFlag38View<>MenuFmtReadTime3 then begin
      if KeysFlag18<>0 then begin
        WriteAt(67, 2, GetMenuFmt(1));
      end;
      WriteAt(67, 3, TrimChars(MenuFmtReadDate, [32])+' ');
      WriteAt(67, 4, MenuFmtReadTime3);
      UIFlag38View := MenuFmtReadTime3;
    end;
    if KeyReady=0 then begin
      Total8 := TimeTermUtil2;
      if KeyReady=0 then begin
        WriteAt(67, 8, LongStr(Total8 div 10)+UIFlag31View+LongStr(Total8 mod 10)+'  ');
      end;
    end;
    RunTaskEnv2;
  until LastKey=27;
  ScanWinPick2;
  CloseWindow;
end;
{ Start the directory search. }
function TermUIFindFileDirectory(Arg: TStr128): byte;
begin
  TermUIFindFileDirectory := 0;
  if (TDataFields(Arg).v)<>0 then begin
    if ((TDataFields(Arg).v)>1) and ((TDataFields3(Arg).v)=58) and ((TDataFields2(Arg).v) in [65..90]) and ((disksize((
  TDataFields2(
Arg).v) - 64))=(-1)) then begin
      ShowErrorMessage('Drive not found', 1);
    end else begin
      findfirst(ExpandEnv(Arg)+'*.*', 63, SearchRec(ConfBuf9View));
      if (DosStatus=0) or (DosStatus=18) then begin
        TermUIFindFileDirectory := 1;
      end else begin
        if ConfirmChoice('Directory not found, try to create ?', 0, 1)<>0 then begin
          if MakeDirectories(Arg)<>0 then begin
            TermUIFindFileDirectory := 1;
          end else begin
            ShowErrorMessage('Could not create directory', 1);
          end;
        end;
      end;
    end;
  end else begin
    TermUIFindFileDirectory := 1;
  end;
end;
{ Call the screen settings. }
function RunTermUI5(var Arg; Arg2: byte; Arg3: byte; Arg4: byte): byte;
var
  Buf211: array[1..127] of byte;
  Val32: byte absolute Buf211;
  Val33: byte;
  Val34: byte absolute Val33;
  Val35: byte;
  Buf212: array[0..1] of byte absolute Val35;
  Val36: byte absolute Val35;
  Temp4: TStr128 absolute Val35;
  Buf213: array[1..4] of byte;
  Total14: longint absolute Buf213;
  Addr: pointer absolute Buf213;
  Buf214: array[1..14] of byte;
  Temp5: TStr12 absolute Buf214;
  Val37: byte;
  Val38: byte absolute Val37;
  { Start the directory search. }
  procedure TermUIAllocBufferFile(Temp: TStr128);
  var
    Buf215: array[1..14] of byte;
    Temp6: string absolute Buf215;
    Buf206: array[1..8] of byte;
    Val39: byte;
    Val40: byte absolute Val39;
    Buf216: array[1..21] of byte;
    Temp7: TByteArray43 absolute Buf216;
  begin
    WriteColourAt(2, 2, FileFlag14, PadRight(copy(Temp, 1, 70), 70));
    findfirst(Temp+'\'+Temp5, 39, SearchRec(ConfBuf9View));
    while DosStatus=0 do begin
      if Val38<20 then begin
        inc(Val38);
        PField(Total14)^[Val38] := Temp+'\'+FidoFlag28Text;
        WriteColourAt(2, Val38 + 3, SetuFlag10, PField(Total14)^[Val38]);
      end else begin
        for CallNum := 1 to 19 do begin
          PField(Total14)^[CallNum] := PField(Total14)^[CallNum + 1];
        end;
        PField(Total14)^[Val38] := Temp+'\'+FidoFlag28Text;
        DispatchWindows(1, 2, 4, 70, 23, 1, UserFlag9);
        WriteColourAt(2, Val38 + 3, SetuFlag10, PField(Total14)^[Val38]);
      end;
      findnext(SearchRec(ConfBuf9View));
    end;
    findfirst(Temp+'\*.*', 63, SearchRec(Temp7));                       { Start the directory search. }
    while (DosStatus=0) and (KeyReady=0) do begin
      if length(Temp+'\'+Temp6)>129 then begin
        exit;
      end;
      if (Temp6<>'.') and (Temp6<>'..') and ((Val40 and 16)=16) then begin
        TermUIAllocBufferFile(Temp+'\'+Temp6);
      end;
      findnext(SearchRec(Temp7));
    end;
  end;
begin
  Temp4 := string(Arg);
  getmem(Addr, 2580);
  RunTermUI5 := 1;
  if Val36<>0 then begin
    if (Val36>1) and (Val32=58) and (Val34 in [65..90]) and (disksize(Val34 - 64)=(-1)) then begin
      ShowErrorMessage('Drive not found', 1);
      RunTermUI5 := 0;
    end else begin
      assign(ImpoArea5, Temp4);
      FileFlag32 := Slot28;
      Slot28 := 192;
      reset(ImpoArea5, 128);
      Slot28 := FileFlag32;
      FidoNum3 := ioresult;
      if FidoNum3=0 then begin
        close(ImpoArea5);
        FidoNum3 := ioresult;
      end;
      if (FidoNum3Value in [2..3]) and (Arg4=0) then begin
        ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
      end else begin
        if (FidoNum3Value in [2..3, 18]) and (Arg4<>0) then begin
          CallNum := Val36;
          while (CallNum>1) and (not ((Buf212[CallNum - 1]) in [58, 92])) do begin
            dec(CallNum);
          end;
          Temp5 := copy(Temp4, CallNum, 255);
          ImpoFlag8Text := copy(Temp4, 1, CallNum - 1);
          Val38 := 0;
          findfirst(Temp4, 32, SearchRec(ConfBuf9View));                { Start the directory search. }
          while (DosStatus=0) and (Val38<20) do begin
            inc(Val38);
            PField(Total14)^[Val38] := ImpoFlag8Text+FidoFlag28Text;
            findnext(SearchRec(ConfBuf9View));
          end;
          FidoFlag25 := 1;
          if (Arg3<>0) and (Val38=0) then begin
            FidoFlag25 := ConfirmChoice('File not found. Scan drives for matches', 0, 1);
          end;
          if FidoFlag25<>0 then begin
            if Val38=1 then begin
              Temp4 := PText255At0(Total14)^;
              ScanWinPick2;
            end else begin
              OpenWindow(1, 1, ScreenCols, 25, ConfFlag30, UserFlag9, 3, 0, HostFlag27,
' File finder: Space=Next drive, Return=Select, ESC=Abort ');
              RunWindows4;
              WriteAt(2, 1, 'Searching for: ');
              WriteColourAt(17, 1, SetuFlag10, Temp5);
              if Val38=0 then begin
                if (ImpoFlag8=0) or (ImpoFlag10<>58) then begin
                  ImpoFlag8Text := UtilArea11;
                end;
                HostFlag39 := ImpoFlag9;
                TermUIAllocBufferFile(copy(ImpoFlag8Text, 1, 2));
                if KeyReady<>0 then begin
                  LastKey := ReadKeyCode;
                end;
                ImpoFlag6 := 66;
                while (ImpoFlag6<90) and (LastKey<>13) and (LastKey<>27) do begin
                  if KeyReady<>0 then begin
                    LastKey := ReadKeyCode;
                  end;
                  ImpoFlag6 := ImpoFlag6 + 1;
                  CallTotal3 := ImpoFlag6 - 64;
                  CallTotal4 := longint(1) shl CallTotal3;
                  if (HostFlag39<>ImpoFlag6) and ((UITotal2 and CallTotal4)<>0) and (disksize(ImpoFlag6 - 64)<>(-1)) then
  begin
                    TermUIAllocBufferFile(chr(ImpoFlag6)+':');
                  end;
                end;
              end else begin
                if Val38>1 then begin
                  for CallNum := 1 to Val38 do begin
                    WriteAt(2, CallNum + 3, PField(Total14)^[CallNum]);
                  end;
                end;
              end;
              if Val38=0 then begin
                if LastKey<>27 then begin
                  ShowErrorMessage('Could not find file', 1);
                end;
                RunTermUI5 := 0;
              end else begin
                if Val38=1 then begin
                  Temp4 := PText255At0(Total14)^;
                  ScanWinPick2;
                end else begin
                  ScanWinPick2;
                  FileFlag32 := 1;
                  LastKey := PickItem(4, Val38, FileFlag32, ConfFlag31, 2, ScreenCols - 3, 0);
                  if LastKey<>27 then begin
                    Temp4 := PField(Total14)^[FileFlag32];
                  end else begin
                    RunTermUI5 := 0;
                  end;
                end;
              end;
              CloseWindow;
            end;
          end else begin
            RunTermUI5 := 0;
          end;
        end else begin
          if FidoNum3<>0 then begin
            ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
            RunTermUI5 := 0;
          end;
        end;
      end;
    end;
  end;
  TStr128(Arg) := copy(Temp4, 1, Arg2);
  freemem(Addr, 2580);                                                  { Return the work area to the heap. }
end;
{ Save the screen for the dialogue. }
procedure ShowTermUIKeyboard2;
begin
  ImpoFlag8Text := ShowDialogsPassword('Lock keyboard');
  if (LastKey=13) and (ImpoFlag8<>0) then begin
    OpenWindow(CentreCol - 9, 7, CentreCol + 9, 11, 112, 112, 3, 2, 112, '');
    RunWindows4;
    WriteAt(2, 2, 'Keyboard locked');
    StartClock(6);
    repeat
      ReadKeyCode;
      UIFlag41Text := ShowDialogsPassword('Unlock keyboard');
      if (LastKey=13) and (UIFlag41<>0) and (ImpoFlag8Text<>UIFlag41Text) then begin
        for SetuNum4 := 1 to 3 do begin
          for CallNum := 1200 downto 800 do begin
            RunSoundQ3(CallNum);
            WaitMillis(2);
            RunSoundQ3(1300 - CallNum);
            WaitMillis(2);
          end;
        end;
        RunSoundQ6;
      end;
      ScanWinPick2;
    until ImpoFlag8Text=UIFlag41Text;
    CloseWindow;
  end;
end;
{ Call the screen settings. }
procedure RunTermUI6;
  { Read the next block. }
  procedure TermUIReadBlock;
  var
    Val5: array[1..2] of byte;
    Num8: word absolute Val5;
    Buf198: array[1..2] of byte;
    Num12: word absolute Buf198;
    Buf217: array[1..130] of byte;
    Temp8: file absolute Buf217;
    Buf218: array[1..256] of byte;
    Buf219: array[1..2] of byte absolute Buf218;
    Val41: byte absolute Buf218;
  begin
    FileMgrClearBuffer(2);
    if ImpoFlag8<>0 then begin
      assign(Temp8, ImpoFlag8Text);
      reset(Temp8, 1);
      if ioresult=0 then begin
        LastKey := 0;
        repeat
          blockread(Temp8, Val41, 256, Num8);
          for Num12 := 1 to Num8 do begin
            PositionTermEng4(Buf219[Num12]);
          end;
        until (LastKey<>0) or (Num8=0) or (Num8<>256);
        close(Temp8);
        FidoNum3 := ioresult;
      end;
    end;
  end;
  { Call the screen settings. }
  procedure RunTermUI8;
  var
    Val5: array[1..2] of byte;
    Val13: byte absolute Val5;
    Num8: word absolute Val5;
    Buf220: array[1..14] of byte;
    Buf221: array[0..1] of byte absolute Buf220;
    { Alt-M settings and help. }
    function TermUIGet(TCharArray1: byte; var Temp9): byte;
    begin
      TermUIGet := 0;
      UpperTermEngDial('ATS'+LongStr(TCharArray1)+'?'+#13, 0);
      WaitTicks(10);
      StartClock(6);
      ImpoFlag8 := 0;
      UIFlag41 := 0;
      FidoFlag25 := 0;
      ImpoFlag7 := 0;
      repeat
        if TermEngCopyData(ImpoFlag6)<>0 then begin
          if ImpoFlag6 in [48..57] then begin
            ImpoFlag8Text := ImpoFlag8Text+chr(ImpoFlag6);
            FidoFlag25 := 1;
          end else begin
            if (FidoFlag25<>0) and (not (ImpoFlag6 in [48..57])) then begin
              ImpoFlag7 := 1;
            end;
          end;
        end;
      until (ImpoFlag7<>0) or (ElapsedSecs(6)>3) or (KeyReady<>0);
      if KeyReady<>0 then begin
        SetuNum4 := ReadKeyCode;
      end;
      if ImpoFlag7<>0 then begin
        TermUIGet := 1;
        word(Temp9) := LeadingNumber(ImpoFlag8Text);
      end;
    end;
  begin
    ShowTermUtil4;
    OpenWindow(CentreCol - 27, 1, CentreCol + 27, 21, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' S-registers ');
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
    UserFlag50 := SetuFlag10;
    UpperTermEngDial('ATE0'#13, 0);
    WaitTicks(50);
    FlushInBuffer(EngTotal);
    for Num8 := 0 to 12 do begin
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end;
      if LastKey=27 then begin
        Num8 := 12;
      end else begin
        if TermUIGet(Val13, PhonNum3Value)<>0 then begin
          Buf221[Num8] := PhonNum3Value;
          WriteAt(18, Num8 + 3, NumberField(Buf221[Num8], 3));
        end;
        FlushInBuffer(EngTotal);
        WaitTicks(20);
        while TermEngCopyData(HostFlag39)<>0 do begin
        end;
      end;
    end;
    FlushInBuffer(EngTotal);
    UIFlag41 := 0;
    FileFlag32 := 1;
    repeat
      UIFlag18 := 0;
      UIFlag19 := 0;
      SetHelpTopic('TERMINAT.HLP', '^hAlt-M^n');                        { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(3, 17, FileFlag32, ConfFlag31, 2, 5, 0);
      if LastKey=13 then begin
        if FileFlag32=15 then begin
          PhonNum3 := 0;
          if DrawWinPick4(18, 17, SetuFlag10, SetuFlag11, 3, 999, PhonNum3Value)=13 then begin
            if TermUIGet(PhonNum3Value, PhonNum3Value)<>0 then begin
              WriteAt(22, 17, '= '+NumberField(PhonNum3, 3));
            end else begin
              WriteAt(18, 17, '            ');
            end;
          end;
        end else begin
          if FileFlag32=17 then begin
            UIFlag41Text := 'AT&W'#13;
            SetuNum4 := GetTermEng3(18, 19, 30, UIFlag41Text);
          end else begin
            PhonNum3 := Buf221[FileFlag32 - 1];
            SetuNum4 := DrawWinPick4(18, FileFlag32 + 2, SetuFlag10, SetuFlag11, 3, 999, PhonNum3Value);
            UpperTermEngDial('ATS'+LongStr(FileFlag32 - 1)+'='+LongStr(PhonNum3)+#13, 0);
            WaitTicks(50);
            FlushInBuffer(EngTotal);
            if TermUIGet(FileFlag32 - 1, PhonNum3Value)<>0 then begin
              Buf221[FileFlag32 - 1] := PhonNum3Value;
            end;
            WriteAt(18, FileFlag32 + 2, NumberField(Buf221[FileFlag32 - 1], 3));
          end;
        end;
      end;
    until LastKey=27;
    CloseWindow;
    CloseTermUtil;
    UpperTermEngDial('ATE1'#13, 0);
    WaitTicks(25);
    if UIFlag41<>0 then begin
      UpperTermEngDial(UIFlag41Text, 0);
      WaitTicks(25);
    end;
    FlushInBuffer(EngTotal);
  end;
  { Privacy Insurance settings and help. }
  procedure TermUICallDosCarrier;
  var
    Val11: byte;
    Val12: byte absolute Val11;
    Val5: byte;
    Val13: byte absolute Val5;
    Buf198: array[1..2] of byte;
    Num12: word absolute Buf198;
    Val42: byte;
    Val43: byte absolute Val42;
  begin
    Val43 := UIFlag32;
    UIFlag32 := 1;
    if UIFlag33=0 then begin
      UIFlag33View := 'ATM0S0=0S7=1^M';
    end;
    OpenWindow(CentreCol - 30, 2, CentreCol + 30, 20, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Auto pickup phone ');
    WriteColourAt(0, 3, ConfFlag30, chr(SmarFlag3)+RepeatChar(TranFlag, 59)+chr(SmarFlag4));
    WindowsUpdate(19, 0, chr(UserFlag3)+chr(DialFlag4)+chr(DialFlag4)+'¡');
    WriteColourAt(2, 1, UserFlag9, 'Start');
    WriteAt(2, 2, 'Init string');
    WriteColourAt(21, 2, SetuFlag10, UIFlag33View);
    LastKey := 0;
    Val13 := 1;
    repeat
      SetHelpTopic('TERMINAT.HLP', '^hPrivacy Insurance^n');            { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 2, Val13, ConfFlag31, 1, 18, 0);
      if LastKey=13 then begin
        if Val13=1 then begin
          randomize;
          Num12 := 0;
          OpenWindow(CentreCol - 28, 6, CentreCol + 28, 19, ConfFlag30, UserFlag9, 0, 0, HostFlag27, '');
          repeat
            UpperTermEngDial(UIFlag33View, 0);
            Val12 := random(5) + 1;
            {$I+}writeln(output, #13#10'Next call will be answered on ring '+LongStr(Val12)); {$I-}
            FidoFlag25 := 0;
            while (KeyReady=0) and (FidoFlag25=0) do begin
              while TermEngCopyData(HostFlag39)<>0 do begin
                {$I+}write(output, chr(HostFlag39)); {$I-}
              end;
              if UpperTermEng<>0 then begin
                dec(Val12);
                if Val12=0 then begin
                  DrawDialogsCall(ImpoFlag8Text);
                  FidoFlag25 := 1;
                  ReportDialogsCarrier2(1);
                end;
                TermEngClearBuffer;
              end;
            end;
            if KeyReady<>0 then begin
              LastKey := ReadKeyCode;
            end;
          until LastKey=27;
          CloseWindow;
          ReportDialogsCarrier3(ModeFlag4, ModeFlag8);
        end else begin
          LastKey := RunWinPick4(21, 2, SetuFlag10, SetuFlag11, 20, UIFlag33View, ConfBuf2View);
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    CloseWindow;
    UIFlag32 := Val43;
  end;
begin
  ImpoFlag8Text := ' Miscellaneous functions ';
  if ScreenCols=80 then begin
    OpenWindow(26, 1, 54, 23, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ImpoFlag8Text);
  end else begin
    OpenWindow(2, 1, 30, 23, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ImpoFlag8Text);
  end;
  WriteColourAt(0, 3, ConfFlag30, chr(SmarFlag3)+RepeatChar(TranFlag, 27)+chr(SmarFlag4));
  WriteColourAt(0, 10, ConfFlag30, chr(SmarFlag3)+RepeatChar(TranFlag, 27)+chr(SmarFlag4));
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'Modem reset/Init device');
  WriteAt(2, 2, 'Answer call at once');
  WriteAt(2, 4, '25 lines');
  WriteAt(2, 5, '30 lines');
  WriteAt(2, 6, '43/50 lines');
  for CallNum := 1 to 3 do begin
    WriteAt(4, CallNum + 6, UIFlag30Buffer[CallNum]);
  end;
  WriteAt(2, 11, 'Hostmode');
  WriteAt(2, 12, 'Fax Manager (Alt-F12)');
  WriteAt(2, 13, 'Run Download Manager...');
  WriteAt(2, 14, 'Keyboard lock');
  WriteAt(2, 15, 'Blanker (screen)');
  WriteAt(2, 16, 'Choose char to send');
  WriteAt(2, 17, 'S-registers (read/write)');
  WriteAt(2, 18, 'Terminal mode simulation');
  WriteAt(2, 19, 'List of countries');
  WriteAt(2, 20, 'GMT & time zones');
  WriteAt(2, 21, 'Privacy Insurance');
  PutCellAttr(2, 1, FileFlag14);
  PutCellAttr(2, 2, FileFlag14);
  ColourRect(2, 4, 2, 6, FileFlag14);
  UserFlag50 := FileFlag14;
  WriteAt(2, 7, 'V');
  WriteAt(2, 8, 'O');
  WriteAt(2, 9, 'E');
  ColourRect(2, 11, 2, 21, FileFlag14);
  ConfFlag2 := 0;
  ConfFlag8 := 0;
  ConfFlag11 := 0;
  ConfFlag16 := 77;
  ConfFlag17 := 65;
  ConfFlag19 := 50;
  ConfFlag20 := 51;
  ConfFlag21 := 52;
  ConfFlag22 := 86;
  UIFlag20 := 79;
  ConfFlag23 := 69;
  UIFlag21 := 72;
  UIFlag22 := 70;
  ConfFlag24 := 82;
  ConfFlag25 := 75;
  ConfFlag26 := 66;
  ConfFlag27 := 67;
  ConfFlag28 := 83;
  ConfFlag29 := 84;
  UIFlag23 := 76;
  UIFlag24 := 71;
  UIFlag25 := 80;
  SetHelpTopic('TERMINAT.HLP', '^hAlt-M^n');                            { Select help for this screen. }
  HelpBufPtr := @ShowContextHelp;
  LastKey := PickItem(1, 21, UIFlag34, ConfFlag31, 1, 0, 0);
  CloseWindow;
  if LastKey=13 then begin
    case UIFlag34 of
      1: begin
        RunTermEng7;
        ReportTermEngAddress(1);
        LastKey := ShowConfigSend(UIFlag36, 1);
        KeysFlag13 := 1;
        if LastKey=13 then begin
          UpperTermEngDial(DialFlag13Buffer[UIFlag36], 0);
        end else begin
          if LastKey=83 then begin
            ReportDialogsCarrier3(1, 1);
          end;
        end;
        KeysFlag13 := 0;
      end;
      2: begin
        UpperTermEngDial(DialBuf2View, 0);
      end;
      4..9: begin
        if KeysFlag21<>0 then begin
          CloseWindow;
        end;
        case UIFlag34 of
          4: begin
            RunWindows8;
          end;
          5: begin
            ProcessWindows4;
          end;
          6: begin
            RunWindows9;
          end;
          7..9: begin
            SetuNum4 := (UIFlag34 - 7) * 4;
            FidoFlag25 := 0;
            for CallNum := 1 to 4 do begin
              if (HostFlag23Buffer[CallNum + SetuNum4])<>0 then begin
                FidoFlag25 := 1;
              end;
            end;
            if FidoFlag25<>0 then begin
              UIFlag39Word := HostFlag23Buffer[SetuNum4 + 1];
              DialNum12 := HostFlag23Buffer[SetuNum4 + 2];
              DialNum13 := HostFlag23Buffer[SetuNum4 + 3];
              DialNum14 := HostFlag23Buffer[SetuNum4 + 4];
              intr(16, Registers(UIFlag39View));
            end;
            if HostFlag26<>0 then begin
              WindowsCallDos6(1);
            end;
          end;
        end;
        CallNum := ScreenCols;
        WindowsCallDos;
        if ScreenCols<>CallNum then begin
          EngNum4 := 0;
          for SetuNum4 := 0 to MainFlag6Word - 1 do begin
            POctetAt02(UITotal)^[SetuNum4] := 32;
            POctetAt02(DialAddrCount)^[SetuNum4] := SetuFlag9;
          end;
        end;
        SetDialogs2;
        EngFlag11 := 0;
        SetDialogs4;
        UINum4 := (((ScreenRows - 1) * 256) + ScreenCols) - 1;
        PositionTermUtil5;
        if KeysFlag21<>0 then begin
          KeysFlag21 := 0;
          ShowTermUIScreen(0);
        end;
        if MousFlag4<>0 then begin
          RunMouseDrv16;
          SetMouseDrv2;
          SetMouseDrv;
          SetMouseWindow(1, 1, ScreenCols, ScreenRows);
        end;
        RunWindows3;
        RunTermEmul11(0, 0);
      end;
      11: begin
        HostModeUpdate;
      end;
      12: begin
        FaxRecvAllocBufferFile;
      end;
      13: begin
        if ConfirmChoice('Powerful function! Read Online Help first! Continue ?', 0, 1)<>0 then begin
          ExtProtoFindFileDownload(1);
        end;
      end;
      14: begin
        ShowTermUIKeyboard2;
      end;
      15: begin
        RunTermUI7(1);
      end;
      16: begin
        HostFlag39 := 0;
        SetuNum4 := ShowWindows(40, 2, ConfFlag31, ConfFlag30, SetuFlag10, HostFlag27, HostFlag39, 0);
        if SetuNum4<>27 then begin
          UIAddr2View(EngTotal, HostFlag39);
        end;
      end;
      17: begin
        RunTermUI8;
      end;
      18: begin
        TermUIReadBlock;
      end;
      19: begin
        DialogsUpdate;
      end;
      20: begin
        ShowZonesTime;
      end;
      21: begin
        TermUICallDosCarrier;
      end;
    end;
  end;
  if LastKey<>65535 then begin
    LastKey := 0;
  end;
end;
{ Alt-F9 settings and help. }
procedure TermUIAssignFileSend2;
var
  Val6: byte;
  Val7: byte absolute Val6;
  Buf222: array[1..81] of byte;
  Temp10: TStr79 absolute Buf222;
begin
  OpenWindow(1, 1, ScreenCols, 21, ConfFlag30, UserFlag9, 6, 0, HostFlag27, ' History ');
  WriteColourAt(1, 17, ConfFlag30, '⁄'+RepeatChar(TranFlag, ScreenCols - 2)+'ø');
  WriteAt(1, 18, chr(DialFlag4));
  WriteAt(ScreenCols, 18, chr(DialFlag4));
  WriteAt(1, 19, chr(DialFlag4));
  WriteAt(ScreenCols, 19, chr(DialFlag4));
  WriteAt(1, 20, '¿');
  WriteAt(ScreenCols, 20, 'Ÿ');
  WriteColourAt(CentreCol - 37, 18, UserFlag9,
  'Return edit  Space send  L Load  S Save  I Import desc.  C Clear    Esc Exit');
  WriteAt(CentreCol - 37, 19, 'R Remove first word  Ins/Del  Alt-A SmartPad (Cursor-UP will recall strings)');
  PutCellAttr(CentreCol - 37, 19, FileFlag14);
  ColourRect(CentreCol - 16, 19, CentreCol - 10, 19, FileFlag14);
  ColourRect(CentreCol - 7, 19, CentreCol - 3, 19, FileFlag14);
  ColourRect(CentreCol - 37, 18, CentreCol - 32, 18, FileFlag14);
  ColourRect(CentreCol - 24, 18, CentreCol - 20, 18, FileFlag14);
  PutCellAttr(CentreCol - 12, 18, FileFlag14);
  PutCellAttr(CentreCol - 4, 18, FileFlag14);
  PutCellAttr(CentreCol + 4, 18, FileFlag14);
  PutCellAttr(CentreCol + 20, 18, FileFlag14);
  ColourRect(CentreCol + 31, 18, CentreCol + 33, 18, FileFlag14);
  UserFlag50 := SetuFlag10;
  for CallNum := 1 to 16 do begin
    WriteAt(1, CallNumValue, DialBufBuffer[CallNum]);
  end;
  repeat
    ConfFlag3 := 1;
    ConfNumCount := 4980768;
    SetuTotal := 4784211;
    ConfTotal3 := 5374019;
    ConfTotal4 := 22217042;
    PhonTotalWord := 286;
    SetHelpTopic('TERMINAT.HLP', '^hAlt-F9^n');                         { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 16, UIFlag35, ConfFlag31, 1, ScreenCols, 0);
    if LastKey=286 then begin
      LastKey := 27;
      if SmarFlag=0 then begin
        KeysNum := 286;
      end;
    end else begin
      if LastKey=13 then begin
        UserFlag2 := 0;
        LastKey := GetTermEng3(1, UIFlag35, ScreenCols - 1, DialBufBuffer[UIFlag35]);
        UserFlag2 := 1;
        LastKey := 0;
      end else begin
        if LastKey=338 then begin
          for CallNum := 16 downto UIFlag35 do begin
            DialBufBuffer[CallNum] := DialBufBuffer[CallNum - 1];
          end;
          Slot23[UIFlag35].v := 0;
          for CallNum := 1 to 16 do begin
            WriteAt(1, CallNumValue, PadRight(DialBufBuffer[CallNum], ScreenCols));
          end;
        end else begin
          if LastKey=339 then begin
            for CallNum := UIFlag35 to 15 do begin
              DialBufBuffer[CallNum] := DialBufBuffer[CallNum + 1];
            end;
            UIFlag26 := 0;
            for CallNum := 1 to 16 do begin
              WriteAt(1, CallNumValue, PadRight(DialBufBuffer[CallNum], ScreenCols));
            end;
          end else begin
            if GetWinPick10(LastKey)=76 then begin
              UserFlag2 := 0;
              Temp10 := DialBuf3View;
              FileMgrClearBuffer(2);
              if (ImpoFlag8<>0) and ((ConfirmChoice('Load '+StrCaseCopyText3(ImpoFlag8Text)+' into history', 0, 1))<>0)
  then begin
                DialBuf3View := ImpoFlag8Text;
                if DialogsAssignFile2(1)<>0 then begin
                  UserFlag50 := SetuFlag10;
                  for CallNum := 1 to 16 do begin
                    WriteAt(1, CallNumValue, PadRight(DialBufBuffer[CallNum], ScreenCols));
                  end;
                  if (Temp10<>DialBuf3View) and (ConfirmChoice('Use this as history file', 0, 0)=0) then begin
                    DialBuf3View := Temp10;
                  end;
                end;
              end;
              UserFlag2 := 1;
              LastKey := 0;
            end else begin
              if GetWinPick10(LastKey)=83 then begin
                UserFlag2 := 0;
                UIFlag41Text := DialBuf3View;
                if ShowTermUtil3(DialBuf3View, ' Save history in file ', 0)<>0 then begin
                  DialogsAssignFile4;
                  if (UIFlag41Text<>DialBuf3View) and (ConfirmChoice('Use this as history file', 0, 0)=0) then begin
                    DialBuf3View := UIFlag41Text;
                  end;
                end;
                UserFlag2 := 1;
                LastKey := 0;
              end else begin
                if GetWinPick10(LastKey)=82 then begin
                  DialBufBuffer[UIFlag35] := TrimLeft(SkipWord(DialBufBuffer[UIFlag35], 1));
                  WriteAt(1, UIFlag35, PadRight(DialBufBuffer[UIFlag35], ScreenCols));
                end else begin
                  if GetWinPick10(LastKey)=67 then begin
                    for CallNum := 1 to 16 do begin
                      Slot23[CallNum].v := 0;
                      WriteAt(1, CallNumValue, PadRight(DialBufBuffer[CallNum], ScreenCols));
                    end;
                  end else begin
                    if GetWinPick10(LastKey)=73 then begin
                      FileMgrClearBuffer(2);
                      if ImpoFlag8<>0 then begin
                        UIFlag41Text := ImpoFlag8Text;
                        Val7 := 0;
                        assign(PhonStream, GetStrCase(StrCaseCopyText5(UIFlag41Text))+'FILES.BBS');
                        {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
                        reset(PhonStream);
                        FidoNum3 := ioresult;
                        if FidoNum3<>0 then begin
                          assign(PhonStream, GetStrCase(StrCaseCopyText5(UIFlag41Text))+'DESCRIPT.ION');
                          {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
                          reset(PhonStream);
                          FidoNum3 := ioresult;
                          Val7 := 1;
                        end;
                        if FidoNum3=0 then begin
                          UIFlag41Text := StrCaseCopyText3(UIFlag41Text);
                          FidoFlag25 := 0;
                          ImpoFlag8 := 0;
                          {$I+}while ((byte(eof(PhonStream)))=0) and ((pos(UIFlag41Text, UpperText(ImpoFlag8Text)))=0) do
begin{$I-}
                            {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
                          end;
                          if (pos(UIFlag41Text, UpperText(ImpoFlag8Text)))=1 then begin
                            if Val7=1 then begin
                              WinPickCopyText(ImpoFlag8Text);
                            end else begin
                              for CallNum := 1 to 16 do begin
                                Slot23[CallNum].v := 0;
                              end;
                              UserFlag50 := SetuFlag10;
                              CallNum := 0;
                              {$I+}while ((byte(eof(PhonStream)))=0) and (CallNum<16) do begin{$I-}
                                {$I+}if ImpoFlag8<>0 then begin{$I-}
                                  inc(CallNum);
                                  DialBufBuffer[CallNum] := copy(ImpoFlag8Text, 1, ScreenCols);
                                end;
                                {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
                              end;
                              for CallNum := 1 to 16 do begin
                                WriteAt(1, CallNumValue, PadRight(DialBufBuffer[CallNum], ScreenCols));
                              end;
                            end;
                          end;
                          close(PhonStream);
                          FidoNum3 := ioresult;
                        end;
                      end;
                      LastKey := 0;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  until (LastKey=27) or (LastKey=32);
  if LastKey=32 then begin
    PutString(EngTotalPtr, DialBufBuffer[UIFlag35]);
  end;
  CloseWindow;
  LastKey := 0;
end;
{ Save the screen for the dialogue. }
procedure ShowTermUIScreen(Arg: byte);
begin
  TermEngClearBuffer;
  KeysFlag21 := byte(KeysFlag21=0);
  if KeysFlag21<>0 then begin
    OpenWindow(1, 1, ScreenCols, ScreenRows - 4, ConfFlag30, UserFlag9, 0, 0, 0, '');
    ColourRect(1, 2, ScreenCols, (ScreenRows - 4) shr 1, TranFlag14);
    ColourRect(1, ((ScreenRows - 5) shr 1) + 2, ScreenCols, ScreenRows - 5, TranFlag15);
    UserFlag50 := TranFlag4;
    ProcessWindows3(1, 1, UIFlag14, ScreenCols);
    ProcessWindows3(1, ((ScreenRows - 5) shr 1) + 1, UIFlag14, ScreenCols);
    ProcessWindows3(1, ScreenRows - 4, UIFlag14, ScreenCols);
    WriteAt(CentreCol - 10, ScreenRows - 4, ' Alt-Y to abort chat ');
    WriteAt(CentreCol - 27, ((ScreenRows - 5) shr 1) + 1, chr(UIFlag13)+' '#25' Local '#25' '+chr(UIFlag12)+RepeatChar(
UIFlag14, 5)+chr(UIFlag13)+' Split screen chat '+chr(UIFlag12)+RepeatChar(UIFlag14, 5)+chr(UIFlag13)+
  ' '#24' Remote '#24' '+
chr(UIFlag12));
    ColourRect(CentreCol - 26, ((ScreenRows - 5) shr 1) + 1, CentreCol - 16, ((ScreenRows - 5) shr 1) + 1, TranFlag5);
    ColourRect(CentreCol + 18, ((ScreenRows - 5) shr 1) + 1, CentreCol + 29, ((ScreenRows - 5) shr 1) + 1, TranFlag5);
    UIFlag29 := EngFlag33;
    EngFlag33 := 0;
    EngFlag12 := 1;
    EngFlag13 := 1;
    EngFlag14 := 1;
    EngFlag15 := 1;
    MoveCursor(1, 2);
    WindFlag24 := 0;
    if (Arg<>0) and (Slot29[KeysFlag16].v<>0) then begin
      UpperTermEngDial('**EMSI_CHTF5D4'#13, 0);
      StartClock(6);                                                    { Mark the start of the interval. }
      FidoFlag25 := 0;
      while (ElapsedSecs(6)<2) and (FidoFlag25=0) do begin
        while (TermEngCopyData(HostFlag39)<>0) and (ElapsedSecs(6)<3) do begin
          RunTaskEnv2;
        end;
        if (pos('**EMSI_ACKA490'#13, UpperText(KeysFlag10Text)))<>0 then begin
          FidoFlag25 := 1;
          ShowErrorMessage('IEMSI chatter started in other end', 0);
        end;
      end;
      if FidoFlag25=0 then begin
        PutString(EngTotalPtr, 'Terminate full duplex chatter, please start your chatter'#13#10);
        ShowErrorMessage('No auto-chatter in other end', 0);
      end;
    end;
  end else begin
    CloseWindow;
    EngFlag33 := UIFlag29;
  end;
end;
{ Call the screen settings. }
procedure RunTermUI7(Arg: byte);
var
  Buf197: array[1..4] of byte;
  Total8: longint absolute Buf197;
  Addr2: pointer absolute Buf197;
  Val44: byte;
  Val45: byte absolute Val44;
  Val4: byte;
  Val46: byte absolute Val4;
  Val47: byte;
  Val48: byte absolute Val47;
  Buf223: array[1..3] of byte;
  Idx2: integer absolute Buf223;
  Buf201: array[1..2] of byte;
  Num13: word absolute Buf201;
  Buf206: array[1..2] of byte;
  Val49: byte;
  Val50: byte absolute Val49;
  { Mark the start of the interval. }
  procedure TermUIAllocBuffer;
  begin
    if ElapsedSecs(7)>5 then begin
      if TermEngFindFile<>0 then begin
        HostFlag7 := 249;
      end;
      StartClock(7);
    end;
    if (Arg<>0) and (UINum5>0) and (UINum5<ElapsedSecs(6)) then begin
      HostFlag7 := 250;
    end;
    if HostFlag7<>0 then begin
      Val50 := 1;
    end;
    if (KeyReady<>0) or (GetMouseDrv<>0) or (GetWinPick4<>0) or (GetWinPick3<>0) or (GetWinPick2<>0) or (UIAddr3View(
EngTotal)<>0) then begin
      Val50 := 1;
    end;
  end;
begin
  UIAddr := @RunWinPick6;
  Val50 := 0;
  randomize;
  if CpuPPosn<6 then begin
    Val48 := 5;
  end else begin
    if CpuPPosn<7 then begin
      Val48 := RunStrUtil(3) + 10;
    end else begin
      Val48 := ScreenRows - RunStrUtil(10);
    end;
  end;
  if Val48>50 then begin
    Val48 := 50;
  end;
  getmem(Addr2, 9100);                                                  { Allocate the work area. }
  fillchar(Addr2^, 9000, 0);
  FidoFlag25 := DialFlag6;
  DialFlag6 := 1;
  Idx2 := RunStrUtil(4);
  case Idx2 of
    0: begin
      for Idx2 := 1 to 50 do begin
        PField11(Total8)^.v[Idx2] := RunStrUtil(15) + 1;
      end;
    end;
    1: begin
      for Idx2 := 1 to 50 do begin
        PField11(Total8)^.v[Idx2] := 4;
      end;
      Val48 := 1;
    end;
    2: begin
      for Idx2 := 1 to 50 do begin
        PField11(Total8)^.v[Idx2] := 6;
      end;
    end;
    3: begin
      for Idx2 := 1 to 50 do begin
        PField11(Total8)^.v[Idx2] := 7;
      end;
    end;
  end;
  OpenWindow(1, 1, ScreenCols, ScreenRows, 7, 7, 0, 0, 0, '');          { Save the screen for the dialogue. }
  RunWindows4;
  Val46 := 100;
  for Idx2 := 1 to 50 do begin
    PField9(Total8)^.v[Idx2] := 6;
  end;
  if HostFlag21<>0 then begin
    StartClock(7);
    repeat
      for Val45 := 1 to Val48 do begin
        for Idx2 := (PField10(Total8)^.v[Val45]) + 1 downto PField10(Total8)^.v[Val45] do begin
          if ((PField3(Total8)^[Val45][Idx2].v)>0) and ((PField13(Total8)^.v[Val45][Idx2].v)>0) and (
(PField3(Total8)^[Val45][Idx2].v)<ScreenCols) and ((PField13(Total8)^.v[Val45][Idx2].v)<ScreenRows) then
begin
            WriteAt(PField2(Total8)^[Val45][Idx2].v, PField12(Total8)^.v[Val45][Idx2].v, '  ');
          end;
        end;
        if (PField5(Total8)^[Val45].v)>=(ScreenCols - 4) then begin
          PField19(Total8)^.v[Val45].v := 255;
        end;
        if (PField5(Total8)^[Val45].v)<=4 then begin
          PField19(Total8)^.v[Val45].v := 1;
        end;
        if (PField14(Total8)^.v[Val45].v)>=(ScreenRows - 9) then begin
          PField17(Total8)^.v[Val45].v := 255;
        end;
        if (PField14(Total8)^.v[Val45].v)<=3 then begin
          PField17(Total8)^.v[Val45].v := 1;
        end;
        for Idx2 := 30 downto 2 do begin
          PField4(Total8)^[Val45][Idx2] := PField4(Total8)^[Val45][Idx2 - 1];
        end;
        if random(10)=1 then begin
          PField17(Total8)^.v[Val45].v := RunStrUtil(3) - 1;
          PField19(Total8)^.v[Val45].v := RunStrUtil(3) - 1;
          Val46 := RunStrUtil(100) + 50;
          Num13 := RunStrUtil(2);
          if PField10(Total8)^.v[Val45]<=3 then begin
            inc(PField9(Total8)^.v[Val45]);
          end else begin
            if PField10(Total8)^.v[Val45]>=29 then begin
              dec(PField9(Total8)^.v[Val45]);
            end else begin
              if Num13=0 then begin
                inc(PField9(Total8)^.v[Val45]);
              end else begin
                dec(PField9(Total8)^.v[Val45]);
              end;
            end;
          end;
        end;
        PField6(Total8)^[Val45].v := (PField6(Total8)^[Val45].v) + (word(PField18(
Total8)^.v[Val45][Idx2].v));
        PField15(Total8)^.v[Val45].v := (PField15(Total8)^.v[Val45].v) + (word(PField16(
Total8)^.v[Val45][Idx2].v));
        for Idx2 := PField10(Total8)^.v[Val45] downto 1 do begin
          UserFlag50 := PField11(Total8)^.v[Val45];
          if Idx2<5 then begin
            WriteAt(PField2(Total8)^[Val45][Idx2].v, PField12(Total8)^.v[Val45][Idx2].v,
UIFlagBuffer[Idx2]);
          end else begin
            WriteAt(PField2(Total8)^[Val45][Idx2].v, PField12(Total8)^.v[Val45][Idx2].v, '∞∞');
          end;
        end;
      end;
      if TaskFlagView<=0 then begin
        WaitMillis(Val46);
      end else begin
        RunTaskEnv2;
      end;
      TermUIAllocBuffer;
    until Val50<>0;
  end else begin
    repeat
      for Idx2 := 1 to 50 do begin
        RunTaskEnv2;
      end;
      TermUIAllocBuffer;
    until Val50<>0;
  end;
  TransEdUpdate;
  CloseWindow;
  DialFlag6 := FidoFlag25;
  freemem(Addr2, 9100);                                                 { Return the work area to the heap. }
  if KeyReady<>0 then begin
    LastKey := ReadKeyCode;
  end;
  if HostFlag7<>0 then begin
    RunStartup3;
    halt(HostFlag7);
  end else begin
    while ReportTermUtilPassword(5)=0 do begin
    end;
  end;
  StartClock(6);
  UIAddr := @RunTermEng8;
end;
{ Save the screen for the dialogue. }
procedure ShowTermUI;
begin
  OpenWindow(1, 1, 80, 9, 112, 112, 3, 0, 0, '');
  RunWindows4;
  WriteAt(2, 2, GetStrUtil13(']l"=◊@'#255'≠hùÔÙ:ëë'#21'CÑ‚’ÈQ˙ê'#27'òÆı÷·‘&¸', 2334));
  WriteAt(2, 3, GetStrUtil13('á≈◊„ _‚Îx˘#Mj“U[◊WÄ÷Í)NHÛà'#18'ΩEùì—I™‚mﬁ'#2'é1à™ôôÏ˙…H'#11'amx7‹'#1'&KßŸaCÅò«'#25'∞',
23453425));
  WriteAt(2, 4, GetStrUtil13(
'≈Á'#30'óZ⁄'#5'ÅqÁº'#18'Ωú#,∆'#21#3'O`5Ÿ'#0'´˛˙€◊'#5'Éâ∆ØÛ85*Íƒ'#13'ñwÒ%êöÃ'#18#16#28'?–¶’ì≠'#8'ê'#31, 999));
  WriteAt(2, 6, GetStrUtil14(
'w€Òï*3hÚ™§úƒZ‰xï'#19'w7í'#255#24'âSG`ìÆÎéÛ¡’="Ñ{p$ËÈ(í'#8#1'm'#255'tÙfQb'#7#21'õ°¶ŸÂrìﬂãdZx', 23194, -1161895610));
  WriteAt(29, 8, GetStrUtil14('qm†^'#14'Üßd‰'#6'Bæõ'#27'ñ', 31665, -1161951896));
  StartClock(1);
  while (KeyReady=0) and (ElapsedSecs(1)<60) do begin
    RunTaskEnv2;
  end;
  ScanWinPick2;
  CloseWindow;
end;
{ Set the screen settings. }
procedure SetTermUI;
begin
  ImpoFlag8 := 0;
  RunConfig3('Keyboards', PhonArea2, 'KBD', 0, ImpoFlag8Text);
  if ImpoFlag8<>0 then begin
    TermUtilAssignFile4(ImpoFlag8Text);
  end;
end;
begin
  UINum2 := 0;
  UINum3 := 0;
  UIFlag15 := 0;
end.
