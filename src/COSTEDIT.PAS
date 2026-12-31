{ Cost file editor. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit CostEdit;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunCostEdit2(Arg: byte);
implementation
uses TermUtil, TermHelp, Dialogs, WinPick, KeyInput, Windows, StrUtil, OpCrt;
type
  TBlock13=record case byte of 0: (f: byte); 1: (x: array[1..13] of byte) end;
  TBlock33=record case byte of 0: (f: array[0..32] of byte); 1: (x: array[1..33] of byte) end;
  TBlock332=record case byte of 0: (f: byte); 1: (x: array[1..33] of byte) end;
  TBlock333=record case byte of 0: (f: integer); 1: (x: array[1..33] of byte) end;
  TBlock334=record case byte of 0: (f: longint); 1: (x: array[1..33] of byte) end;
  TBlock335=record case byte of 0: (f: TStr12); 1: (x: array[1..33] of byte) end;
  TBlock336=record case byte of 0: (f: TStr7); 1: (x: array[1..33] of byte) end;
  TBlock337=record case byte of 0: (f: word); 1: (x: array[1..33] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Buf2: array[1..1969] of TBlock335);
    1: (Buf3: array[1..1969] of TBlock332);
    2: (Buf4: array[1..1969] of TByteArray33);
    3: (Filler: array[1..13] of byte; Buf5: array[1..1969] of TBlock336);
    4: (Filler2: array[1..13] of byte; Buf6: array[1..1969] of TBlock332);
    5: (Filler3: array[1..13] of byte; Buf7: array[1..1969] of TBlock33);
    6: (Filler4: array[1..21] of byte; Buf8: array[1..1969] of TBlock333);
    7: (Filler5: array[1..21] of byte; Buf9: array[1..1969] of TBlock337);
    8: (Filler6: array[1..23] of byte; Buf10: array[1..1969] of TBlock333);
    9: (Filler7: array[1..23] of byte; Buf11: array[1..1969] of TBlock337);
    10: (Filler8: array[1..25] of byte; Buf12: array[1..1968] of TBlock334);
    11: (Filler9: array[1..25] of byte; Buf13: array[1..1968] of TBlock332);
    12: (Filler10: array[1..29] of byte; Buf14: array[1..1968] of TBlock334);
    13: (Filler11: array[1..29] of byte; Buf15: array[1..1968] of TBlock332) end;
  POctet=^byte;
  PString=^string;
  PDataView=^TDataView;
var
  PortBuf4Buffer: array[0..5039] of TBlock13 absolute PortBuf4;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  ConfFlag33Value: byte absolute ConfFlag33;
  InfoFlag10Value: byte absolute InfoFlag10;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoFlag169Value: byte absolute InfoFlag169;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag43Value: byte absolute UIFlag43;
  MainFlag18Value: byte absolute MainFlag18;
  ConfigCharsView: TSB absolute ConfigChars;
  DialBuf39View: file absolute DialBuf39;
  LastKeyIndex: integer absolute LastKey;
  UserNum3Index: integer absolute UserNum3;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  DialBuf39File: text absolute DialBuf39;
  LastKeyWord: word absolute LastKey;
  UserNum3Word: word absolute UserNum3;
  ConfNum7Word: word absolute ConfNum7;
  UILong4Word: word absolute UILong4;
{$F+}
{ Run cost edit. }
procedure RunCostEdit2(Arg: byte);
var Addr: pointer;
  Idx: integer;
  Idx2: integer;
  Num7: word absolute Idx2;
  Val: byte;
  Idx3: integer;
  Num8: word absolute Idx3;
  Val2: byte;
  { Fold the text to upper case. }
  function CostEditCreateFileTime: boolean;
  begin
    CostEditCreateFileTime := true;
    Val2 := 1;
    fillchar(POctet(Addr)^, 33000, 0);
    if (not TermUtilAssignFile(PString(@PortBuf4Buffer[Arg].f)^)) then
    begin
      if (ConfirmChoice('File not found, create new ?', 0, 1)<>0) then
      begin
        rewrite(DialBuf39File);
        UINum17Index := ioresult;
        if (UINum17Index=0) then
        begin
          {$I+}writeln(DialBuf39File, '%             Days:  Time-period Units/  Add'); {$I-}
          {$I+}writeln(DialBuf39File, '% Number     MTWTFSS Start-Stop  Seconds    Start'); {$I-}
          {$I+}writeln(DialBuf39File, '%ÄÄÄÄÄÄÄÄ|   |ÄÄÄÄÄ| |ÄÄÄÄÄÄÄÄÄ| |ÄÄÄÄÄÄÄÄ| |ÄÄÄÄÄÄÄÄ|'); {$I-}
          {$I+}writeln(DialBuf39File, '4362         xxxxxxx 00:00-24:00 32'); {$I-}
          {$I+}writeln(DialBuf39File, 'ALL          xxxxxxx 00:00-24:00 75'); {$I-}
          close(DialBuf39File);
          reset(DialBuf39File);
          UINum17Index := ioresult;
        end
        else
          ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
      end
      else
        CostEditCreateFileTime := false;
    end;
    if (UINum17Index=0) then
    begin
      UILong4Index := 0;
  {$I+}    while ((not eof(DialBuf39File)) and (UILong4Word<1000)) do{$I-}
      begin
        {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
        if ((FileFlag15Value<>0) and (UIFlag43Value<>37)) then
        begin
          inc(UILong4Index);
          PDataView(Addr)^.Buf2[UILong4Index].f := ReplaceChars(WordAt(FileFlag15Text, 1), [95], 32);
          PDataView(Addr)^.Buf5[UILong4Index].f := ReplaceChars(ReplaceChars(UpperString(WordAt(FileFlag15Text, 2)), [46],
  32), [88], 254);
          FileFlag16Text := TrimChars(WordAt(FileFlag15Text, 3), [58]);
          PDataView(Addr)^.Buf8[UILong4Index].f := ((StrUtilParseNumber(copy(FileFlag16Text, 1, 2)) * 60) +
  StrUtilParseNumber(copy(FileFlag16Text, 3, 2)));
          PDataView(Addr)^.Buf10[UILong4Index].f := ((StrUtilParseNumber(copy(FileFlag16Text, 6, 2)) * 60) +
  StrUtilParseNumber(copy(FileFlag16Text, 8, 2)));
          PDataView(Addr)^.Buf12[UILong4Index].f := StrUtilParseNumber(WordAt(FileFlag15Text, 4));
          PDataView(Addr)^.Buf14[UILong4Index].f := StrUtilParseNumber(WordAt(FileFlag15Text, 5));
        end;
      end;
      close(DialBuf39File);
      UINum17Index := ioresult;
      Idx3 := UILong4Index;
    end;
  end;
  { Check the file operation. }
  procedure CostEditAssignFile;
  var Temp: text;
    Temp2: file absolute Temp;
  begin
    assign(Temp, 'TERMINAT.TMP');
    rewrite(Temp);
    if (ioresult=0) then
    begin
      reset(DialBuf39File);
      if (ioresult=0) then
      begin
        InfoFlag169Value := 0;
  {$I+}      while ((not eof(DialBuf39File)) and (InfoFlag169Value=0)) do{$I-}
        begin
          {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
          if (UIFlag43Value=37) then
          begin
            {$I+}writeln(Temp, FileFlag15Text); {$I-}
          end
          else
            InfoFlag169Value := 1;
        end;
        close(DialBuf39File);
        UINum17Index := ioresult;
        for ConfNum7Word := 1 to Num8 do
        begin
          FileFlag15Text := PadRight(ReplaceChars(PString(@PDataView(Addr)^.Buf3[ConfNum7Index].f)^, [32], 95), 13)+
  ReplaceChars(ReplaceChars(PString(@PDataView(
  Addr)^.Buf6[ConfNum7Index].f)^, [32], 46), [254], 120)+' '+ZeroPad((PDataView(Addr)^.Buf9[ConfNum7Index].f div 60), 2)+
  ':'+ZeroPad((PDataView(
  Addr)^.Buf9[ConfNum7Index].f mod 60), 2)+'-'+ZeroPad((PDataView(Addr)^.Buf11[ConfNum7Index].f div 60), 2)+':'+ZeroPad((
  PDataView(
  Addr)^.Buf11[ConfNum7Index].f mod 60), 2)+' '+PadRight(LongStr(PDataView(Addr)^.Buf12[ConfNum7Index].f), 12);
          if (PDataView(Addr)^.Buf14[ConfNum7Index].f<>0) then
            FileFlag15Text := FileFlag15Text+LongStr(PDataView(Addr)^.Buf14[ConfNum7Index].f);
          {$I+}writeln(Temp, FileFlag15Text); {$I-}
        end;
        close(Temp);
        UINum17Index := ioresult;
        erase(DialBuf39View);
        rename(Temp2, PString(@PortBuf4Buffer[Arg].f)^);
        UINum17Index := ioresult;
        Val2 := 1;
      end;
    end;
  end;
  { Display the text with its screen attribute. }
  procedure DrawCostEdit(QA: integer; Idx4: integer);
  begin
    FileFlag15Text := ' '+PadRight(PString(@PDataView(Addr)^.Buf3[Idx4].f)^, 15)+PString(@PDataView(Addr)^.Buf6[Idx4].f)^+
  '  '+ZeroPad((PDataView(
  Addr)^.Buf9[Idx4].f div 60), 2)+':'+ZeroPad((PDataView(Addr)^.Buf9[Idx4].f mod 60), 2)+'-'+ZeroPad((PDataView(
  Addr)^.Buf11[Idx4].f div 60), 2)+':'+ZeroPad((PDataView(Addr)^.Buf11[Idx4].f mod 60), 2);
    if (UserNum3Index=0) then
      FileFlag15Text := FileFlag15Text+'               '+StrUtilDeleteText4(PDataView(Addr)^.Buf12[Idx4].f)
    else
      FileFlag15Text := FileFlag15Text+'  '+PadRight(LongStr(PDataView(Addr)^.Buf12[Idx4].f), 21);
    if (PDataView(Addr)^.Buf14[Idx4].f<>0) then
      FileFlag15Text := FileFlag15Text+'         '+StrUtilDeleteText4(PDataView(Addr)^.Buf14[Idx4].f);
    WriteColourAt(2, (QA + 3), ConfFlag36Value, PadRight(FileFlag15Text, 78));
  end;
  { Paint cost edit. }
  procedure PaintCostEdit;
  begin
    ColourRect(2, (Idx + 3), 79, (Idx + 3), ConfFlag39Value);
  end;
  { Process cost edit. }
  procedure ProcessCostEdit;
  begin
    if (Val>=Num8) then
    begin
      for ConfNum7Word := 1 to Num8 do
        DrawCostEdit(ConfNum7Index, ConfNum7Index);
      for ConfNum7Word := (Num8 + 1) to Val do
        ProcessWindows2(2, (ConfNum7Index + 3), 79, (ConfNum7Index + 3), ConfFlag36Value, 32);
    end
    else
    begin
      for ConfNum7Word := 1 to Val do
      begin
        if (Num8>=(longint((Idx2 - Idx)) + ConfNum7Word)) then
          DrawCostEdit(ConfNum7Index, integer((longint((Idx2 - Idx)) + ConfNum7Word)))
        else
          ProcessWindows2(2, (ConfNum7Index + 3), 79, (ConfNum7Index + 3), ConfFlag36Value, 32);
      end;
    end;
    PaintCostEdit;
  end;
  { Allow for the current screen height. }
  procedure RunCostEdit;
  begin
    if (Idx>1) then
    begin
      DrawCostEdit(Idx, Idx2);
      dec(Idx);
      dec(Idx2);
      PaintCostEdit;
    end
    else
    begin
      if (Idx2>1) then
      begin
        DrawCostEdit(Idx, Idx2);
        DispatchWindows(2, 2, 4, 79, (ScreenRowsValue - 3), 1, ConfFlag35Value);
        dec(Idx2);
        DrawCostEdit(Idx, Idx2);
        PaintCostEdit;
      end;
    end;
  end;
  { Cost editor settings and help. }
  procedure CostEditAllocBufferFile;
  begin
    if (longint(Idx2)<Num8) then
    begin
      if (Val>Idx) then
      begin
        DrawCostEdit(Idx, Idx2);
        inc(Idx);
        inc(Idx2);
        PaintCostEdit;
      end
      else
      begin
        DrawCostEdit(Idx, Idx2);
        DispatchWindows(1, 2, 4, 79, (ScreenRowsValue - 3), 1, ConfFlag35Value);
        inc(Idx2);
        DrawCostEdit(Idx, Idx2);
        PaintCostEdit;
      end;
    end;
  end;
begin
  if (maxavail<37096) then
    ShowErrorMessage('Need more memory', 1)
  else
  begin
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), ScreenRowsValue, ConfFlag33Value, ConfFlag35Value, 0, 0,
  ConfFlag34Value, '');
    DrawWindows(1, 1, 80, (ScreenRowsValue - 2), ConfFlag33Value, 3, 1);
    MainFlag18Value := ConfFlag34Value;
    WriteAt(65, 1, 'µ Cost editor Æ');
    PutCellAttr(65, 1, ConfFlag33Value);
    PutCellAttr(79, 1, ConfFlag33Value);
    WriteColourAt(2, 3, InfoFlag10Value, RepeatChar(196, 78));
    if (UserNum3Index=0) then
      FileFlag15Text := 'Costs in units/minute'
    else
      FileFlag15Text := 'Add '+LongStr(UserNum3Word)+' units every X sec';
    WriteColourAt(3, 2, ConfFlag37Value, 'Phone #   Days:MTWTFSS  Hours        '+FileFlag15Text);
    WriteAt(67, 2, 'Start units');
    WriteAt(3, (ScreenRowsValue - 1), 'Enter=Edit    Days:1234567    A Add    Ins/Del    L Reload    S Save');
    getmem(Addr, 33000);                                                { Allocate the work area. }
    Idx := 1;
    Idx2 := 1;
    Val := (ScreenRowsValue - 6);
    if CostEditCreateFileTime then
    begin
      ProcessCostEdit;
      repeat
        MoveCursor(2, (Idx + 3));
        LastKeyIndex := ReadKeyCode;
        SetHelpTopic('COSTMANA.HLP', '^hCost editor^n');
        if (LastKeyIndex<>27) then
        begin
          case LastKeyWord of
            315:
              ShowContextHelp;
            328:
              RunCostEdit;
            336:
              CostEditAllocBufferFile;
            329:
            begin
              if (Idx2>1) then
              begin
                dec(Idx2, Val);
                if (Idx2<1) then
                  Idx2 := 1;
                Idx := 1;
                ProcessCostEdit;
              end;
            end;
            337:
            begin
              if (longint(Idx2)<Num8) then
              begin
                inc(Idx2, Val);
                if (longint(Idx2)>Num8) then
                  Idx2 := Idx3;
                if (Val<Num8) then
                  Idx := Val
                else
                  Idx := Idx3;
                ProcessCostEdit;
              end;
            end;
            327:
            begin
              if (Idx2>1) then
              begin
                Idx2 := 1;
                Idx := 1;
                ProcessCostEdit;
              end;
            end;
            335:
            begin
              if (longint(Idx2)<Num8) then
              begin
                if (Val<Num8) then
                  Idx := Val
                else
                  Idx := Idx3;
                Idx2 := Idx3;
                ProcessCostEdit;
              end;
            end;
            65, 97, 338:
            begin
              if (Num8<1000) then
              begin
                Val2 := 0;
                inc(Idx3);
                if (LastKeyIndex=338) then
                begin
                  for ConfNum7Word := (Num8 - 1) downto Num7 do
                    PDataView(Addr)^.Buf4[(ConfNum7Index + 1)] := PDataView(Addr)^.Buf4[ConfNum7Index];
                  ConfNum7Index := Idx2;
                end
                else
                  ConfNum7Index := Idx3;
                if (ConfNum7Word<=1) then
                begin
                  PDataView(Addr)^.Buf3[ConfNum7Index].f := 0;
                  PDataView(Addr)^.Buf5[ConfNum7Index].f := 'þþþþþþþ';
                  PDataView(Addr)^.Buf8[ConfNum7Index].f := 0;
                  PDataView(Addr)^.Buf10[ConfNum7Index].f := 1440;
                  PDataView(Addr)^.Buf12[ConfNum7Index].f := 0;
                end
                else
                begin
                  PDataView(Addr)^.Buf2[ConfNum7Index].f := PString(@PDataView(Addr)^.Buf3[(ConfNum7Index - 1)].f)^;
                  PDataView(Addr)^.Buf5[ConfNum7Index].f := PString(@PDataView(Addr)^.Buf6[(ConfNum7Index - 1)].f)^;
                  PDataView(Addr)^.Buf8[ConfNum7Index].f := PDataView(Addr)^.Buf8[(ConfNum7Index - 1)].f;
                  PDataView(Addr)^.Buf10[ConfNum7Index].f := PDataView(Addr)^.Buf10[(ConfNum7Index - 1)].f;
                  PDataView(Addr)^.Buf12[ConfNum7Index].f := PDataView(Addr)^.Buf12[(ConfNum7Index - 1)].f;
                end;
                ProcessCostEdit;
              end
              else
                ShowErrorMessage('Maximum entries ('+LongStr(1000)+') has been reached', 1);
            end;
            339:
            begin
              if (Num8>1) then
              begin
                Val2 := 0;
                for ConfNum7Word := Num7 to Num8 do
                  PDataView(Addr)^.Buf4[ConfNum7Index] := PDataView(Addr)^.Buf4[(ConfNum7Index + 1)];
                dec(Idx3);
                if (longint(Idx2)>Num8) then
                  Idx2 := Idx3;
                if (longint(Idx)>Num8) then
                  Idx := Idx3;
                if (Idx=0) then
                  Idx := 1;
                if (Idx2=0) then
                  Idx2 := 1;
                ProcessCostEdit;
              end;
            end;
            49..55:
            begin
              Val2 := 0;
              if (PDataView(Addr)^.Buf7[Idx2].f[(LastKeyIndex - 48)]=32) then
                PDataView(Addr)^.Buf7[Idx2].f[(LastKeyIndex - 48)] := 254
              else
              begin
                if (PDataView(Addr)^.Buf7[Idx2].f[(LastKeyIndex - 48)]=254) then
                  PDataView(Addr)^.Buf7[Idx2].f[(LastKeyIndex - 48)] := 32;
              end;
              DrawCostEdit(Idx, Idx2);
              PaintCostEdit;
            end;
            13, 32:
            begin
              Val2 := 0;
              DrawCostEdit(Idx, Idx2);
              ConfNum8Index := GetTermUtil(3, (Idx + 3), 12, PDataView(Addr)^.Buf2[Idx2].f);
              PDataView(Addr)^.Buf2[Idx2].f := ReplaceChars(PString(@PDataView(Addr)^.Buf3[Idx2].f)^, [32], 95);
              if (ConfNum8Index<>27) then
              begin
                FileFlag15Text := ZeroPad((PDataView(Addr)^.Buf9[Idx2].f div 60), 2)+':'+ZeroPad((PDataView(
  Addr)^.Buf9[Idx2].f mod 60),
  2);
                ConfNum8Index := RunWinPick4(27, (Idx + 3), ConfFlag36Value, ConfFlag38Value, 5, FileFlag15Text, (
  ConfigCharsView+[58]));
                FileFlag15Text := TrimChars(FileFlag15Text, [58]);
                PDataView(Addr)^.Buf8[Idx2].f := ((StrUtilParseNumber(copy(FileFlag15Text, 1, 2)) * 60) +
  StrUtilParseNumber(copy(FileFlag15Text, 3, 2)));
              end;
              if (ConfNum8Index<>27) then
              begin
                FileFlag15Text := ZeroPad((PDataView(Addr)^.Buf11[Idx2].f div 60), 2)+':'+ZeroPad((PDataView(
  Addr)^.Buf11[Idx2].f mod 60),
  2);
                ConfNum8Index := RunWinPick4(33, (Idx + 3), ConfFlag36Value, ConfFlag38Value, 5, FileFlag15Text, (
  ConfigCharsView+[58]));
                FileFlag15Text := TrimChars(FileFlag15Text, [58]);
                PDataView(Addr)^.Buf10[Idx2].f := ((StrUtilParseNumber(copy(FileFlag15Text, 1, 2)) * 60) +
  StrUtilParseNumber(copy(FileFlag15Text, 3, 2)));
              end;
              if (UserNum3Index=0) then
              begin
                if (ConfNum8Index<>27) then
                  ConfNum8Index := DrawWinPick7(51, (Idx + 3), ConfFlag36Value, ConfFlag38Value, 10, 999999999, PDataView(
  Addr)^.Buf13[Idx2].f);
              end
              else
                ConfNum8Index := DrawWinPick6(40, (Idx + 3), ConfFlag36Value, ConfFlag38Value, 10, 999999999, PDataView(
  Addr)^.Buf13[Idx2].f);
              if (ConfNum8Index<>27) then
                ConfNum8Index := DrawWinPick7(68, (Idx + 3), ConfFlag36Value, ConfFlag38Value, 10, 999999999, PDataView(
  Addr)^.Buf15[Idx2].f);
              DrawCostEdit(Idx, Idx2);
              PaintCostEdit;
            end;
            76, 108:
            begin
              if CostEditCreateFileTime then
                ProcessCostEdit
              else
              begin
                ShowErrorMessage('Could not open file', 1);
                LastKeyWord := 65535;
              end;
            end;
            83, 115:
            begin
              CostEditAssignFile;
              ShowErrorMessage('Cost file has been saved', 1);
            end;
          end;
          if (word(LastKeyIndex)<>65535) then
            LastKeyIndex := 0;
        end;
      until ((LastKeyIndex=27) or (LastKeyIndex=301));
      if ((Val2=0) and (ConfirmChoice('Save changes', 1, 1)<>0)) then
        CostEditAssignFile;
    end
    else
      ShowErrorMessage('Could not open file', 1);
    freemem(Addr, 33000);                                               { Return the work area to the heap. }
    CloseWindow;
    LastKeyIndex := 0;
  end;
end;
end.
