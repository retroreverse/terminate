{ Help / manual menus. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit TermHelp;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure ShowContextHelp;
implementation
uses Dialogs, TermUtil, WinPick, KeyInput, Windows, StrUtil, OpCrt;
type
  TBlock13=record case byte of 0: (f: byte); 1: (x: array[1..13] of byte) end;
  TBlock5=record case byte of 0: (f: byte); 1: (x: array[1..5] of byte) end;
  TBlock52=record case byte of 0: (f: pointer); 1: (x: array[1..5] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Buf2: array[1..13000] of TBlock5);
    1: (Buf3: array[0..64999] of byte);
    2: (Buf4: array[0..64999] of char);
    3: (Filler: array[1..1] of byte; Buf5: array[1..12999] of TBlock52) end;
  POctet=^byte;
  PString=^string;
  PDataView=^TDataView;
var
  HelpFileNamesBuffer: array[1..615] of TBlock13 absolute HelpFileNames;
  ConfFlag8Buffer: array[0..65519] of byte absolute ConfFlag8;
  HelpTopicValue: byte absolute HelpTopic;
  WindowWorkValue: byte absolute WindowWork;
  HelpNum2Value: byte absolute HelpNum2;
  HelpFlagValue: byte absolute HelpFlag;
  ConfFlagValue: byte absolute ConfFlag;
  ConfFlag2Value: byte absolute ConfFlag2;
  ConfFlag9Value: byte absolute ConfFlag9;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  HelpFlag2Value: byte absolute HelpFlag2;
  HelpFlag3Value: byte absolute HelpFlag3;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag39Value: byte absolute ConfFlag39;
  HelpFlag4Value: byte absolute HelpFlag4;
  HelpFlag5Value: byte absolute HelpFlag5;
  HelpBuf7Value: byte absolute HelpBuf7;
  HelpBuf8Value: byte absolute HelpBuf8;
  ConfNum7Value: byte absolute ConfNum7;
  InfoFlag169Value: byte absolute InfoFlag169;
  FileFlag15Value: byte absolute FileFlag15;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag5Ch: char absolute ConfFlag5;
  ConfFlag6Ch: char absolute ConfFlag6;
  AllCharsView: TSB absolute AllChars;
  HelpNumIndex: integer absolute HelpNum;
  HelpNum2Index: integer absolute HelpNum2;
  LastKeyIndex: integer absolute LastKey;
  ConfNum2Index: integer absolute ConfNum2;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UINum17Index: integer absolute UINum17;
  DosStatus: integer absolute DosError;                           { DOS result code }
  HelpLongCount: longint absolute HelpLong;
  HelpBuf4Count: longint absolute HelpBuf4;
  HelpLong2Count: longint absolute HelpLong2;
  HelpLongPtr: pointer absolute HelpLong;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  HelpLineText: string absolute HelpLine;
  HelpTopicText: string absolute HelpTopic;
  WindowWorkText: string absolute WindowWork;
  HelpLineView: TStr79 absolute HelpLine;
  HelpFlag4Text: string absolute HelpFlag4;
  InfoBuf65Text: string absolute InfoBuf65;
  FileFlag15Text: string absolute FileFlag15;
  ProgBuf2Text: string absolute ProgBuf2;
  HelpNumWord: word absolute HelpNum;
  LastKeyWord: word absolute LastKey;
  ConfNum7Word: word absolute ConfNum7;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
{$F+}
{ Show context help. }
procedure ShowContextHelp;
var Addr: pointer;
  Temp: text;
  Idx: integer;
  Num7: word absolute Idx;
  Idx2: integer;
  Num8: word absolute Idx2;
  Val: byte absolute Idx2;
  Val2: byte;
  Temp2: TStr79;
  Temp3: string absolute Temp2;
  Val3: byte;
  Val4: byte;
  Val5: byte;
  Val6: byte;
  Val7: byte;
  Val8: byte;
  Val9: byte;
  Temp4: TStr20;
  Temp5: string absolute Temp4;
  Val10: byte absolute Temp4;
  Temp6: TStr79;
  Temp7: string absolute Temp6;
  Total: longint;
  Total2: longint;
  Buf6: array[1..26] of byte;
  Val11: byte absolute Buf6;
  Temp8: TStr25;
  Temp9: string absolute Temp8;
  Val12: byte;
  { Window for Available help files. }
  procedure RunTermHelp;
  var Temp10: TByteArray21;
    Val13: byte;
    Temp11: TStr79;
    Temp12: string absolute Temp11;
    Buf7: array[0..32759] of byte absolute Val13;
    Buf8: array[0..32759] of boolean absolute Val13;
  begin
    if ((HelpFlag4Value=0) or ((HelpFlag5Value<>92) and (HelpBuf7Value<>58))) then
      Temp11 := ProgBuf2Text+HelpFlag4Text
    else
      Temp11 := HelpFlag4Text;
    OpenWindow((CentreColValue - 30), 1, (CentreColValue + 30), 24, HelpFlag2Value, HelpFlag3Value, 3, 1, HelpFlag3Value,
  ' Available help files ');
    fillchar(Temp10, 21, 0);
    MainFlag18Value := HelpFlag2Value;
    WriteAt(21, 23, ConfFlag6Ch+' F1 Color codes '+ConfFlag5Ch);
    WriteAt(2, 1, 'Description                Helpfile       Available Size');
    MainFlag18Value := HelpFlag3Value;
    WriteAt(2, 2, 'Terminal mode');
    WriteAt(2, 3, 'Terminate configuration');
    WriteAt(2, 4, 'Screen and Colors');
    WriteAt(2, 5, 'Communications');
    WriteAt(2, 6, 'General options');
    WriteAt(2, 7, 'Toggles');
    WriteAt(2, 8, 'Modem and dialing');
    WriteAt(2, 9, 'Filenames and paths');
    WriteAt(2, 10, 'Protocols');
    WriteAt(2, 11, 'Emulations');
    WriteAt(2, 12, 'Host mode');
    WriteAt(2, 13, 'Auto login');
    WriteAt(2, 14, 'Users / IEMSI setup');
    WriteAt(2, 15, 'The Pointsystem');
    WriteAt(2, 16, 'Cost management');
    WriteAt(2, 17, 'The Phonebook');
    WriteAt(2, 18, 'File tagging and tagmenu');
    WriteAt(2, 19, 'The Filemanager');
    WriteAt(2, 20, 'CD audio player');
    WriteAt(2, 21, 'End of manual / Credits');
    WriteAt(2, 22, 'View compiled manual');
    ConfNum8Index := 0;
    for ConfNum7Index := 1 to 21 do
    begin
      WriteAt(29, (ConfNum7Index + 1), PString(@HelpFileNamesBuffer[ConfNum7Index].f)^);
      findfirst(Temp12+PString(@HelpFileNamesBuffer[ConfNum7Index].f)^, 32, SearchRec(ConfBuf11View));
      WriteAt(44, (ConfNum7Index + 1), YesNo(byte((DosStatus=0))));
      Buf8[ConfNum7Index] := (DosStatus=0);
      if (DosStatus=0) then
      begin
        inc(ConfNum8Index);
        WriteAt(54, (ConfNum7Index + 1), NumberField((HelpLong2Count div 1024), 3)+'k');
      end;
    end;
    if (ConfNum8Index=0) then
    begin
      ShowErrorMessage('No help files available in '+Temp12, 1);
      ReadKeyCode;
      LastKeyIndex := 0;
    end
    else
    begin
      Val13 := 1;
      while ((Val13<21) and ((PString(@HelpFileNamesBuffer[Val13].f)^<>HelpLineText) and (Buf7[Val13]<>0))) do
        inc(Val13);
      if (Val13=21) then
        Val13 := 1;
      repeat
        ConfFlagValue := 0;
        for ConfNum7Index := 1 to 21 do
          ConfFlag8Buffer[ConfNum7Index] := Buf7[ConfNum7Index];
        ConfFlag2Value := 1;
        ConfNum2Index := 315;
        LastKeyIndex := PickItem(2, 21, Val13, ConfFlag39Value, 29, 40, 2);
        if (LastKeyIndex=315) then
        begin
          OpenWindow((CentreColValue - 17), 5, (CentreColValue + 17), 15, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Color codes in helpfiles ');
          WriteAt(2, 2, '^n   Normal text color');
          ColourRect(7, 2, 32, 2, ConfFlag35Value);
          WriteAt(2, 3, '^h   Highlighted text color');
          ColourRect(7, 3, 32, 3, ConfFlag36Value);
          WriteAt(2, 4, '^b   Bold text color');
          ColourRect(7, 4, 32, 4, ConfFlag37Value);
          WriteAt(2, 5, '^r   Menu bar color');
          ColourRect(7, 5, 32, 5, ConfFlag39Value);
          WriteAt(2, 6, '^m   Menu color');
          ColourRect(7, 6, 32, 6, ConfFlag33Value);
          WriteAt(2, 7, '^t   Menu head color');
          ColourRect(7, 7, 32, 7, ConfFlag34Value);
          WriteAt(2, 8, '^f   Toggle flash/blink');
          ColourRect(7, 8, 32, 8, (ConfFlag35Value or 128));
          ReadKeyCode;
          CloseWindow;
          LastKeyIndex := 0;
        end
        else
        begin
          if (LastKeyIndex<>27) then
          begin
            if (Val13=21) then
            begin
              ReportDialogsList(Temp12+PString(@HelpFileNamesBuffer[Val13].f)^);
              LastKeyIndex := 0;
            end
            else
            begin
              SetHelpTopic(PString(@HelpFileNamesBuffer[Val13].f)^, '');
              LastKeyIndex := 76;
            end;
          end;
        end;
      until (((Val13<>21) or (LastKeyIndex=27)) and (LastKeyIndex<>0));
      if (LastKeyIndex<>76) then
        LastKeyIndex := 0;
    end;
    CloseWindow;
  end;
  { Allow for the current screen height. }
  procedure DrawTermHelp;
  var Idx3: integer;
    Idx4: integer;
  begin
    ColourRect(1, HelpNum2Value, 78, HelpNum2Value, ConfFlag39Value);
    MoveCursor(1, HelpNum2Value);
    MainFlag18Value := ConfFlag33Value;
    ProcessWindows(79, 2, 79, (Idx2 - 1), 177);
    Idx3 := (Idx2 - 2);
    if ((Idx div 10)<>0) then
      Idx4 := ((((HelpNumIndex * 10) div (Idx div 10)) * Idx3) div 100)
    else
      Idx4 := 1;
    if ((Idx3 - 1)<Idx4) then
      Idx4 := (Idx3 - 1);
    PutCellChar(79, (Idx4 + 2), 254);
    WriteColourAt(49, (ScreenRowsValue - 1), ConfFlag34Value, NumberField(HelpNumIndex, 3));
  end;
  { Display the text with its screen attribute. }
  procedure DrawTermHelp2(QA: integer; Val14: integer);
  var Val15: byte;
    Val16: byte;
    Val17: byte;
    Val18: byte;
    bQA: byte absolute QA;
  begin
    Val2 := PDataView(Addr)^.Buf2[Val14].f;
    Val15 := pos('^', PString(PDataView(Addr)^.Buf5[Val14].f)^);
    if ((Val15=0) or ((Val15<>0) and (not (PDataView(PDataView(Addr)^.Buf5[Val14].f)^.Buf3[(Val15 + 1)] in [98, 102, 104,
  109..110, 114, 116]))))
  then
      WriteColourAt(1, bQA, Val2, PadRight(copy(PString(PDataView(Addr)^.Buf5[Val14].f)^, 1, 78), 78))
    else
    begin
      Val16 := 0;
      Val17 := 0;
      Val18 := POctet(PDataView(Addr)^.Buf5[Val14].f)^;
      while ((Val16<Val18) and (Val17<78)) do
      begin
        inc(Val16);
        if ((PDataView(PDataView(Addr)^.Buf5[Val14].f)^.Buf3[Val16]=94) and (PDataView(PDataView(
  Addr)^.Buf5[Val14].f)^.Buf3[(Val16 + 1)] in [98, 102, 104,
  109..110, 114, 116])) then
        begin
          case PDataView(PDataView(Addr)^.Buf5[Val14].f)^.Buf3[(Val16 + 1)] of
            110:
              Val2 := ConfFlag35Value;
            109:
              Val2 := ConfFlag33Value;
            104:
              Val2 := ConfFlag36Value;
            98:
              Val2 := ConfFlag37Value;
            116:
              Val2 := ConfFlag34Value;
            114:
              Val2 := ConfFlag39Value;
            102:
              Val2 := (Val2 xor 128);
          end;
          inc(Val16);
        end
        else
        begin
          inc(Val17);
          WriteColourAt(Val17, bQA, Val2, PDataView(PDataView(Addr)^.Buf5[Val14].f)^.Buf4[Val16]);
        end;
      end;
      WriteColourAt((Val17 + 1), bQA, ConfFlag35Value, RepeatChar(32, (78 - Val17)));
    end;
  end;
  { Process term help. }
  procedure ProcessTermHelp(Val14: byte);
  begin
    if (Idx<=Idx2) then
    begin
      for ConfNum7Word := 1 to Num7 do
        DrawTermHelp2(ConfNum7Index, ConfNum7Index);
      for ConfNum7Word := (Num7 + 1) to Num8 do
        ProcessWindows2(1, ConfNum7Value, 79, ConfNum7Value, 3, 32);
    end
    else
    begin
      for ConfNum7Word := 1 to Num8 do
      begin
        if (Idx>=(longint((HelpNumIndex - HelpNum2Index)) + ConfNum7Word)) then
          DrawTermHelp2(ConfNum7Index, integer((longint((HelpNumIndex - HelpNum2Index)) + ConfNum7Word)))
        else
          ProcessWindows2(1, ConfNum7Value, 79, ConfNum7Value, 3, 32);
      end;
    end;
    if (Val14<>0) then
      DrawTermHelp;
  end;
  { Allow for the current screen height. }
  procedure RunTermHelp2;
  var padL: array[1..2] of byte;
  begin
    if (HelpNum2Index>1) then
    begin
      DrawTermHelp2(HelpNum2Index, HelpNumIndex);
      dec(HelpNum2Index);
      dec(HelpNumIndex);
      DrawTermHelp;
    end
    else
    begin
      if (HelpNumIndex>1) then
      begin
        DrawTermHelp2(HelpNum2Index, HelpNumIndex);
        DispatchWindows(2, 1, 1, 78, (ScreenRowsValue - 2), 1, ConfFlag35Value);
        dec(HelpNumIndex);
        DrawTermHelp2(HelpNum2Index, HelpNumIndex);
        DrawTermHelp;
      end;
    end;
  end;
  { Allow for the current screen height. }
  procedure RunTermHelp3;
  var padL: array[1..2] of byte;
  begin
    if (HelpNumIndex<Idx) then
    begin
      if (HelpNum2Index<Idx2) then
      begin
        DrawTermHelp2(HelpNum2Index, HelpNumIndex);
        inc(HelpNum2Index);
        inc(HelpNumIndex);
        DrawTermHelp;
      end
      else
      begin
        DrawTermHelp2(HelpNum2Index, HelpNumIndex);
        DispatchWindows(1, 1, 1, 78, (ScreenRowsValue - 2), 1, ConfFlag35Value);
        inc(HelpNumIndex);
        DrawTermHelp2(HelpNum2Index, HelpNumIndex);
        DrawTermHelp;
      end;
    end;
  end;
  { Return the work area to the heap. }
  procedure TermHelpFreeBuffer;
  var Num9: word;
    Idx3: integer absolute Num9;
  begin
    for Num9 := 1 to Num7 do
      freemem(PDataView(Addr)^.Buf5[Idx3].f, (POctet(PDataView(Addr)^.Buf5[Idx3].f)^ + 1));
    Idx := 0;
  end;
  { Start the directory search. }
  function TermHelpAllocBufferMemory: boolean;
  var Temp13: string;
    Val19: byte absolute Temp13;
  begin
    TermHelpAllocBufferMemory := false;
    Idx := 0;
    if ((HelpFlag4Value=0) or ((HelpFlag5Value<>92) and (HelpBuf7Value<>58))) then
      Temp2 := ProgBuf2Text+HelpFlag4Text+HelpLineText
    else
      Temp2 := HelpFlag4Text+HelpLineText;
    findfirst(Temp3, 32, SearchRec(ConfBuf11View));
    if (DosStatus<>0) then
      Temp2 := ProgBuf2Text+HelpLineText;
    assign(Temp, Temp3);
    settextbuf(Temp, HelpBuf8Value, 4096);
    reset(Temp);
    if (ioresult=0) then
    begin
      Val2 := ConfFlag35Value;
      ShowTermUtil('Loading helpfile');
      while ((not eof(Temp)) and ((Idx<1000) and (maxavail>10000))) do
      begin
        inc(Idx);
        readln(Temp, Temp13);
        getmem(PDataView(Addr)^.Buf5[Idx].f, (Val19 + 1));
        PString(PDataView(Addr)^.Buf5[Idx].f)^ := Temp13;
        ConfNum7Index := pos(#12, PString(PDataView(Addr)^.Buf5[Idx].f)^);
        if (ConfNum7Index<>0) then
          delete(PString(PDataView(Addr)^.Buf5[Idx].f)^, ConfNum7Index, 1);
        PDataView(Addr)^.Buf2[Idx].f := Val2;
        if (pos('^', PString(PDataView(Addr)^.Buf5[Idx].f)^)<>0) then
        begin
          Val3 := GetStrUtil12('^h', PString(PDataView(Addr)^.Buf5[Idx].f)^);
          Val4 := GetStrUtil12('^n', PString(PDataView(Addr)^.Buf5[Idx].f)^);
          Val5 := GetStrUtil12('^b', PString(PDataView(Addr)^.Buf5[Idx].f)^);
          Val6 := GetStrUtil12('^t', PString(PDataView(Addr)^.Buf5[Idx].f)^);
          Val7 := GetStrUtil12('^m', PString(PDataView(Addr)^.Buf5[Idx].f)^);
          Val8 := GetStrUtil12('^r', PString(PDataView(Addr)^.Buf5[Idx].f)^);
          Val9 := GetStrUtil12('^f', PString(PDataView(Addr)^.Buf5[Idx].f)^);
          if ((Val3>Val5) and ((Val3>Val4) and ((Val3>Val6) and ((Val3>Val7) and ((Val3>Val8) and (
  Val3>Val9)))))) then
            Val2 := ConfFlag36Value
          else
          begin
            if ((Val5>Val3) and ((Val5>Val4) and ((Val5>Val6) and ((Val5>Val7) and ((Val5>Val8) and (
  Val5>Val9)))))) then
              Val2 := ConfFlag37Value
            else
            begin
              if ((Val4>Val3) and ((Val4>Val5) and ((Val4>Val6) and ((Val4>Val7) and ((Val4>Val8) and (
  Val4>Val9)))))) then
                Val2 := ConfFlag35Value
              else
              begin
                if ((Val6>Val3) and ((Val6>Val5) and ((Val6>Val4) and ((Val6>Val7) and ((Val6>Val8) and (
  Val6>Val9)))))) then
                  Val2 := ConfFlag34Value
                else
                begin
                  if ((Val7>Val3) and ((Val7>Val5) and ((Val7>Val6) and ((Val7>Val4) and ((Val7>Val8) and (
  Val7>Val9)))))) then
                    Val2 := ConfFlag33Value
                  else
                  begin
                    if ((Val8>Val3) and ((Val8>Val5) and ((Val8>Val6) and ((Val8>Val4) and ((Val8>Val7) and (
  Val8>Val9)))))) then
                      Val2 := ConfFlag39Value
                    else
                    begin
                      if ((Val9>Val3) and ((Val9>Val5) and ((Val9>Val6) and ((Val9>Val4) and ((Val9>Val7) and
  (Val9>Val8)))))) then
                        Val2 := (Val2 xor 128);
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
      CloseWindow;
      if (maxavail<=10000) then
        ShowErrorMessage('Not enough memory, entire help not loaded', 1)
      else
      begin
        if (not eof(Temp)) then
          ShowErrorMessage('Help file to big, max '+LongStr(1000)+' lines', 1);
      end;
      close(Temp);
      UINum17Index := ioresult;
      if (Idx=0) then
        ShowErrorMessage('Empty helpfile : '+HelpLineText, 1)
      else
        TermHelpAllocBufferMemory := true;
    end
    else
      ShowErrorMessage('Could not open helpfile : '+HelpLineText, 1);
  end;
  { Fold the text to upper case. }
  function UpperTermHelp: boolean;
  begin
    UpperTermHelp := false;
    Temp4 := UpperString(Temp5);
    inc(HelpNumIndex);
    if (HelpNumIndex>Idx) then
      HelpNumIndex := Idx;
    InfoFlag169Value := 0;
    if (Val10<>0) then
    begin
      for ConfNum7Word := HelpNumWord to Num7 do
      begin
        if (pos(Temp5, UpperString(PString(PDataView(Addr)^.Buf5[ConfNum7Index].f)^))<>0) then
        begin
          HelpNumIndex := ConfNum7Index;
          ConfNum7Index := Idx;
          InfoFlag169Value := 1;
        end;
      end;
    end;
    if (WindowWorkValue<>0) then
    begin
      for ConfNum7Word := (HelpNumWord + 1) to Num7 do
      begin
        if (pos(WindowWorkText, UpperString(PString(PDataView(Addr)^.Buf5[ConfNum7Index].f)^))<>0) then
        begin
          HelpNumIndex := ConfNum7Index;
          ConfNum7Index := Idx;
          InfoFlag169Value := 1;
        end;
      end;
    end;
    if (InfoFlag169Value<>0) then
    begin
      UpperTermHelp := true;
      if (Idx<=Idx2) then
        HelpNum2Index := HelpNumIndex
      else
      begin
        if ((Idx - HelpNumIndex)>=Idx2) then
          HelpNum2Index := 1
        else
          HelpNum2Index := (Idx2 - (Idx - HelpNumIndex));
      end;
      ProcessTermHelp(1);
    end
    else
      dec(HelpNumIndex);
  end;
  { Allocate the work area. }
  procedure TermHelpAllocBufferMemory2;
  begin
    if (memavail<9096) then
      ShowErrorMessage('Not enough memory for help', 1)
    else
    begin
      getmem(Addr, 5000);
      if TermHelpAllocBufferMemory then
      begin
        Idx2 := (ScreenRowsValue - 2);
        OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), ScreenRowsValue, ConfFlag33Value, ConfFlag35Value, 3,
  0, ConfFlag34Value, '');
        DrawTermHelp;
        MainFlag18Value := ConfFlag33Value;
        Val2 := ConfFlag35Value;
        PutCellChar(79, 1, 30);
        PutCellChar(79, Val, 31);
        FileFlag15Text := 'µ '+HelpLineText+' Æ';
        WriteAt((79 - FileFlag15Value), (ScreenRowsValue - 1), FileFlag15Text);
        WriteAt(2, (ScreenRowsValue - 1), 'µ F Find keyword  E Edit  F1,L Load other Æ');
        WriteAt(47, (ScreenRowsValue - 1), 'µ     Æ');
        ColourRect(3, (ScreenRowsValue - 1), 43, (ScreenRowsValue - 1), ConfFlag34Value);
        ColourRect(48, (ScreenRowsValue - 1), 52, (ScreenRowsValue - 1), ConfFlag34Value);
        ColourRect((80 - FileFlag15Value), (ScreenRowsValue - 1), 77, (ScreenRowsValue - 1), ConfFlag34Value);
        RunWindows4;
        if ((HelpTopicValue<>0) or (WindowWorkValue<>0)) then
        begin
          HelpNumIndex := 1;
          HelpNum2Index := 1;
          Temp4 := HelpTopicText;
          if (not UpperTermHelp) then
          begin
            HelpNumIndex := 1;
            HelpNum2Index := 1;
            ProcessTermHelp(1);
            if (HelpTopicValue<>0) then
              ShowErrorMessage('Could not find keyword: '+HelpTopicText, 1);
          end;
        end
        else
        begin
          ProcessTermHelp(0);
          if ((HelpNumIndex=1) and (HelpNum2Index=1)) then
          begin
            inc(HelpNumIndex, (Idx2 - 1));
            if (HelpNumIndex>Idx) then
              HelpNumIndex := Idx;
            if (Idx2<Idx) then
              HelpNum2Index := Idx2
            else
              HelpNum2Index := Idx;
          end;
          DrawTermHelp;
        end;
        Val10 := 0;
        repeat
          LastKeyWord := GetWinPick10(ReadKeyCode);
          case LastKeyIndex of
            76, 315:
              RunTermHelp;
            328:
              RunTermHelp2;
            336:
              RunTermHelp3;
            329:
            begin
              if (HelpNumIndex>1) then
              begin
                dec(HelpNumIndex, Idx2);
                if (HelpNumIndex<1) then
                  HelpNumIndex := 1;
                HelpNum2Index := 1;
                ProcessTermHelp(1);
              end;
            end;
            337:
            begin
              if (HelpNumIndex<Idx) then
              begin
                inc(HelpNumIndex, Idx2);
                if (HelpNumIndex>Idx) then
                  HelpNumIndex := Idx;
                if (Idx2<Idx) then
                  HelpNum2Index := Idx2
                else
                  HelpNum2Index := Idx;
                ProcessTermHelp(1);
              end;
            end;
            327:
            begin
              if (HelpNumIndex>1) then
              begin
                HelpNumIndex := 1;
                HelpNum2Index := 1;
                ProcessTermHelp(1);
              end;
            end;
            335:
            begin
              if (HelpNumIndex<Idx) then
              begin
                if (Idx2<Idx) then
                  HelpNum2Index := Idx2
                else
                  HelpNum2Index := Idx;
                HelpNumIndex := Idx;
                ProcessTermHelp(1);
              end;
            end;
            70, 102:
            begin
              HelpFlagValue := 1;
              FileFlag15Text := Temp5;
              ConfNum8Index := ShowTermUtil2(FileFlag15Value, 'Forward search, Enter keyword to find', 39, AllCharsView);
              Temp4 := copy(FileFlag15Text, 1, 20);
              HelpFlagValue := 0;
              WindowWorkValue := 0;
              if ((ConfNum8Index<>27) and (word(ConfNum8Index)<>65535)) then
                UpperTermHelp;
            end;
          end;
        until ((LastKeyIndex=27) or ((LastKeyIndex=13) or ((LastKeyIndex=32) or ((LastKeyIndex=69) or ((LastKeyIndex=76)
  or (LastKeyIndex=301))))));
        CloseWindow;
        TermHelpFreeBuffer;
      end
      else
        RunTermHelp;
      freemem(Addr, 5000);                                              { Return the work area to the heap. }
    end;
  end;
begin
  Temp6 := HelpLineText;
  Total := HelpBuf4Count;
  HelpBuf4Ptr := @RunWinPick2;
  Total2 := HelpLongCount;
  HelpLongPtr := @GetWinPick;
  move(ConfFlag9Value, Val11, 25);
  repeat
    TermHelpAllocBufferMemory2;
    if (LastKeyIndex=69) then
    begin
      Temp8 := TrimRight(' '+InfoBuf65Text);
      Val12 := pos('@LINE', UpperString(Temp9));
      if (Val12<>0) then
      begin
        delete(Temp9, Val12, 5);
        if (HelpNumIndex<>0) then
          insert(LongStr(HelpNumIndex), Temp8, Val12);
      end;
      ReportDialogsEditor(Temp3+Temp9);
      LastKeyIndex := 69;
    end
    else
    begin
      if (LastKeyIndex=76) then
        LastKeyIndex := 69;
    end;
  until (LastKeyIndex<>69);
  LastKeyIndex := 0;
  HelpBuf4Count := Total;
  HelpLongCount := Total2;
  HelpLineView := Temp7;
  move(Val11, ConfFlag9Value, 25);
end;
end.
