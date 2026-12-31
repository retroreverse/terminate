{ Terminal helpers, keyboard translation, status line. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit TermUI;
interface
uses TTypes;
procedure TermUIWriteLine(Arg: string; Arg2: byte);
procedure TermUIWriteBlock(var Arg);
procedure RunTermUI;
procedure RunTermUI2;
procedure RunTermUI3(Arg: byte; Arg2: byte);
procedure TermUIAssignFileSend;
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
uses Dos, Overlay, TermCnst, TermVars, Config, TermHelp, Dialogs, Zones, InfoText, EmsProbe, Startup, TermUtil, FileTags,
  HostMode, AnsiAttr, FaxRecv, TermEng, TermEmul, SoundQ, CpuProbe, ExtProto, FileMgr, FileUtil, ApCom, WinPick, KeyInput,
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
  TFields=record case byte of 0: (Val: byte); 99: (Buf190: array[1..1] of byte) end;
  TFields2=record case byte of 0: (Val2: byte); 99: (Buf191: array[1..1] of byte) end;
  TFields3=record case byte of 0: (Val3: byte); 99: (Buf192: array[1..1] of byte) end;
  TDataFields=record case byte of 0: (z: array[1..129] of byte); 1: (v: byte) end;
  TDataFields2=record case byte of 0: (z: array[1..129] of byte); 1: (p: array[1..1] of byte; v: byte) end;
  TDataFields3=record case byte of 0: (z: array[1..129] of byte); 1: (p: array[1..2] of byte; v: byte) end;
var
  UIFlagBuffer: array[0..1] of TStr2 absolute UIFlag;
  UIFlag5Word: word absolute UIFlag5;
  UIFlag7Word: word absolute UIFlag7;
  UIFlag10Word: word absolute UIFlag10;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  Slot27: byte absolute FileMode;
  UIFlag14Text: string absolute UIFlag14;
  UIFlag17Word: word absolute UIFlag17;
  HelpBufPtr: pointer absolute HelpBuf;
  Slot22: array[0..1] of record v: byte; f: array[1..132] of byte end absolute DialBuf2;
  DialBuf2Buffer: array[0..1] of TStr132 absolute DialBuf2;
  ConfNumCount: longint absolute ConfNum;
  PhonTotalWord: word absolute PhonTotal;
  TaskFlagView: shortint absolute TaskFlag;
  UIFlag27Word: word absolute UIFlag27;
  EngTotalPtr: pointer absolute EngTotal;
  DialAddrCount: longint absolute DialAddr;
  KeysFlag11Text: string absolute KeysFlag11;
  UIFlag30Buffer: array[0..1] of byte absolute UIFlag30;
  UIFlag31Buffer: array[0..1] of byte absolute UIFlag31;
  SetuFlag26Buffer: array[0..1] of word absolute SetuFlag26;
  UIFlag32Buffer: array[0..1] of TStr20 absolute UIFlag32;
  MainFlag7Word: word absolute MainFlag7;
  UIFlag34View: TStr1 absolute UIFlag34;
  DialFlag12Buffer: array[0..1] of TStr50 absolute DialFlag12;
  DialBuf3View: TStr20 absolute DialBuf3;
  HelpFlag4View: TStr46 absolute HelpFlag4;
  Slot28: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag23;
  DialBuf4View: TStr60 absolute DialBuf4;
  UIFlag39Buffer: array[0..1] of byte absolute UIFlag39;
  FileNum19Value: byte absolute FileNum19;
  SetuNum5Value: byte absolute SetuNum5;
  PhonNum3Value: byte absolute PhonNum3;
  FidoNum3Value: byte absolute FidoNum3;
  UIFlag42View: TStr8 absolute UIFlag42;
  UIFlag43Word: word absolute UIFlag43;
  UIFlag43View: TByteArray20 absolute UIFlag43;
  ImpoFlag7Buffer: array[0..1] of byte absolute ImpoFlag7;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag27Text: string absolute FidoFlag27;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Write a line of text. }
procedure TermUIWriteLine(Arg: string; Arg2: byte);
begin
  UserFlag51 := StarFlag13;
  PositionWindows2;
  if Arg2<>0 then begin
    UserFlag51 := 140;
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
  RunConfig3('Translate', PhonArea2, 'XLT', Arg);
  if ((FileExists(PhonArea2+string(Arg)+'.XLT'))=0) and (byte(Arg)<>0) then begin
    assign(ImpoArea5, ExpandEnv(PhonArea2+string(Arg))+'.XLT');
    rewrite(ImpoArea5, 1);
    if ioresult=0 then begin
      {$I+}blockwrite(ImpoArea5, UIArea, 55); {$I-}
      for FileNum19 := 1 to 2 do begin
        for SetuNum5 := 0 to 255 do begin
          {$I+}blockwrite(ImpoArea5, SetuNum5Value, 1, PhonNum3); {$I-}
        end;
      end;
      ImpoFlag7Text := PadRight('', 33);
      {$I+}blockwrite(ImpoArea5, ImpoFlag7Text, 33); {$I-}
      close(ImpoArea5);
      FidoNum3 := ioresult;
    end else begin
      ShowErrorMessage('Could not create default tables', 1);
    end;
  end;
end;
{ Call the screen settings. }
procedure RunTermUI;
var
  Buf193: array[1..80] of byte;
  Temp: TStr79 absolute Buf193;
  Buf194: array[1..80] of byte;
  Temp2: TStr79 absolute Buf194;
  { Write the text in the active window. }
  procedure DrawTermUI;
  begin
    if UIFlag16<>0 then begin
      if ((SetuNum5 * 16) + FileNum19)=(UIFlag30Buffer[(SetuNum5 * 16) + FileNum19]) then begin
        UserFlag51 := SetuFlag34;
      end else begin
        UserFlag51 := SetuFlag33;
      end;
      if UIFlag15<>0 then begin
        WriteAt((FileNum19 * 4) + 2, SetuNum5 + 4, ' '+chr(UIFlag30Buffer[(SetuNum5 * 16) + FileNum19])+' ');
      end else begin
        WriteAt((FileNum19 * 4) + 2, SetuNum5 + 4, NumberField(UIFlag30Buffer[(SetuNum5 * 16) + FileNum19], 3)+' ');
      end;
    end else begin
      if ((SetuNum5 * 16) + FileNum19)=(UIFlag31Buffer[(SetuNum5 * 16) + FileNum19]) then begin
        UserFlag51 := SetuFlag34;
      end else begin
        UserFlag51 := SetuFlag33;
      end;
      if UIFlag15<>0 then begin
        WriteAt((FileNum19 * 4) + 2, SetuNum5 + 4, ' '+chr(UIFlag31Buffer[(SetuNum5 * 16) + FileNum19])+' ');
      end else begin
        WriteAt((FileNum19 * 4) + 2, SetuNum5 + 4, NumberField(UIFlag31Buffer[(SetuNum5 * 16) + FileNum19], 3)+' ');
      end;
    end;
  end;
  { Write the text in the active window. }
  procedure DrawTermUI2;
  begin
    UserFlag51 := SetuFlag34;
    WriteAt(13, 1, PadRight(UIArea3, 8));
    UserFlag51 := SetuFlag34;
    WriteAt(13, 1, PadRight(UIArea3, 8));
    WriteAt(13, 2, PadRight(UIArea, 53));
    UserFlag51 := FileFlag16;
    if UIFlag16<>0 then begin
      WriteAt(47, 3, '( Incoming table )');
    end else begin
      WriteAt(47, 3, '( Outgoing table )');
    end;
    for SetuNum5 := 0 to 15 do begin
      for FileNum19 := 0 to 15 do begin
        DrawTermUI;
      end;
    end;
  end;
  { Alt-W settings and help. }
  procedure TermUIReadBlockFile;
  var
    Buf195: array[1..2] of byte;
    Num6: word absolute Buf195;
    Buf196: array[1..2] of byte;
    Num7: word absolute Buf196;
  begin
    if (ShowTermUtil3(Temp, ' File to convert ', 0)<>0) and (RunTermUI5(Temp, 46, 1, 1)<>0) and (ShowTermUtil3(Temp2,
' Output to which file ', 0)<>0) then begin
      assign(ImpoArea5, Temp);
      reset(ImpoArea5, 1);
      if ioresult=0 then begin
        assign(FileArea7, Temp2);
        rewrite(FileArea7, 1);
        if ioresult=0 then begin
          repeat
            blockread(ImpoArea5, UIFlag40, 4096, Num6);
            if UIFlag16<>0 then begin
              for FileNum19 := 1 to Num6 do begin
                UIFlag39Buffer[FileNum19] := UIFlag30Buffer[UIFlag39Buffer[FileNum19]];
              end;
            end else begin
              for FileNum19 := 1 to Num6 do begin
                UIFlag39Buffer[FileNum19] := UIFlag31Buffer[UIFlag39Buffer[FileNum19]];
              end;
            end;
            blockwrite(FileArea7, UIFlag40, Num6, Num7);                { Write the buffered data. }
          until (Num6=0) or (Num7<>Num6);
          close(FileArea7);
          ShowErrorMessage('Done', 1);
        end else begin
          ShowErrorMessage('Could not write to file', 1);
        end;
        close(ImpoArea5);
      end else begin
        ShowErrorMessage('Could not open file', 1);
      end;
    end;
  end;
begin
  Temp := ModeArea13;
  Temp2 := 'XLATE.TXT';
  OpenWindow(CentreCol - 33, 1, CentreCol + 33, 24, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Translation editor ');
  RunWindows4;
  DrawTermUI2;
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Filename :');
  WriteAt(2, 2, 'Comment  :');
  WriteAt(21, 1, '.XLT');
  PutCellAttr(2, 2, FileFlag16);
  WriteAt(4, 21, 'R Reset  L Load  S Save  T Incoming/outgoing  U ASCII/Value');
  PutCellAttr(4, 21, FileFlag16);
  PutCellAttr(13, 21, FileFlag16);
  PutCellAttr(21, 21, FileFlag16);
  PutCellAttr(29, 21, FileFlag16);
  PutCellAttr(50, 21, FileFlag16);
  WriteAt(17, 22, 'X Translate a file using this table');
  PutCellAttr(17, 22, FileFlag16);
  SetHelpTopic('TERMINAT.HLP', '^hAlt-W^n');                            { Select help for this screen. }
  repeat
    UserFlag51 := FileFlag16;
    if UIFlag15<>0 then begin
      WriteAt(2, 3, '('+NumberField((UIPosn2 * 16) + UIPosn, 3)+')');
    end else begin
      WriteAt(2, 3, '( '+chr((UIPosn2 * 16) + UIPosn)+' )');
    end;
    for PhonNum3 := 0 to 2 do begin
      PutCellAttr(word(((UIPosn * 4) + 2) + PhonNum3), UIPosn2 + 4, SetuFlag36);
    end;
    MoveCursor((UIPosn * 4) + 2, UIPosn2 + 4);
    LastKey := ReadKeyCode;
    if LastKey<>27 then begin
      FileNum19 := UIPosn;
      SetuNum5 := UIPosn2;
      DrawTermUI;
      case LastKey of
        315: begin
          ShowContextHelp;
        end;
        13, 32: begin
          if UIPosn>=8 then begin
            PhonNum3 := 2;
          end else begin
            PhonNum3 := 40;
          end;
          if UIFlag16<>0 then begin
            SetuNum5 := ShowWindows(PhonNum3Value, 2, SetuFlag36, SetuFlag31, SetuFlag34, SetuFlag32, UIFlag30Buffer[(
  UIPosn2 * 16) + UIPosn], 0);
          end else begin
            SetuNum5 := ShowWindows(PhonNum3Value, 2, SetuFlag36, SetuFlag31, SetuFlag33, SetuFlag32, UIFlag31Buffer[(
  UIPosn2 * 16) + UIPosn], 0);
          end;
          FileNum19 := UIPosn;
          SetuNum5 := UIPosn2;
          DrawTermUI;
        end;
        67, 99: begin
          SetuNum5 := GetTermEng3(13, 2, 53, UIArea);
        end;
        76, 108: begin
          TermUIWriteBlock(UIArea3);
          TermEngReadBlock3;
          DrawTermUI2;
        end;
        82, 114: begin
          if UIFlag16<>0 then begin
            for FileNum19 := 0 to 255 do begin
              UIFlag30Buffer[FileNum19] := FileNum19Value;
            end;
          end else begin
            for FileNum19 := 0 to 255 do begin
              UIFlag31Buffer[FileNum19] := FileNum19Value;
            end;
          end;
          DrawTermUI2;
        end;
        83, 115: begin
          if ShowTermUtil3(UIArea3, 'Filename', 2)<>0 then begin
            UserFlag51 := SetuFlag34;
            WriteAt(13, 1, PadRight(UIArea3, 8));
            assign(ImpoArea5, ExpandEnv(PhonArea2+UIArea3)+'.XLT');
            rewrite(ImpoArea5, 1);
            if ioresult=0 then begin
              {$I+}blockwrite(ImpoArea5, UIArea, 55); {$I-}
              {$I+}blockwrite(ImpoArea5, UIFlag30, 256); {$I-}
              {$I+}blockwrite(ImpoArea5, UIFlag31, 256); {$I-}
              ImpoFlag7Text := PadRight('', 33);
              {$I+}blockwrite(ImpoArea5, ImpoFlag7Text, 33); {$I-}
              close(ImpoArea5);
              FidoNum3 := ioresult;
              ShowErrorMessage('Tables has been saved', 1);
            end else begin
              ShowErrorMessage('Could not create default tables', 1);
            end;
          end;
        end;
        84, 116: begin
          UIFlag16 := byte(UIFlag16=0);
          DrawTermUI2;
        end;
        85, 117: begin
          UIFlag15 := byte(UIFlag15=0);
          DrawTermUI2;
        end;
        88, 120: begin
          TermUIReadBlockFile;
        end;
        328: begin
          if UIPosn2=0 then begin
            UIPosn2 := 15;
          end else begin
            dec(UIPosn2);
          end;
        end;
        336: begin
          if UIPosn2=15 then begin
            UIPosn2 := 0;
          end else begin
            inc(UIPosn2);
          end;
        end;
        327: begin
          if UIPosn2=0 then begin
            UIPosn := 0;
          end else begin
            UIPosn2 := 0;
          end;
        end;
        335: begin
          if UIPosn2=15 then begin
            UIPosn := 15;
          end else begin
            UIPosn2 := 15;
          end;
        end;
        329: begin
          dec(UIPosn2, 4);
          if UIPosn2<0 then begin
            UIPosn2 := 0;
          end;
        end;
        337: begin
          inc(UIPosn2, 4);
          if UIPosn2>15 then begin
            UIPosn2 := 15;
          end;
        end;
        271: begin
          dec(UIPosn, 4);
          if UIPosn<0 then begin
            UIPosn := 0;
          end;
        end;
        9: begin
          inc(UIPosn, 4);
          if UIPosn>15 then begin
            UIPosn := 15;
          end;
        end;
        331: begin
          dec(UIPosn);
          if UIPosn<0 then begin
            UIPosn := 15;
          end;
        end;
        333: begin
          inc(UIPosn);
          if UIPosn>15 then begin
            UIPosn := 0;
          end;
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  CloseWindow;
end;
{ Call the screen settings. }
procedure RunTermUI2;
var
  Buf197: array[1..4] of byte;
  Total8: longint absolute Buf197;
  Num8: word absolute Buf197;
  Val4: array[1..2] of byte;
  Num9: word absolute Val4;
  { Allow for the width of the current screen. }
  procedure DrawTermUIText;
  begin
    UserFlag51 := InfoFlag16;
    WriteAt(1, ScreenRows, PadRight(' K-Kill  I-Image  D-Buffer to disk  F-Find text  T-Tag files  G-Grab', ScreenCols -
11)+'≥          ');
  end;
  { Alt-B settings and help. }
  procedure ShowTermUIFile;
  var
    Buf195: array[1..2] of byte;
    Num6: word absolute Buf195;
  begin
    UserFlag51 := InfoFlag16;
    WriteAt(ScreenCols - 7, ScreenRows, NumberField(Total8 div ScreenCols, 3)+'/'+NumberField(Num9 div ScreenCols, 3));
    if (Num9 - (word(ScreenRows) * ScreenCols))>Total8 then begin
      PhonNum3 := Num8;
      for SetuNum5 := 1 to word(ScreenRows) - 1 do begin
        Num6 := word(ScreenCols shl 1) * (SetuNum5 - 1);
        for FileNum19 := 0 to word(ScreenCols) - 1 do begin
          with TFields(PField7(DialAddrCount)^[PhonNum3 + FileNum19]) do begin
            memw[VideoSeg: (FileNum19 shl 1) + Num6] := (POctetAt02(UITotal)^[PhonNum3 + FileNum19]) + swap(Val);
          end;
        end;
        inc(PhonNum3, ScreenCols);
      end;
    end else begin
      PhonNum3 := Num8;
      for SetuNum5 := 1 to word(((Num9 - Total8) div ScreenCols) - 1) do begin
        Num6 := word(ScreenCols shl 1) * (SetuNum5 - 1);
        for FileNum19 := 0 to word(ScreenCols) - 1 do begin
          with TFields2(PField7(DialAddrCount)^[PhonNum3 + FileNum19]) do begin
            memw[VideoSeg: (FileNum19 shl 1) + Num6] := (POctetAt02(UITotal)^[PhonNum3 + FileNum19]) + swap(Val2);
          end;
        end;
        inc(PhonNum3, ScreenCols);
      end;
      PhonNum3 := 0;
      for SetuNum5 := word((Num9 - Total8) div ScreenCols) to word(ScreenRows) - 1 do begin
        Num6 := word(ScreenCols shl 1) * (SetuNum5 - 1);
        for FileNum19 := 0 to word(ScreenCols) - 1 do begin
          with TFields3(PField7(DialAddrCount)^[PhonNum3 + FileNum19]) do begin
            memw[VideoSeg: (FileNum19 shl 1) + Num6] := (POctetAt02(UITotal)^[PhonNum3 + FileNum19]) + swap(Val3);
          end;
        end;
        inc(PhonNum3, ScreenCols);
      end;
    end;
  end;
begin
  OpenWindow(1, 1, ScreenCols, ScreenRows, SetuFlag31, SetuFlag33, 0, 0, SetuFlag32, '');
  RunWindows4;
  DrawTermUIText;
  if (MainFlag7Word mod ScreenCols)=0 then begin
    Num9 := MainFlag7Word;
  end else begin
    Num9 := (MainFlag7Word div ScreenCols) * ScreenCols;
  end;
  Total8 := EngNum4;
  dec(Total8, (ScreenRows - 1) * ScreenCols);
  if Total8<0 then begin
    Total8 := Num9 + Total8;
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
            Total8 := ((Num9 div ScreenCols) * ScreenCols) - ScreenCols;
          end;
          ShowTermUIFile;
        end;
        336: begin
          inc(Total8, ScreenCols);
          if (((Num9 div ScreenCols) * ScreenCols) - ScreenCols)<Total8 then begin
            Total8 := 0;
          end;
          ShowTermUIFile;
        end;
        329: begin
          dec(Total8, longint(ScreenCols) * (ScreenRows - 1));
          if Total8<0 then begin
            Total8 := Num9 + Total8;
          end;
          ShowTermUIFile;
        end;
        337: begin
          inc(Total8, longint(ScreenCols) * (ScreenRows - 1));
          if (Num9 - ScreenCols)<Total8 then begin
            Total8 := Total8 - Num9;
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
            Total8 := Num9 + Total8;
          end;
          ShowTermUIFile;
        end;
        75, 107: begin
          if ConfirmChoice('Delete buffer', 0, 1)<>0 then begin
            EngNum4 := 0;
            Total8 := 0;
            for SetuNum5 := 0 to Num9 - 1 do begin
              POctetAt02(UITotal)^[SetuNum5] := 32;
              POctetAt02(DialAddrCount)^[SetuNum5] := SetuFlag30;
            end;
            ShowTermUIFile;
          end;
        end;
        73, 105: begin
          RunTermUI3(ScreenRows - 1, ScreenCols);
        end;
        68, 100: begin
          ImpoFlag7Text := UIArea2;
          if ShowTermUtil3(ImpoFlag7Text, 'Save buffer in which file ?', 0)<>0 then begin
            if TermUtilAssignFile2(ImpoFlag7Text, 1)<>0 then begin
              UserFlag51 := InfoFlag16;
              {$I+}writeln(FidoStream, #13#10+RepeatChar(236, 79)); {$I-}
              {$I+}writeln(FidoStream, CentreText('Terminate scrollback buffer saved '+MenuFmtReadDate+' '+
  MenuFmtReadTime2, 40));
{$I-}
              {$I+}writeln(FidoStream, RepeatChar(236, 79)+#13#10); {$I-}
              SetuNum5 := 0;
              while SetuNum5<Num9 do begin
                if (SetuNum5 mod 800)=0 then begin
                  WriteAt(ScreenCols - 7, ScreenRows, NumberField(SetuNum5 div ScreenCols, 3));
                end;
                ImpoFlag7 := 0;
                for FileNum19 := 0 to word(ScreenCols) - 1 do begin
                  ImpoFlag7Text := ImpoFlag7Text+chr(POctetAt02(UITotal)^[FileNum19 + SetuNum5]);
                end;
                {$I+}writeln(FidoStream, TrimRight(ImpoFlag7Text)); {$I-}
                inc(SetuNum5, ScreenCols);
              end;
              close(FidoStream);
              FidoNum3 := ioresult;
              WriteAt(ScreenCols - 7, ScreenRows, NumberField(Total8 div 80, 3));
            end else begin
              ShowErrorMessage('Unable to write to file', 1);
            end;
          end;
        end;
        70, 102: begin
          if ShowTermUtil3(UIFlag14, 'Keyword', 1)<>0 then begin
            UserFlag51 := InfoFlag16;
            SetuNum5 := 0;
            while (SetuNum5<Num9) and (LastKey<>27) do begin
              if ((SetuNum5 mod ScreenCols) * 10)=0 then begin
                WriteAt(ScreenCols - 7, ScreenRows, NumberField(SetuNum5 div ScreenCols, 3));
                if KeyReady<>0 then begin
                  LastKey := ReadKeyCode;
                end;
              end;
              ImpoFlag7 := ScreenCols;
              move(POctetAt02(UITotal)^[SetuNum5], mem[dseg: ofs(FidoFlag24)], ScreenCols);
              ImpoFlag7Text := UpperText(ImpoFlag7Text);
              repeat
                PhonNum3 := pos(UIFlag14Text, ImpoFlag7Text);
                if PhonNum3<>0 then begin
                  for FileNum19 := 0 to word(UIFlag14) - 1 do begin
                    POctetAt02(DialAddrCount)^[((SetuNum5 + FileNum19) + PhonNum3) - 1] := (POctetAt02(DialAddrCount)^[((
  SetuNum5 + FileNum19) +
PhonNum3) - 1]) or 128;
                  end;
                  for FileNum19 := 1 to PhonNum3 do begin
                    ImpoFlag7Buffer[FileNum19] := 255;
                  end;
                end;
              until PhonNum3=0;
              inc(SetuNum5, ScreenCols);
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
  Val5: byte;
  Val6: byte absolute Val5;
  { Alt-I settings and help. }
  procedure TermUIAssignFileCapture(Temp3: byte; Val7: byte; Val8: byte; Val9: byte);
  var
    Val10: byte;
    Val11: byte absolute Val10;
    Buf195: byte;
    Val12: byte absolute Buf195;
    Val13: byte;
    Val14: byte absolute Val13;
    Buf196: byte;
    Val15: byte absolute Buf196;
    Buf198: array[1..2] of byte;
    Num10: word absolute Buf198;
  begin
    Num10 := 65535;
    for Val12 := Val7 to Val9 do begin
      for Val11 := Temp3 to Val8 do begin
        Val15 := ReadCellChar(Val11, Val12);
        Val14 := ReadCellAttr(Val11, Val12);
        if (Val11=ScreenCols) and (Val15=32) then begin
          {$I+}write(UIStream, RunAnsiAttr(Val14)); {$I-}
        end else begin
          if Val14<>Num10 then begin
            {$I+}write(UIStream, RunAnsiAttr(Val14)); {$I-}
          end;
          Num10 := Val14;
          {$I+}write(UIStream, chr(Val15)); {$I-}
        end;
      end;
      {$I+}writeln(UIStream); {$I-}
    end;
  end;
begin
  SetHelpTopic('TERMINAT.HLP', '^hAlt-I^n');                            { Select help for this screen. }
  HelpBufPtr := @ShowContextHelp;
  Val6 := ShowDialogs2('Save picture to '+UIArea2+'.CAP', 'Translate into ANSI', 'Save in ASCII', 'Skip', 0, UIFlag38);
  if Val6 in [0, 3] then begin
    exit;
  end else begin
    UIFlag38 := Val6;
  end;
  if EngFlag24=0 then begin
    assign(UIStream, ExpandEnv(SetuArea2+UIArea2)+'.CAP');
    {$I+}settextbuf(UIStream, UIFlag41, 2048); {$I-}
    append(UIStream);
    if ioresult<>0 then begin
      rewrite(UIStream);
      if ioresult<>0 then begin
        ShowErrorMessage('Unable to open capture file', 1);
        exit;
      end;
    end;
  end;
  {$I+}writeln(UIStream, #13#10+RepeatChar(CallFlag2, 79)); {$I-}
  {$I+}writeln(UIStream, CentreText('Terminate image saved '+MenuFmtReadDate+' '+MenuFmtReadTime2, 40)); {$I-}
  {$I+}writeln(UIStream, RepeatChar(236, 79)+#13#10); {$I-}
  if UIFlag38=1 then begin
    TermUIAssignFileCapture(1, 1, Arg2, Arg);
  end else begin
    for SetuNum5 := 0 to word(Arg) - 1 do begin
      ImpoFlag7 := 0;
      for FileNum19 := 0 to word(Arg2) - 1 do begin
        ImpoFlag7Text := ImpoFlag7Text+chr(mem[VideoSeg: (160 * SetuNum5) + (FileNum19 shl 1)]);
      end;
      {$I+}writeln(UIStream, TrimRight(ImpoFlag7Text)); {$I-}
    end;
  end;
  if EngFlag24=0 then begin
    close(UIStream);
    FidoNum3 := ioresult;
  end;
  ShowErrorMessage('Image saved', 1);
end;
{ Save the screen for the dialogue. }
procedure TermUIAssignFileSend;
var
  Buf199: array[1..4096] of byte;
  Val16: byte absolute Buf199;
  Buf200: array[1..256] of byte;
  Temp4: text absolute Buf200;
  Buf201: array[1..102] of byte;
  Temp5: TStr100 absolute Buf201;
  Val17: byte;
  Val18: byte absolute Val17;
  Val19: byte;
  Val20: byte absolute Val19;
  Val21: byte;
  Val22: byte absolute Val21;
  Val23: byte;
  Val24: byte absolute Val23;
begin
  PhonFlag40 := UIFlag33;
  assign(Temp4, HelpFlag4View+'ALT-Z.HLP');
  {$I+}settextbuf(Temp4, Val16, 4096); {$I-}
  reset(Temp4);
  if ioresult=0 then begin
    Val20 := 1;
    Val22 := 0;
    Val24 := 4;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, UIFlag33, InfoFlag22, 0, 0, 0, '');
    RunWindows4;
    while (byte(eof(Temp4)))=0 do begin
      readln(Temp4, Temp5);
      if UpperText(WordAt(Temp5, 1))='HELPSTART' then begin
        Val18 := 0;
        while ((byte(eof(Temp4)))=0) and (Val18<25) and (UpperText(WordAt(Temp5, 1))<>'HELPEND') do begin
          inc(Val18);
          readln(Temp4, Temp5);
          if UpperText(WordAt(Temp5, 1))<>'HELPEND' then begin
            WriteAt(1, Val18, copy(Temp5, 1, 80));
          end;
        end;
      end else begin
        if UpperText(WordAt(Temp5, 1))='HIGHLIGHT' then begin
          ColourRect(word(LeadingNumber(WordAt(Temp5, 2))), word(LeadingNumber(WordAt(Temp5, 3))), word(
LeadingNumber(WordAt(Temp5, 4))), word(LeadingNumber(WordAt(Temp5, 5))), UIFlag33);
        end;
      end;
    end;
    close(Temp4);
  end else begin
    Val20 := 0;
    Val22 := 1;
    Val24 := 3;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, UIFlag33, InfoFlag22, 3, 0, 0, '');
    RunWindows4;
    UserFlag51 := InfoFlag22;
    WriteAt(1, 1, 'Alt-A SmartPad            Alt-=  Load keymap       Alt-1  Sound        on/off');
    WriteAt(1, 2, 'Alt-B Scrollback buffer   Ct-End Send BREAK        Alt-2  ANSI music   on/off');
    WriteAt(1, 3, 'Alt-C Clear screen        ScrLck Doorway mode      Alt-3  Statusline   on/off');
    WriteAt(1, 4, 'Alt-D Dialing directory   Pg-Dn  Download          Alt-4  Usage log    on/off');
    WriteAt(1, 5, 'Alt-E Local echo          Pg-Up  Upload            Alt-5  Add linefeed on/off');
    WriteAt(1, 6, 'Alt-F File manager                                 Alt-6  IEMSI        on/off');
    WriteAt(1, 7, 'Alt-G Run script          Alt-O  Configuration     Alt-7  Change Ctrl  on/off');
    WriteAt(1, 8, 'Alt-H Hang-up phone       Alt-P  Comm Parameters   Alt-8  Change Alt   on/off');
    WriteAt(1, 9, 'Alt-I Screen Image                                 Alt-9  Change Sh+Ct on/off');
    WriteAt(1, 10, 'Alt-J Jump to DOS shell   Alt-X  Terminate         Alt-0  Auto capture on/off');
    WriteAt(1, 11, 'Alt-K String grabber');
    WriteAt(1, 12, 'Alt-L Capture on/off                               Alt-F1 Statusline left');
    WriteAt(1, 13, 'Alt-M Init/Screen/Host                             Alt-F2 Statusline right');
    WriteAt(1, 14, 'Alt-N Send username           Ctrl-Shift-F1        Alt-F3 Pause');
    WriteAt(1, 15, 'Alt-Q Quit autologin          Online manual        Alt-F4 IEMSI server');
    WriteAt(1, 16, 'Alt-R Download path                                Alt-F5 File tagger');
    WriteAt(1, 17, 'Alt-S Send password                                Alt-F6 Tag menu');
    WriteAt(1, 18, 'Alt-T Terminal emulation   Press F1 in any menu    Alt-F7 Point system');
    WriteAt(1, 19, 'Alt-U System information    to get online help     Alt-F8 System searcher');
    WriteAt(1, 20, 'Alt-V VISIBLE FAST (tm)                            Alt-F9 History strings');
    WriteAt(1, 21, 'Alt-W Translate editor                             AltF10 CD audio player');
    WriteAt(1, 22, 'Alt-Y Chat Mode                                    AltF11 Run editor');
    WriteAt(1, 23, 'Alt-Z Help menu           Sh-Esc Runtime info      AltF12 Fax manager');
    UserFlag51 := UIFlag33;
    WriteAt(25, 0, chr(UserFlag3));
    WriteAt(25, 24, chr(UserFlag4));
    WriteAt(50, 0, chr(UserFlag3));
    WriteAt(50, 24, chr(UserFlag4));
    for Val18 := 1 to 23 do begin
      WriteAt(25, Val18, '≥');
      WriteAt(50, Val18, '≥');
    end;
    ColourRect(1, 1, 5, 23, PhonFlag40);
    ColourRect(27, 1, 32, 10, PhonFlag40);
    ColourRect(52, 1, 57, 23, PhonFlag40);
    ColourRect(27, 23, 32, 23, PhonFlag40);
    ColourRect(34, 18, 35, 18, PhonFlag40);
    ColourRect(31, 14, 43, 14, PhonFlag40);
    DrawWindows(29, 13, 45, 16, InfoFlag22, 1, 0);
  end;
  ColourRect(((Val20 + 71) + Val22) + ((shortint(byte(EngFlag23=0))) * Val24), Val20 + 1, (Val20 + 73) + ((
shortint(byte(EngFlag23=0))) * 4), Val20 + 1, PhonFlag40);
  ColourRect(((Val20 + 71) + Val22) + ((shortint(byte(KeysFlag2=0))) * Val24), Val20 + 2, (Val20 + 73) + ((
shortint(byte(KeysFlag2=0))) * 4), Val20 + 2, PhonFlag40);
  ColourRect(((Val20 + 71) + Val22) + ((shortint(byte(KeysFlag25=0))) * Val24), Val20 + 3, (Val20 + 73) + ((
shortint(byte(KeysFlag25=0))) * 4), Val20 + 3, PhonFlag40);
  ColourRect(((Val20 + 71) + Val22) + ((shortint(byte(EngFlag33=0))) * Val24), Val20 + 4, (Val20 + 73) + ((
shortint(byte(EngFlag33=0))) * 4), Val20 + 4, PhonFlag40);
  ColourRect(((Val20 + 71) + Val22) + ((shortint(byte(KeysFlag26=0))) * Val24), Val20 + 5, (Val20 + 73) + ((
shortint(byte(KeysFlag26=0))) * 4), Val20 + 5, PhonFlag40);
  ColourRect(((Val20 + 71) + Val22) + ((shortint(byte(KeysFlag18=0))) * Val24), Val20 + 6, (Val20 + 73) + ((
shortint(byte(KeysFlag18=0))) * 4), Val20 + 6, PhonFlag40);
  ColourRect(((Val20 + 71) + Val22) + ((shortint(byte(SetuFlag71=0))) * Val24), Val20 + 7, (Val20 + 73) + ((
shortint(byte(SetuFlag71=0))) * 4), Val20 + 7, PhonFlag40);
  ColourRect(((Val20 + 71) + Val22) + ((shortint(byte(SetuFlag72=0))) * Val24), Val20 + 8, (Val20 + 73) + ((
shortint(byte(SetuFlag72=0))) * 4), Val20 + 8, PhonFlag40);
  ColourRect(((Val20 + 71) + Val22) + ((shortint(byte(SetuFlag73=0))) * Val24), Val20 + 9, (Val20 + 73) + ((
shortint(byte(SetuFlag73=0))) * 4), Val20 + 9, PhonFlag40);
  ColourRect(((Val20 + 71) + Val22) + ((shortint(byte(KeysFlag23=0))) * Val24), Val20 + 10, (Val20 + 73) + ((
shortint(byte(KeysFlag23=0))) * 4), Val20 + 10, PhonFlag40);
  while KeyReady=0 do begin
    RunTaskEnv2;
  end;
  KeysNum := ReadKeyCode;
  if KeysNum<256 then begin
    KeysNum := 0;
  end;
  LastKey := 0;
  CloseWindow;
end;
{ Call the screen settings. }
procedure RunTermUI4;
var
  Buf197: array[1..4] of byte;
  Total8: longint absolute Buf197;
  Buf202: array[1..4] of byte;
  Val25: byte absolute Buf202;
  Total9: longint absolute Buf202;
  Buf203: array[1..4] of byte;
  Val26: byte absolute Buf203;
  Total10: longint absolute Buf203;
  Buf204: array[1..4] of byte;
  Val27: byte absolute Buf204;
  Total11: longint absolute Buf204;
  Buf205: array[1..4] of byte;
  Val28: byte absolute Buf205;
  Total12: longint absolute Buf205;
  Buf206: array[1..2] of byte;
  Val29: byte absolute Buf206;
  Num11: word absolute Buf206;
  Buf207: array[1..2] of byte;
  Val30: byte absolute Buf207;
  Num12: word absolute Buf207;
  { Write the text in the active window. }
  procedure TermUICallDos;
  var
    Buf208: array[1..250] of byte;
    Val31: byte;
    Val32: byte absolute Val31;
    Val33: byte;
    Val34: byte absolute Val33;
    Buf209: array[1..4] of byte;
    Val35: byte absolute Buf209;
    Temp6: TCharArray4 absolute Buf209;
  begin
    UIFlag43Word := 20224;
    UINum5 := sseg;
    UINum4 := ofs(Val35);
    intr(16, Registers(UIFlag43View));
    if (UIFlag43=79) and (UIFlag44=0) and (Temp6='VESA') then begin
      WriteAt(11, 9, LongStr(Val32)+'.'+LongStr(Val34));
      ColourRect(2, 9, 15, 9, UIFlag33);
    end;
  end;
  { Save the screen for the dialogue. }
  function ShowTermUI2: longint;
  var
    Buf210: array[1..16] of byte;
    Val36: byte absolute Buf210;
    Temp7: TStr15 absolute Buf210;
    Buf211: array[1..2] of byte;
    Val37: byte absolute Buf211;
    Val38: byte;
    Val39: byte absolute Val38;
    Buf212: array[1..5] of byte;
    Total13: longint absolute Buf212;
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, 7, 7, 0, 0, 0, '');
    RunWindows4;
    Total13 := 0;
    Val37 := 0;
    StartClock(6);
    repeat
      Temp7 := ' ±±±±±±±±≤≤€€€€';
      inc(Val37);
      for Val39 := 1 to 25 do begin
        if Val37<16 then begin
          WriteAt(1, Val39, copy(Temp7, 16 - Val37, 15));
          inc(Total13, 1);
        end else begin
          if Val37>81 then begin
            Temp7 := copy(Temp7, 1, 95 - Val37);
            if Val36=0 then begin
              Temp7 := ' ';
            end;
            WriteAt(Val37 - 15, Val39, Temp7);
            inc(Total13, Val36);
            if (Val39=25) and (Val37>=95) then begin
              Val37 := 1;
            end;
          end else begin
            WriteAt(Val37 - 15, Val39, Temp7);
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
    Buf195: array[1..2] of byte;
    Idx: integer absolute Buf195;
  begin
    OpenWindow(CentreCol - 19, 3, CentreCol + 20, 10, InfoFlag14, InfoFlag14, 3, 1, InfoFlag14, ' Sound test ');
    WriteAt(2, 2, 'Frequency');
    WriteAt(2, 4, 'Cursor up/down to change');
    WriteAt(2, 5, '440 = The concert pitch');
    Idx := 440;
    repeat
      WriteColourAt(14, 2, InfoFlag15, NumberField(Idx, 5));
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
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, UIFlag33, InfoFlag22, 3, 0, InfoFlag22, ' System information ');
  RunWindows4;
  UserFlag51 := UIFlag33;
  WriteAt(48, 0, chr(UserFlag3));
  WriteAt(48, 24, chr(UserFlag4));
  ProcessWindows(48, 1, 48, 23, 179);
  WriteAt(36, 0, chr(UserFlag3));
  WriteAt(36, 24, chr(UserFlag4));
  ProcessWindows(36, 1, 36, 23, 179);
  WriteAt(21, 0, chr(UserFlag3));
  WriteAt(21, 24, chr(UserFlag4));
  ProcessWindows(21, 1, 21, 23, 179);
  WriteAt(1, 0, chr(HelpFlag3)+' TERMINATE '+chr(HelpFlag2));
  UserFlag51 := InfoFlag22;
  ColourRect(2, 0, 12, 0, InfoFlag22);
  WriteAt(2, 2, 'Video adapter');
  WriteAt(2, 4, 'Hercules (720x348)');
  WriteAt(2, 5, 'CGA      (640x200)');
  WriteAt(2, 6, 'EGA      (640x350)');
  WriteAt(2, 7, 'MCGA     (640x480)');
  WriteAt(2, 8, 'VGA      (640x480)');
  WriteAt(2, 9, 'VESA');
  ColourRect(1, WindFlag13 + 4, 20, WindFlag13 + 4, UIFlag33);
  TermUICallDos;
  WriteAt(23, 2, 'Multitasker');
  for FileNum19 := 1 to 7 do begin
    WriteAt(23, FileNum19 + 3, GetTaskEnv(FileNum19));
  end;
  if TaskFlagView>0 then begin
    ColourRect(22, TaskFlagView + 3, 35, TaskFlagView + 3, UIFlag33);
  end;
  if (TaskFlag in [2..3, 5]) and (UIFlag27Word<>0) then begin
    WriteAt(32, TaskFlagView + 3, LongStr(UIFlag28)+UIFlag34View+ZeroPad(UIFlag27, 2));
    ColourRect(32, TaskFlagView + 3, 35, TaskFlagView + 3, UIFlag33);
  end;
  WriteAt(24, 20, 'Screen CPS');
  PutCellAttr(24, 20, UIFlag33);
  WriteAt(38, 2, 'Processor');
  for FileNum19 := 0 to 10 do begin
    WriteAt(38, FileNum19 + 4, GetCpuProbe(FileNum19Value));
  end;
  if CpuPPosn<>(-1) then begin
    ColourRect(37, CpuPPosn + 4, 47, CpuPPosn + 4, UIFlag33);
  end;
  WriteAt(38, 15, 'Cache');
  PutCellAttr(38, 15, UIFlag33);
  WriteAt(50, 1, 'Terminate        '+UtilArea);
  WriteAt(50, 2, 'Online time');
  WriteAt(50, 3, 'Date');
  WriteAt(50, 4, 'Time');
  WriteAt(50, 5, 'Operating system');
  if byte(dosversion)>=20 then begin
    WriteAt(67, 5, 'OS/2 '+LongStr(lo(dosversion) div 10)+UIFlag34View+ZeroPad(word(hi(dosversion)), 2));
  end else begin
    WriteAt(67, 5, 'DOS  '+LongStr(word(lo(dosversion)))+UIFlag34View+ZeroPad(word(hi(dosversion)), 2));
  end;
  WriteAt(50, 6, 'FILES=           '+LongStr(RunCpuProbe4));
  WriteAt(50, 7, 'CPU speed ');
  if (CpuPPosn<>(-1)) and (CpuPPosn<>1) then begin
    RunCpuProbe7(Val29, Val30);
    WriteAt(67, 7, LongStr(Num11)+UIFlag34View+LongStr(Num12)+' MHz');
  end;
  WriteAt(50, 8, 'Speed index');
  WriteAt(50, 9, 'MSCDEX (CD-ROM)');
  if CdPlFlag<>0 then begin
    if UIFlag10Word=0 then begin
      WriteAt(67, 9, '<2.00');
    end else begin
      WriteAt(67, 9, LongStr(UIFlag11)+UIFlag34View+ZeroPad(UIFlag10, 2));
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
  WriteAt(50, 12, 'IBM PS/2         '+YesNo(StarFlag24));
  WriteAt(50, 13, 'SHARE.EXE        '+YesNo(UIFlag2));
  WriteAt(50, 14, 'SuperStor        '+YesNo(UIFlag3));
  WriteAt(50, 15, 'Stacker          No');
  if UIFlag17Word<>0 then begin
    WriteAt(67, 15, LongStr(UIFlag18)+UIFlag34View+ZeroPad(UIFlag17, 2));
  end;
  WriteAt(50, 16, 'DoubleSpace      '+YesNo(UIFlag4));
  WriteAt(50, 17, 'Co-processor     '+YesNo(CpuPFlag8));
  WriteAt(50, 18, 'Code page        '+LongStr(InfoNum3));
  WriteAt(50, 19, 'IPX              '+YesNo(UIFlag9));
  WriteAt(50, 20, 'Screen segment   $'+HexWord(VideoSeg));
  WriteAt(50, 21, '4DOS             No');
  if UIFlag7Word<>0 then begin
    WriteAt(67, 21, LongStr(UIFlag7)+UIFlag34View+ZeroPad(UIFlag8, 2));
  end;
  WriteAt(50, 22, 'XMS Free         0kb');
  WriteAt(50, 23, 'EMS Free         0kb');
  if (GetXmsDrv<>0) and (GetXmsDrv2(FileNum19Value, SetuNum5Value)=0) then begin
    WriteAt(67, 22, LongStr(FileNum19)+'kb');
  end;
  if DetectEms<>0 then begin
    WriteAt(67, 23, LongStr(FreeEmsPagesCount * 16)+'kb');
  end;
  ColourRect(67, 1, 78, 23, UIFlag33);
  WriteAt(2, 11, 'Sound (Test)');
  PutCellAttr(9, 11, UIFlag33);
  WriteAt(2, 13, 'Adlib');
  WriteAt(2, 14, 'Soundblaster');
  if (SounFlag6<>0) and (UINum=0) then begin
    ColourRect(2, 13, 6, 13, UIFlag33);
  end;
  if UINum<>0 then begin
    WriteAt(15, 14, '$'+copy(HexWord(UINum), 2, 3));
    ColourRect(2, 14, 18, 14, UIFlag33);
  end;
  if CpuPFlag<>0 then begin
    WriteAt(2, 17, 'HyperDisk');
    ColourRect(2, 17, 10, 17, UIFlag33);
  end else begin
    WriteAt(2, 17, 'DiskCache');
    if UIFlag5Word<>0 then begin
      ColourRect(2, 17, 10, 17, UIFlag33);
      WriteAt(16, 17, LongStr(UIFlag6)+UIFlag34View+ZeroPad(UIFlag5, 2));
      CpuProbeCallDos(Val25, Val26, Val27, Val28);
      UserFlag51 := InfoFlag22;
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
  UserFlag51 := UIFlag33;
  UIFlag42 := 0;
  if KeysFlag19=0 then begin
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
                FileNum19 := ShowDialogs2('Change internal 486 8kb cache', 'On', 'Off', 'Exit', 3, 3);
                if FileNum19=1 then begin
                  RunCpuProbe;
                end else begin
                  if FileNum19=2 then begin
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
    if UIFlag42View<>MenuFmtReadTime3 then begin
      if KeysFlag19<>0 then begin
        WriteAt(67, 2, GetMenuFmt(1));
      end;
      WriteAt(67, 3, TrimChars(MenuFmtReadDate, [32])+' ');
      WriteAt(67, 4, MenuFmtReadTime3);
      UIFlag42View := MenuFmtReadTime3;
    end;
    if KeyReady=0 then begin
      Total8 := TimeTermUtil2;
      if KeyReady=0 then begin
        WriteAt(67, 8, LongStr(Total8 div 10)+UIFlag34View+LongStr(Total8 mod 10)+'  ');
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
  Buf213: array[1..127] of byte;
  Val40: byte absolute Buf213;
  Val41: byte;
  Val42: byte absolute Val41;
  Val43: byte;
  Buf214: array[0..1] of byte absolute Val43;
  Val44: byte absolute Val43;
  Temp8: TStr128 absolute Val43;
  Buf215: array[1..4] of byte;
  Total14: longint absolute Buf215;
  Addr: pointer absolute Buf215;
  Buf216: array[1..14] of byte;
  Temp9: TStr12 absolute Buf216;
  Val45: byte;
  Val46: byte absolute Val45;
  { Start the directory search. }
  procedure TermUIAllocBufferFile(Temp3: TStr128);
  var
    Buf217: array[1..14] of byte;
    Temp10: string absolute Buf217;
    Buf208: array[1..8] of byte;
    Val47: byte;
    Val48: byte absolute Val47;
    Buf218: array[1..21] of byte;
    Temp11: TByteArray43 absolute Buf218;
  begin
    WriteColourAt(2, 2, FileFlag16, PadRight(copy(Temp3, 1, 70), 70));
    findfirst(Temp3+'\'+Temp9, 39, SearchRec(ConfBuf9View));
    while DosStatus=0 do begin
      if Val46<20 then begin
        inc(Val46);
        PField(Total14)^[Val46] := Temp3+'\'+FidoFlag27Text;
        WriteColourAt(2, Val46 + 3, SetuFlag34, PField(Total14)^[Val46]);
      end else begin
        for FileNum19 := 1 to 19 do begin
          PField(Total14)^[FileNum19] := PField(Total14)^[FileNum19 + 1];
        end;
        PField(Total14)^[Val46] := Temp3+'\'+FidoFlag27Text;
        DispatchWindows(1, 2, 4, 70, 23, 1, SetuFlag33);
        WriteColourAt(2, Val46 + 3, SetuFlag34, PField(Total14)^[Val46]);
      end;
      findnext(SearchRec(ConfBuf9View));
    end;
    findfirst(Temp3+'\*.*', 63, SearchRec(Temp11));                     { Start the directory search. }
    while (DosStatus=0) and (KeyReady=0) do begin
      if length(Temp3+'\'+Temp10)>129 then begin
        exit;
      end;
      if (Temp10<>'.') and (Temp10<>'..') and ((Val48 and 16)=16) then begin
        TermUIAllocBufferFile(Temp3+'\'+Temp10);
      end;
      findnext(SearchRec(Temp11));
    end;
  end;
begin
  Temp8 := string(Arg);
  getmem(Addr, 2580);
  RunTermUI5 := 1;
  if Val44<>0 then begin
    if (Val44>1) and (Val40=58) and (Val42 in [65..90]) and (disksize(Val42 - 64)=(-1)) then begin
      ShowErrorMessage('Drive not found', 1);
      RunTermUI5 := 0;
    end else begin
      assign(ImpoArea5, Temp8);
      PhonFlag40 := Slot27;
      Slot27 := 192;
      reset(ImpoArea5, 128);
      Slot27 := PhonFlag40;
      FidoNum3 := ioresult;
      if FidoNum3=0 then begin
        close(ImpoArea5);
        FidoNum3 := ioresult;
      end;
      if (FidoNum3Value in [2..3]) and (Arg4=0) then begin
        ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
      end else begin
        if (FidoNum3Value in [2..3, 18]) and (Arg4<>0) then begin
          FileNum19 := Val44;
          while (FileNum19>1) and (not ((Buf214[FileNum19 - 1]) in [58, 92])) do begin
            dec(FileNum19);
          end;
          Temp9 := copy(Temp8, FileNum19, 255);
          ImpoFlag7Text := copy(Temp8, 1, FileNum19 - 1);
          Val46 := 0;
          findfirst(Temp8, 32, SearchRec(ConfBuf9View));                { Start the directory search. }
          while (DosStatus=0) and (Val46<20) do begin
            inc(Val46);
            PField(Total14)^[Val46] := ImpoFlag7Text+FidoFlag27Text;
            findnext(SearchRec(ConfBuf9View));
          end;
          FidoFlag23 := 1;
          if (Arg3<>0) and (Val46=0) then begin
            FidoFlag23 := ConfirmChoice('File not found. Scan drives for matches', 0, 1);
          end;
          if FidoFlag23<>0 then begin
            if Val46=1 then begin
              Temp8 := PText255At0(Total14)^;
              ScanWinPick2;
            end else begin
              OpenWindow(1, 1, ScreenCols, 25, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32,
' File finder: Space=Next drive, Return=Select, ESC=Abort ');
              RunWindows4;
              WriteAt(2, 1, 'Searching for: ');
              WriteColourAt(17, 1, SetuFlag34, Temp9);
              if Val46=0 then begin
                if (ImpoFlag7=0) or (ImpoFlag8<>58) then begin
                  ImpoFlag7Text := UtilArea11;
                end;
                HostFlag6 := FidoFlag24;
                TermUIAllocBufferFile(copy(ImpoFlag7Text, 1, 2));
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
                  if (HostFlag6<>ImpoFlag6) and ((UITotal2 and CallTotal4)<>0) and (disksize(ImpoFlag6 - 64)<>(-1)) then
  begin
                    TermUIAllocBufferFile(chr(ImpoFlag6)+':');
                  end;
                end;
              end else begin
                if Val46>1 then begin
                  for FileNum19 := 1 to Val46 do begin
                    WriteAt(2, FileNum19 + 3, PField(Total14)^[FileNum19]);
                  end;
                end;
              end;
              if Val46=0 then begin
                if LastKey<>27 then begin
                  ShowErrorMessage('Could not find file', 1);
                end;
                RunTermUI5 := 0;
              end else begin
                if Val46=1 then begin
                  Temp8 := PText255At0(Total14)^;
                  ScanWinPick2;
                end else begin
                  ScanWinPick2;
                  PhonFlag40 := 1;
                  LastKey := PickItem(4, Val46, PhonFlag40, SetuFlag36, 2, ScreenCols - 3, 0);
                  if LastKey<>27 then begin
                    Temp8 := PField(Total14)^[PhonFlag40];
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
  TStr128(Arg) := copy(Temp8, 1, Arg2);
  freemem(Addr, 2580);                                                  { Return the work area to the heap. }
end;
{ Save the screen for the dialogue. }
procedure ShowTermUIKeyboard2;
begin
  ImpoFlag7Text := ShowDialogsPassword('Lock keyboard');
  if (LastKey=13) and (ImpoFlag7<>0) then begin
    OpenWindow(CentreCol - 9, 7, CentreCol + 9, 11, 112, 112, 3, 2, 112, '');
    RunWindows4;
    WriteAt(2, 2, 'Keyboard locked');
    StartClock(6);
    repeat
      ReadKeyCode;
      UIFlag45Text := ShowDialogsPassword('Unlock keyboard');
      if (LastKey=13) and (UIFlag45<>0) and (ImpoFlag7Text<>UIFlag45Text) then begin
        for SetuNum5 := 1 to 3 do begin
          for FileNum19 := 1200 downto 800 do begin
            RunSoundQ3(FileNum19);
            WaitMillis(2);
            RunSoundQ3(1300 - FileNum19);
            WaitMillis(2);
          end;
        end;
        RunSoundQ6;
      end;
      ScanWinPick2;
    until ImpoFlag7Text=UIFlag45Text;
    CloseWindow;
  end;
end;
{ Call the screen settings. }
procedure RunTermUI6;
  { Read the next block. }
  procedure TermUIReadBlock;
  var
    Buf195: array[1..2] of byte;
    Num6: word absolute Buf195;
    Buf196: array[1..2] of byte;
    Num7: word absolute Buf196;
    Buf219: array[1..130] of byte;
    Temp12: file absolute Buf219;
    Buf220: array[1..256] of byte;
    Buf221: array[1..2] of byte absolute Buf220;
    Val49: byte absolute Buf220;
  begin
    FileMgrClearBuffer(2);
    if ImpoFlag7<>0 then begin
      assign(Temp12, ImpoFlag7Text);
      reset(Temp12, 1);
      if ioresult=0 then begin
        LastKey := 0;
        repeat
          blockread(Temp12, Val49, 256, Num6);
          for Num7 := 1 to Num6 do begin
            PositionTermEng4(Buf221[Num7]);
          end;
        until (LastKey<>0) or (Num6=0) or (Num6<>256);
        close(Temp12);
        FidoNum3 := ioresult;
      end;
    end;
  end;
  { Call the screen settings. }
  procedure RunTermUI8;
  var
    Buf195: array[1..2] of byte;
    Val12: byte absolute Buf195;
    Num6: word absolute Buf195;
    Buf222: array[1..14] of byte;
    Buf223: array[0..1] of byte absolute Buf222;
    { Alt-M settings and help. }
    function TermUICallDosCarrier(TCharArray1: byte; var Temp13): byte;
    begin
      TermUICallDosCarrier := 0;
      UpperTermEngDial('ATS'+LongStr(TCharArray1)+'?'+#13, 0);
      WaitTicks(10);
      StartClock(6);
      ImpoFlag7 := 0;
      UIFlag45 := 0;
      FidoFlag23 := 0;
      FileFlag33 := 0;
      repeat
        if TermEngCopyData(ImpoFlag6)<>0 then begin
          if ImpoFlag6 in [48..57] then begin
            ImpoFlag7Text := ImpoFlag7Text+chr(ImpoFlag6);
            FidoFlag23 := 1;
          end else begin
            if (FidoFlag23<>0) and (not (ImpoFlag6 in [48..57])) then begin
              FileFlag33 := 1;
            end;
          end;
        end;
      until (FileFlag33<>0) or (ElapsedSecs(6)>3) or (KeyReady<>0);
      if KeyReady<>0 then begin
        SetuNum5 := ReadKeyCode;
      end;
      if FileFlag33<>0 then begin
        TermUICallDosCarrier := 1;
        word(Temp13) := LeadingNumber(ImpoFlag7Text);
      end;
    end;
  begin
    ShowTermUtil4;
    OpenWindow(CentreCol - 27, 1, CentreCol + 27, 21, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' S-registers ');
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
    UserFlag51 := SetuFlag34;
    UpperTermEngDial('ATE0'#13, 0);
    WaitTicks(50);
    FlushInBuffer(EngTotal);
    for Num6 := 0 to 12 do begin
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end;
      if LastKey=27 then begin
        Num6 := 12;
      end else begin
        if TermUICallDosCarrier(Val12, PhonNum3Value)<>0 then begin
          Buf223[Num6] := PhonNum3Value;
          WriteAt(18, Num6 + 3, NumberField(Buf223[Num6], 3));
        end;
        FlushInBuffer(EngTotal);
        WaitTicks(20);
        while TermEngCopyData(HostFlag6)<>0 do begin
        end;
      end;
    end;
    FlushInBuffer(EngTotal);
    UIFlag45 := 0;
    PhonFlag40 := 1;
    repeat
      UIFlag19 := 0;
      UIFlag20 := 0;
      SetHelpTopic('TERMINAT.HLP', '^hAlt-M^n');                        { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(3, 17, PhonFlag40, SetuFlag36, 2, 5, 0);
      if LastKey=13 then begin
        if PhonFlag40=15 then begin
          PhonNum3 := 0;
          if DrawWinPick4(18, 17, SetuFlag34, SetuFlag35, 3, 999, PhonNum3Value)=13 then begin
            if TermUICallDosCarrier(PhonNum3Value, PhonNum3Value)<>0 then begin
              WriteAt(22, 17, '= '+NumberField(PhonNum3, 3));
            end else begin
              WriteAt(18, 17, '            ');
            end;
          end;
        end else begin
          if PhonFlag40=17 then begin
            UIFlag45Text := 'AT&W'#13;
            SetuNum5 := GetTermEng3(18, 19, 30, UIFlag45Text);
          end else begin
            PhonNum3 := Buf223[PhonFlag40 - 1];
            SetuNum5 := DrawWinPick4(18, PhonFlag40 + 2, SetuFlag34, SetuFlag35, 3, 999, PhonNum3Value);
            UpperTermEngDial('ATS'+LongStr(PhonFlag40 - 1)+'='+LongStr(PhonNum3)+#13, 0);
            WaitTicks(50);
            FlushInBuffer(EngTotal);
            if TermUICallDosCarrier(PhonFlag40 - 1, PhonNum3Value)<>0 then begin
              Buf223[PhonFlag40 - 1] := PhonNum3Value;
            end;
            WriteAt(18, PhonFlag40 + 2, NumberField(Buf223[PhonFlag40 - 1], 3));
          end;
        end;
      end;
    until LastKey=27;
    CloseWindow;
    CloseTermUtil;
    UpperTermEngDial('ATE1'#13, 0);
    WaitTicks(25);
    if UIFlag45<>0 then begin
      UpperTermEngDial(UIFlag45Text, 0);
      WaitTicks(25);
    end;
    FlushInBuffer(EngTotal);
  end;
begin
  if ScreenCols=80 then begin
    OpenWindow(26, 2, 54, 23, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Miscellaneous functions ');
  end else begin
    OpenWindow(2, 2, 30, 23, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Miscellaneous functions ');
  end;
  WriteColourAt(0, 3, SetuFlag31, '√'+RepeatChar(196, 27)+'¥');
  WriteColourAt(0, 10, SetuFlag31, '√'+RepeatChar(196, 27)+'¥');
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Modem reset/Init device');
  WriteAt(2, 2, 'Answer call at once');
  WriteAt(2, 4, '25 lines');
  WriteAt(2, 5, '30 lines');
  WriteAt(2, 6, '43/50 lines');
  for FileNum19 := 1 to 3 do begin
    WriteAt(4, FileNum19 + 6, UIFlag32Buffer[FileNum19]);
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
  PutCellAttr(2, 1, FileFlag16);
  PutCellAttr(2, 2, FileFlag16);
  ColourRect(2, 4, 2, 6, FileFlag16);
  UserFlag51 := FileFlag16;
  WriteAt(2, 7, 'V');
  WriteAt(2, 8, 'O');
  WriteAt(2, 9, 'E');
  ColourRect(2, 11, 2, 20, FileFlag16);
  ConfFlag2 := 0;
  ConfFlag7 := 0;
  ConfFlag10 := 0;
  ConfFlag15 := 77;
  ConfFlag16 := 65;
  ConfFlag18 := 50;
  ConfFlag19 := 51;
  ConfFlag20 := 52;
  ConfFlag21 := 86;
  UIFlag21 := 79;
  ConfFlag22 := 69;
  UIFlag22 := 72;
  UIFlag23 := 70;
  ConfFlag23 := 82;
  ConfFlag24 := 75;
  ConfFlag25 := 66;
  ConfFlag26 := 67;
  ConfFlag27 := 83;
  ConfFlag28 := 84;
  UIFlag24 := 76;
  UIFlag25 := 71;
  SetHelpTopic('TERMINAT.HLP', '^hAlt-M^n');                            { Select help for this screen. }
  HelpBufPtr := @ShowContextHelp;
  LastKey := PickItem(1, 20, UIFlag35, SetuFlag36, 1, 0, 0);
  CloseWindow;
  if LastKey=13 then begin
    case UIFlag35 of
      1: begin
        RunTermEng7;
        ReportTermEngAddress(1);
        LastKey := ShowConfigSend(UIFlag37, 1);
        KeysFlag14 := 1;
        if LastKey=13 then begin
          UpperTermEngDial(DialFlag12Buffer[UIFlag37], 0);
        end else begin
          if LastKey=83 then begin
            ReportDialogsCarrier3(1, 1);
          end;
        end;
        KeysFlag14 := 0;
      end;
      2: begin
        UpperTermEngDial(DialBuf3View, 0);
      end;
      4..9: begin
        if KeysFlag22<>0 then begin
          CloseWindow;
        end;
        case UIFlag35 of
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
            SetuNum5 := (UIFlag35 - 7) * 4;
            FidoFlag23 := 0;
            for FileNum19 := 1 to 4 do begin
              if (SetuFlag26Buffer[FileNum19 + SetuNum5])<>0 then begin
                FidoFlag23 := 1;
              end;
            end;
            if FidoFlag23<>0 then begin
              UIFlag43Word := SetuFlag26Buffer[SetuNum5 + 1];
              DialNum12 := SetuFlag26Buffer[SetuNum5 + 2];
              DialNum13 := SetuFlag26Buffer[SetuNum5 + 3];
              DialNum14 := SetuFlag26Buffer[SetuNum5 + 4];
              intr(16, Registers(UIFlag43View));
            end;
            if SetuFlag29<>0 then begin
              WindowsCallDos6(1);
            end;
          end;
        end;
        FileNum19 := ScreenCols;
        WindowsCallDos;
        if ScreenCols<>FileNum19 then begin
          EngNum4 := 0;
          for SetuNum5 := 0 to MainFlag7Word - 1 do begin
            POctetAt02(UITotal)^[SetuNum5] := 32;
            POctetAt02(DialAddrCount)^[SetuNum5] := SetuFlag30;
          end;
        end;
        SetDialogs2;
        EngFlag11 := 0;
        SetDialogs4;
        UINum2 := (((ScreenRows - 1) * 256) + ScreenCols) - 1;
        PositionTermUtil5;
        if KeysFlag22<>0 then begin
          KeysFlag22 := 0;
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
        RunHostMode;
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
        HostFlag6 := 0;
        SetuNum5 := ShowWindows(40, 2, SetuFlag36, SetuFlag31, SetuFlag34, SetuFlag32, HostFlag6, 0);
        if SetuNum5<>27 then begin
          UIAddr2View(EngTotal, HostFlag6);
        end;
      end;
      17: begin
        RunTermUI8;
      end;
      18: begin
        TermUIReadBlock;
      end;
      19: begin
        RunDialogs2;
      end;
      20: begin
        ShowZonesTime;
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
  Val5: byte;
  Val6: byte absolute Val5;
  Buf224: array[1..81] of byte;
  Temp14: TStr79 absolute Buf224;
begin
  OpenWindow(1, 1, ScreenCols, 21, SetuFlag31, SetuFlag33, 6, 0, SetuFlag32, ' History ');
  WriteColourAt(1, 17, SetuFlag31, '⁄'+RepeatChar(196, ScreenCols - 2)+'ø');
  WriteAt(1, 18, '≥');
  WriteAt(ScreenCols, 18, '≥');
  WriteAt(1, 19, '≥');
  WriteAt(ScreenCols, 19, '≥');
  WriteAt(1, 20, '¿');
  WriteAt(ScreenCols, 20, 'Ÿ');
  WriteColourAt(CentreCol - 37, 18, SetuFlag33,
  'Return edit  Space send  L Load  S Save  I Import desc.  C Clear    Esc Exit');
  WriteAt(CentreCol - 37, 19, 'R Remove first word  Ins/Del  Alt-A SmartPad (Cursor-UP will recall strings)');
  PutCellAttr(CentreCol - 37, 19, FileFlag16);
  ColourRect(CentreCol - 16, 19, CentreCol - 10, 19, FileFlag16);
  ColourRect(CentreCol - 7, 19, CentreCol - 3, 19, FileFlag16);
  ColourRect(CentreCol - 37, 18, CentreCol - 32, 18, FileFlag16);
  ColourRect(CentreCol - 24, 18, CentreCol - 20, 18, FileFlag16);
  PutCellAttr(CentreCol - 12, 18, FileFlag16);
  PutCellAttr(CentreCol - 4, 18, FileFlag16);
  PutCellAttr(CentreCol + 4, 18, FileFlag16);
  PutCellAttr(CentreCol + 20, 18, FileFlag16);
  ColourRect(CentreCol + 31, 18, CentreCol + 33, 18, FileFlag16);
  UserFlag51 := SetuFlag34;
  for FileNum19 := 1 to 16 do begin
    WriteAt(1, FileNum19Value, DialBuf2Buffer[FileNum19]);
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
    LastKey := PickItem(1, 16, UIFlag36, SetuFlag36, 1, ScreenCols, 0);
    if LastKey=286 then begin
      LastKey := 27;
      if SmarFlag=0 then begin
        KeysNum := 286;
      end;
    end else begin
      if LastKey=13 then begin
        UserFlag2 := 0;
        LastKey := GetTermEng3(1, UIFlag36, ScreenCols - 1, DialBuf2Buffer[UIFlag36]);
        UserFlag2 := 1;
        LastKey := 0;
      end else begin
        if LastKey=338 then begin
          for FileNum19 := 16 downto UIFlag36 do begin
            DialBuf2Buffer[FileNum19] := DialBuf2Buffer[FileNum19 - 1];
          end;
          Slot22[UIFlag36].v := 0;
          for FileNum19 := 1 to 16 do begin
            WriteAt(1, FileNum19Value, PadRight(DialBuf2Buffer[FileNum19], ScreenCols));
          end;
        end else begin
          if LastKey=339 then begin
            for FileNum19 := UIFlag36 to 15 do begin
              DialBuf2Buffer[FileNum19] := DialBuf2Buffer[FileNum19 + 1];
            end;
            UIFlag26 := 0;
            for FileNum19 := 1 to 16 do begin
              WriteAt(1, FileNum19Value, PadRight(DialBuf2Buffer[FileNum19], ScreenCols));
            end;
          end else begin
            if GetWinPick10(LastKey)=76 then begin
              UserFlag2 := 0;
              Temp14 := DialBuf4View;
              FileMgrClearBuffer(2);
              if (ImpoFlag7<>0) and ((ConfirmChoice('Load '+StrCaseCopyText3(ImpoFlag7Text)+' into history', 0, 1))<>0)
  then begin
                DialBuf4View := ImpoFlag7Text;
                if DialogsAssignFile2(1)<>0 then begin
                  UserFlag51 := SetuFlag34;
                  for FileNum19 := 1 to 16 do begin
                    WriteAt(1, FileNum19Value, PadRight(DialBuf2Buffer[FileNum19], ScreenCols));
                  end;
                  if (Temp14<>DialBuf4View) and (ConfirmChoice('Use this as history file', 0, 0)=0) then begin
                    DialBuf4View := Temp14;
                  end;
                end;
              end;
              UserFlag2 := 1;
              LastKey := 0;
            end else begin
              if GetWinPick10(LastKey)=83 then begin
                UserFlag2 := 0;
                UIFlag45Text := DialBuf4View;
                if ShowTermUtil3(DialBuf4View, ' Save history in file ', 0)<>0 then begin
                  DialogsAssignFile4;
                  if (UIFlag45Text<>DialBuf4View) and (ConfirmChoice('Use this as history file', 0, 0)=0) then begin
                    DialBuf4View := UIFlag45Text;
                  end;
                end;
                UserFlag2 := 1;
                LastKey := 0;
              end else begin
                if GetWinPick10(LastKey)=82 then begin
                  DialBuf2Buffer[UIFlag36] := TrimLeft(SkipWord(DialBuf2Buffer[UIFlag36], 1));
                  WriteAt(1, UIFlag36, PadRight(DialBuf2Buffer[UIFlag36], ScreenCols));
                end else begin
                  if GetWinPick10(LastKey)=67 then begin
                    for FileNum19 := 1 to 16 do begin
                      Slot22[FileNum19].v := 0;
                      WriteAt(1, FileNum19Value, PadRight(DialBuf2Buffer[FileNum19], ScreenCols));
                    end;
                  end else begin
                    if GetWinPick10(LastKey)=73 then begin
                      FileMgrClearBuffer(2);
                      if ImpoFlag7<>0 then begin
                        UIFlag45Text := ImpoFlag7Text;
                        Val6 := 0;
                        assign(FidoStream, GetStrCase(StrCaseCopyText5(UIFlag45Text))+'FILES.BBS');
                        {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
                        reset(FidoStream);
                        FidoNum3 := ioresult;
                        if FidoNum3<>0 then begin
                          assign(FidoStream, GetStrCase(StrCaseCopyText5(UIFlag45Text))+'DESCRIPT.ION');
                          {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
                          reset(FidoStream);
                          FidoNum3 := ioresult;
                          Val6 := 1;
                        end;
                        if FidoNum3=0 then begin
                          UIFlag45Text := StrCaseCopyText3(UIFlag45Text);
                          FidoFlag23 := 0;
                          ImpoFlag7 := 0;
                          {$I+}while ((byte(eof(FidoStream)))=0) and ((pos(UIFlag45Text, UpperText(ImpoFlag7Text)))=0) do
begin{$I-}
                            {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
                          end;
                          if (pos(UIFlag45Text, UpperText(ImpoFlag7Text)))=1 then begin
                            if Val6=1 then begin
                              WinPickCopyText(ImpoFlag7Text);
                            end else begin
                              for FileNum19 := 1 to 16 do begin
                                Slot22[FileNum19].v := 0;
                              end;
                              UserFlag51 := SetuFlag34;
                              FileNum19 := 0;
                              {$I+}while ((byte(eof(FidoStream)))=0) and (FileNum19<16) do begin{$I-}
                                {$I+}if ImpoFlag7<>0 then begin{$I-}
                                  inc(FileNum19);
                                  DialBuf2Buffer[FileNum19] := copy(ImpoFlag7Text, 1, ScreenCols);
                                end;
                                {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
                              end;
                              for FileNum19 := 1 to 16 do begin
                                WriteAt(1, FileNum19Value, PadRight(DialBuf2Buffer[FileNum19], ScreenCols));
                              end;
                            end;
                          end;
                          close(FidoStream);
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
    PutString(EngTotalPtr, DialBuf2Buffer[UIFlag36]);
  end;
  CloseWindow;
  LastKey := 0;
end;
{ Save the screen for the dialogue. }
procedure ShowTermUIScreen(Arg: byte);
begin
  TermEngClearBuffer;
  KeysFlag22 := byte(KeysFlag22=0);
  if KeysFlag22<>0 then begin
    OpenWindow(1, 1, ScreenCols, ScreenRows - 4, SetuFlag31, SetuFlag33, 0, 0, 0, '');
    ColourRect(1, 2, ScreenCols, (ScreenRows - 4) shr 1, InfoFlag23);
    ColourRect(1, ((ScreenRows - 5) shr 1) + 2, ScreenCols, ScreenRows - 5, InfoFlag24);
    UserFlag51 := InfoFlag14;
    ProcessWindows3(1, 1, 205, ScreenCols);
    ProcessWindows3(1, ((ScreenRows - 5) shr 1) + 1, 205, ScreenCols);
    ProcessWindows3(1, ScreenRows - 4, 205, ScreenCols);
    WriteAt(CentreCol - 10, ScreenRows - 4, ' Alt-Y to abort chat ');
    WriteAt(CentreCol - 27, ((ScreenRows - 5) shr 1) + 1, chr(UIFlag13)+' '#25' Local '#25' '+chr(UIFlag12)+'ÕÕÕÕÕ'+chr(
UIFlag13)+' Split screen chat '+chr(UIFlag12)+'ÕÕÕÕÕ'+chr(UIFlag13)+' '#24' Remote '#24' '+chr(UIFlag12));
    ColourRect(CentreCol - 26, ((ScreenRows - 5) shr 1) + 1, CentreCol - 16, ((ScreenRows - 5) shr 1) + 1, InfoFlag15);
    ColourRect(CentreCol + 18, ((ScreenRows - 5) shr 1) + 1, CentreCol + 29, ((ScreenRows - 5) shr 1) + 1, InfoFlag15);
    UIFlag29 := EngFlag34;
    EngFlag34 := 0;
    EngFlag12 := 1;
    EngFlag13 := 1;
    EngFlag14 := 1;
    EngFlag15 := 1;
    MoveCursor(1, 2);
    WindFlag24 := 0;
    if (Arg<>0) and (Slot28[KeysFlag17].v<>0) then begin
      UpperTermEngDial('**EMSI_CHTF5D4'#13, 0);
      StartClock(6);                                                    { Mark the start of the interval. }
      FidoFlag23 := 0;
      while (ElapsedSecs(6)<2) and (FidoFlag23=0) do begin
        while (TermEngCopyData(HostFlag6)<>0) and (ElapsedSecs(6)<3) do begin
          RunTaskEnv2;
        end;
        if (pos('**EMSI_ACKA490'#13, UpperText(KeysFlag11Text)))<>0 then begin
          FidoFlag23 := 1;
          ShowErrorMessage('IEMSI chatter started in other end', 0);
        end;
      end;
      if FidoFlag23=0 then begin
        PutString(EngTotalPtr, 'Terminate full duplex chatter, please start your chatter'#13#10);
        ShowErrorMessage('No auto-chatter in other end', 0);
      end;
    end;
  end else begin
    CloseWindow;
    EngFlag34 := UIFlag29;
  end;
end;
{ Call the screen settings. }
procedure RunTermUI7(Arg: byte);
var
  Buf197: array[1..4] of byte;
  Total8: longint absolute Buf197;
  Addr2: pointer absolute Buf197;
  Val50: byte;
  Val51: byte absolute Val50;
  Val4: byte;
  Val52: byte absolute Val4;
  Val53: byte;
  Val54: byte absolute Val53;
  Buf225: array[1..3] of byte;
  Idx2: integer absolute Buf225;
  Val55: byte;
  Val56: byte absolute Val55;
  { Mark the start of the interval. }
  procedure TermUIAllocBuffer;
  begin
    if ElapsedSecs(7)>5 then begin
      if TermEngFindFile<>0 then begin
        HostFlag := 249;
      end;
      StartClock(7);
    end;
    if (Arg<>0) and (UINum3>0) and (UINum3<ElapsedSecs(6)) then begin
      HostFlag := 250;
    end;
    if HostFlag<>0 then begin
      Val56 := 1;
    end;
    if (KeyReady<>0) or (GetMouseDrv<>0) or (GetWinPick4<>0) or (GetWinPick3<>0) or (GetWinPick2<>0) or (UIAddr3View(
EngTotal)<>0) then begin
      Val56 := 1;
    end;
  end;
begin
  UIAddr := @RunWinPick6;
  Val56 := 0;
  randomize;
  if CpuPPosn<6 then begin
    Val54 := 5;
  end else begin
    if CpuPPosn<7 then begin
      Val54 := RunStrUtil(3) + 10;
    end else begin
      Val54 := ScreenRows - RunStrUtil(10);
    end;
  end;
  if Val54>50 then begin
    Val54 := 50;
  end;
  getmem(Addr2, 9100);                                                  { Allocate the work area. }
  fillchar(Addr2^, 9000, 0);
  FidoFlag23 := DialFlag5;
  DialFlag5 := 1;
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
      Val54 := 1;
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
  Val52 := 100;
  for Idx2 := 1 to 50 do begin
    PField9(Total8)^.v[Idx2] := 6;
  end;
  if SetuFlag24<>0 then begin
    StartClock(7);
    repeat
      for Val51 := 1 to Val54 do begin
        for Idx2 := (PField10(Total8)^.v[Val51]) + 1 downto PField10(Total8)^.v[Val51] do begin
          if ((PField3(Total8)^[Val51][Idx2].v)>0) and ((PField13(Total8)^.v[Val51][Idx2].v)>0) and (
(PField3(Total8)^[Val51][Idx2].v)<ScreenCols) and ((PField13(Total8)^.v[Val51][Idx2].v)<ScreenRows) then
begin
            WriteAt(PField2(Total8)^[Val51][Idx2].v, PField12(Total8)^.v[Val51][Idx2].v, '  ');
          end;
        end;
        if (PField5(Total8)^[Val51].v)>=(ScreenCols - 4) then begin
          PField19(Total8)^.v[Val51].v := 255;
        end;
        if (PField5(Total8)^[Val51].v)<=4 then begin
          PField19(Total8)^.v[Val51].v := 1;
        end;
        if (PField14(Total8)^.v[Val51].v)>=(ScreenRows - 2) then begin
          PField17(Total8)^.v[Val51].v := 255;
        end;
        if (PField14(Total8)^.v[Val51].v)<=3 then begin
          PField17(Total8)^.v[Val51].v := 1;
        end;
        for Idx2 := 30 downto 2 do begin
          PField4(Total8)^[Val51][Idx2] := PField4(Total8)^[Val51][Idx2 - 1];
        end;
        if random(10)=1 then begin
          PField17(Total8)^.v[Val51].v := RunStrUtil(3) - 1;
          PField19(Total8)^.v[Val51].v := RunStrUtil(3) - 1;
          Val52 := RunStrUtil(100) + 50;
          SetuNum5 := RunStrUtil(2);
          if PField10(Total8)^.v[Val51]<=3 then begin
            inc(PField9(Total8)^.v[Val51]);
          end else begin
            if PField10(Total8)^.v[Val51]>=29 then begin
              dec(PField9(Total8)^.v[Val51]);
            end else begin
              if SetuNum5=0 then begin
                inc(PField9(Total8)^.v[Val51]);
              end else begin
                dec(PField9(Total8)^.v[Val51]);
              end;
            end;
          end;
        end;
        PField6(Total8)^[Val51].v := (PField6(Total8)^[Val51].v) + (word(PField18(
Total8)^.v[Val51][Idx2].v));
        PField15(Total8)^.v[Val51].v := (PField15(Total8)^.v[Val51].v) + (word(PField16(
Total8)^.v[Val51][Idx2].v));
        for Idx2 := PField10(Total8)^.v[Val51] downto 1 do begin
          UserFlag51 := PField11(Total8)^.v[Val51];
          if Idx2<5 then begin
            WriteAt(PField2(Total8)^[Val51][Idx2].v, PField12(Total8)^.v[Val51][Idx2].v,
UIFlagBuffer[Idx2]);
          end else begin
            WriteAt(PField2(Total8)^[Val51][Idx2].v, PField12(Total8)^.v[Val51][Idx2].v, '∞∞');
          end;
        end;
      end;
      if TaskFlagView<=0 then begin
        WaitMillis(Val52);
      end else begin
        RunTaskEnv2;
      end;
      TermUIAllocBuffer;
    until Val56<>0;
  end else begin
    repeat
      for Idx2 := 1 to 50 do begin
        RunTaskEnv2;
      end;
      TermUIAllocBuffer;
    until Val56<>0;
  end;
  ScanInfoText;
  CloseWindow;
  DialFlag5 := FidoFlag23;
  freemem(Addr2, 9100);                                                 { Return the work area to the heap. }
  if KeyReady<>0 then begin
    LastKey := ReadKeyCode;
  end;
  if HostFlag<>0 then begin
    RunStartup3;
    halt(HostFlag);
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
  OpenWindow(2, 7, 79, 15, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, '');
  RunWindows4;
  WriteAt(2, 2, GetStrUtil13(']l"=◊@'#255'≠hùÔÙ:ëë'#21'CÑ‚’ÈQ˙ê'#27'òÆı÷·‘&¸', 2334));
  WriteAt(2, 3, GetStrUtil13('á≈◊„ _‚Îx˘#Mj“U[◊WÄ÷Í)NHÛà'#18'ΩEùì—I™‚mﬁ'#2'é1à™ôôÏ˙…H'#11'amx7‹'#1'&KßŸaCÅò«'#25'∞',
23453425));
  WriteAt(2, 4, GetStrUtil13(
'≈Á'#30'óZ⁄'#5'ÅqÁº'#18'Ωú#,∆'#21#3'O`5Ÿ'#0'´˛˙€◊'#5'Éâ∆ØÛ85*Íƒ'#13'ñwÒ%êöÃ'#18#16#28'?–¶’ì≠'#8'ê'#31, 999));
  WriteAt(2, 6, GetStrUtil14(
'w€Òï*3hÚ™§úƒZ‰xï'#19'w7í'#255#24'âSG`ìÆÎéÛ¡’="Ñ{p$ËÈ(í'#8#1'm'#255'tÙfQb'#7#21'õ°¶ŸÂrìﬂãdZx', 23194, -1161895610));
  WriteAt(29, 8, GetStrUtil14('qm†^'#14'Üßd‰'#6'Bæõ'#27'ñ', 31665, -1161951896));
  ReadKeyCode;
  CloseWindow;
end;
{ Set the screen settings. }
procedure SetTermUI;
begin
  ImpoFlag7 := 0;
  RunConfig3('Keyboards', PhonArea2, 'KBD', ImpoFlag7Text);
  if ImpoFlag7<>0 then begin
    TermUtilAssignFile4(ImpoFlag7Text);
  end;
end;
begin
  UIPosn := 0;
  UIPosn2 := 0;
  UIFlag16 := 1;
  UIFlag15 := 1;
  UIFlag14 := 0;
end.
