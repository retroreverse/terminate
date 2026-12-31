{ Cost file editor. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit CostEdit;
interface
uses TTypes;
procedure RunCostEdit2(Arg: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, Dialogs, TermUtil, TermEng, WinPick, KeyInput, Windows, StrUtil, OpCrt;
type
  TBlock0=array[1..2] of record v: byte; f: array[1..32] of byte end; PField=^TBlock0;
  TBlock02=array[1..2] of record v: TStr12; f: array[1..20] of byte end; PField2=^TBlock02;
  TBlock03=array[1..2] of TStr32; PField3=^TBlock03;
  TBlock04=array[1..2] of TByteArray33; PField4=^TBlock04;
  TBlock15=record case byte of 0: (p: array[0..20] of byte; v: array[1..2] of record v: word; f: array[1..31] of byte end)
end; PField5=^TBlock15;
  TBlock17=record case byte of 0: (p: array[0..22] of byte; v: array[1..2] of record v: word; f: array[1..31] of byte end)
end; PField6=^TBlock17;
  TBlock19=record case byte of 0: (p: array[0..24] of byte; v: array[1..2] of record v: longint; f: array[1..29] of byte
end) end; PField7=^TBlock19;
  TBlock192=record case byte of 0: (p: array[0..24] of byte; v: array[1..2] of TByteArray33) end; PField8=^TBlock192;
  TDataFields=record case byte of 0: (p: array[0..28] of byte; v: array[1..2] of record v: longint; f: array[1..29] of
  byte
end) end; PField9=^TDataFields;
  TDataFields2=record case byte of 0: (p: array[0..28] of byte; v: array[1..2] of TByteArray33) end; PField10=
  ^TDataFields2;
  TDataFields3=record case byte of 0: (p: array[0..12] of byte; v: array[1..2] of array[0..32] of byte) end;
  PField11=^TDataFields3;
  TDataFields4=record case byte of 0: (p: array[0..12] of byte; v: array[1..2] of TStr32) end; PField12=^TDataFields4;
  TDataFields5=record case byte of 0: (p: array[0..12] of byte; v: array[1..2] of record v: TStr7; f: array[1..25] of
  byte end)
end; PField13=^TDataFields5;
var
  ConfigCharsView: ZSet absolute ConfigChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  UserBuf11Buffer: array[0..1] of TStr12 absolute UserBuf11;
  FidoStreamView: file absolute FidoStream;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
{ Run cost edit. }
procedure RunCostEdit2(Arg: byte);
var
  Buf190: array[1..4] of byte;
  Total8: longint absolute Buf190;
  Addr: pointer absolute Buf190;
  Buf191: array[1..2] of byte;
  Idx: integer absolute Buf191;
  Buf192: array[1..2] of byte;
  Idx2: integer absolute Buf192;
  Total9: longint absolute Buf192;
  Val: byte;
  Val2: byte absolute Val;
  Buf193: array[1..3] of byte;
  Num6: word absolute Buf193;
  Val3: byte;
  Val4: byte absolute Val3;
  { Fold the text to upper case. }
  function CostEditCreateFileTime: byte;
  begin
    CostEditCreateFileTime := 1;
    Val4 := 1;
    fillchar(Addr^, 33000, 0);
    if TermUtilAssignFile(UserBuf11Buffer[Arg])=0 then begin
      if ConfirmChoice('File not found, create new ?', 0, 1)<>0 then begin
        rewrite(FidoStream);
        FidoNum3 := ioresult;
        if FidoNum3=0 then begin
          {$I+}writeln(FidoStream, '%             Days:  Time-period Units/     Add'); {$I-}
          {$I+}writeln(FidoStream, '% Number     MTWTFSS Start-Stop  Seconds    Start'); {$I-}
          {$I+}writeln(FidoStream, '%ÄÄÄÄÄÄÄÄ|   |ÄÄÄÄÄ| |ÄÄÄÄÄÄÄÄÄ| |ÄÄÄÄÄÄÄÄ| |ÄÄÄÄÄÄÄÄ|'); {$I-}
          {$I+}writeln(FidoStream, '4362         xxxxxxx 00:00-24:00 32'); {$I-}
          {$I+}writeln(FidoStream, 'ALL          xxxxxxx 00:00-24:00 75'); {$I-}
          close(FidoStream);
          reset(FidoStream);
          FidoNum3 := ioresult;
        end else begin
          ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
        end;
      end else begin
        CostEditCreateFileTime := 0;
      end;
    end;
    if FidoNum3=0 then begin
      PhonNum3 := 0;
      {$I+}while ((byte(eof(FidoStream)))=0) and (PhonNum3<1000) do begin{$I-}
        {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
        if (ImpoFlag7<>0) and (FidoFlag24<>37) then begin
          inc(PhonNum3);
          PField2(Total8)^[PhonNum3].v := ReplaceChars(WordAt(ImpoFlag7Text, 1), [95], 32);
          PField13(Total8)^.v[PhonNum3].v := ReplaceChars(ReplaceChars(UpperString(WordAt(ImpoFlag7Text, 2)), [46], 32),
  [88],
254);
          UIFlag45Text := TrimChars(WordAt(ImpoFlag7Text, 3), [58]);
          PField5(Total8)^.v[PhonNum3].v := ((LeadingNumber(copy(UIFlag45Text, 1, 2))) * 60) + (LeadingNumber(copy(
  UIFlag45Text, 3,
2)));
          PField6(Total8)^.v[PhonNum3].v := ((LeadingNumber(copy(UIFlag45Text, 6, 2))) * 60) + (LeadingNumber(copy(
  UIFlag45Text, 8,
2)));
          PField7(Total8)^.v[PhonNum3].v := LeadingNumber(WordAt(ImpoFlag7Text, 4));
          PField9(Total8)^.v[PhonNum3].v := LeadingNumber(WordAt(ImpoFlag7Text, 5));
        end;
      end;
      close(FidoStream);
      FidoNum3 := ioresult;
      Num6 := PhonNum3;
    end;
  end;
  { Check the file operation. }
  procedure CostEditAssignFile;
  var
    Buf194: array[1..256] of byte;
    Temp: file absolute Buf194;
    Temp2: text absolute Buf194;
  begin
    assign(Temp2, 'TERMINAT.TMP');
    rewrite(Temp2);
    if ioresult=0 then begin
      reset(FidoStream);
      if ioresult=0 then begin
        FidoFlag23 := 0;
        {$I+}while ((byte(eof(FidoStream)))=0) and (FidoFlag23=0) do begin{$I-}
          {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
          if FidoFlag24=37 then begin
            {$I+}writeln(Temp2, ImpoFlag7Text); {$I-}
          end else begin
            FidoFlag23 := 1;
          end;
        end;
        close(FidoStream);
        FidoNum3 := ioresult;
        for FileNum19 := 1 to Num6 do begin
          ImpoFlag7Text := PadRight(ReplaceChars(PField3(Total8)^[FileNum19], [32], 95), 13)+ReplaceChars(ReplaceChars(
PField12(Total8)^.v[FileNum19], [32], 46), [254], 120)+' '+ZeroPad((PField5(Total8)^.v[FileNum19].v) div 60, 2)+':'+
ZeroPad((PField5(Total8)^.v[FileNum19].v) mod 60, 2)+'-'+ZeroPad((PField6(Total8)^.v[FileNum19].v) div 60, 2)+
':'+ZeroPad((PField6(Total8)^.v[FileNum19].v) mod 60, 2)+' '+PadRight(LongStr(PField7(
Total8)^.v[FileNum19].v), 12);
          if (PField9(Total8)^.v[FileNum19].v)<>0 then begin
            ImpoFlag7Text := ImpoFlag7Text+LongStr(PField9(Total8)^.v[FileNum19].v);
          end;
          {$I+}writeln(Temp2, ImpoFlag7Text); {$I-}
        end;
        close(Temp2);
        FidoNum3 := ioresult;
        erase(FidoStreamView);
        rename(Temp, UserBuf11Buffer[Arg]);
        FidoNum3 := ioresult;
        Val4 := 1;
      end;
    end;
  end;
  { Display the text with its screen attribute. }
  procedure DrawCostEdit(Num7: word; Num8: word);
  begin
    ImpoFlag7Text := ' '+PadRight(ReplaceChars(PField3(Total8)^[Num8], [32], 95), 15)+PField12(Total8)^.v[Num8]+'  '+
ZeroPad((PField5(Total8)^.v[Num8].v) div 60, 2)+':'+ZeroPad((PField5(Total8)^.v[Num8].v) mod 60, 2)+'-'+
ZeroPad((PField6(Total8)^.v[Num8].v) div 60, 2)+':'+ZeroPad((PField6(Total8)^.v[Num8].v) mod 60, 2);
    if CostNum=0 then begin
      ImpoFlag7Text := ImpoFlag7Text+'               '+StrUtilDeleteText4(PField7(Total8)^.v[Num8].v);
    end else begin
      ImpoFlag7Text := ImpoFlag7Text+'  '+PadRight(LongStr(PField7(Total8)^.v[Num8].v), 21);
    end;
    if (PField9(Total8)^.v[Num8].v)<>0 then begin
      ImpoFlag7Text := ImpoFlag7Text+'         '+StrUtilDeleteText4(PField9(Total8)^.v[Num8].v);
    end;
    WriteColourAt(2, Num7 + 3, SetuFlag34, PadRight(ImpoFlag7Text, 78));
  end;
  { Paint cost edit. }
  procedure PaintCostEdit;
  begin
    ColourRect(2, Idx + 3, 79, Idx + 3, SetuFlag36);
  end;
  { Process cost edit. }
  procedure ProcessCostEdit;
  begin
    if Val2>=Num6 then begin
      for FileNum19 := 1 to Num6 do begin
        DrawCostEdit(FileNum19, FileNum19);
      end;
      for FileNum19 := Num6 + 1 to Val2 do begin
        ProcessWindows2(2, FileNum19 + 3, 79, FileNum19 + 3, SetuFlag34, 32);
      end;
    end else begin
      for FileNum19 := 1 to Val2 do begin
        if Num6>=((Idx2 - Idx) + FileNum19) then begin
          DrawCostEdit(FileNum19, word((Idx2 - Idx) + FileNum19));
        end else begin
          ProcessWindows2(2, FileNum19 + 3, 79, FileNum19 + 3, SetuFlag34, 32);
        end;
      end;
    end;
    PaintCostEdit;
  end;
  { Allow for the current screen height. }
  procedure RunCostEdit;
  begin
    if Idx>1 then begin
      DrawCostEdit(Idx, Idx2);
      dec(Idx);
      dec(Idx2);
      PaintCostEdit;
    end else begin
      if Idx2>1 then begin
        DrawCostEdit(Idx, Idx2);
        DispatchWindows(2, 2, 4, 79, ScreenRows - 3, 1, SetuFlag33);
        dec(Idx2);
        DrawCostEdit(Idx, Idx2);
        PaintCostEdit;
      end;
    end;
  end;
  { Cost editor settings and help. }
  procedure CostEditAllocBufferFile;
  begin
    if Idx2<Num6 then begin
      if Val2>Idx then begin
        DrawCostEdit(Idx, Idx2);
        inc(Idx);
        inc(Idx2);
        PaintCostEdit;
      end else begin
        DrawCostEdit(Idx, Idx2);
        DispatchWindows(1, 2, 4, 79, ScreenRows - 3, 1, SetuFlag33);
        inc(Idx2);
        DrawCostEdit(Idx, Idx2);
        PaintCostEdit;
      end;
    end;
  end;
begin
  if maxavail<37096 then begin
    ShowErrorMessage('Need more memory', 1);
  end else begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, SetuFlag31, SetuFlag33, 0, 0, SetuFlag32, '');
    DrawWindows(1, 1, 80, ScreenRows - 2, SetuFlag31, 3, 1);
    UserFlag51 := SetuFlag32;
    WriteAt(65, 1, 'µ Cost editor Æ');
    PutCellAttr(65, 1, SetuFlag31);
    PutCellAttr(79, 1, SetuFlag31);
    WriteColourAt(2, 3, InfoFlag18, RepeatChar(196, 78));
    if CostNum=0 then begin
      ImpoFlag7Text := 'Costs in units/minute';
    end else begin
      ImpoFlag7Text := 'Add '+LongStr(CostNum)+' units every X sec';
    end;
    WriteColourAt(3, 2, FileFlag16, 'Phone #   Days:MTWTFSS  Hours        '+ImpoFlag7Text);
    WriteAt(67, 2, 'Start units');
    WriteAt(3, ScreenRows - 1, 'Enter=Edit    Days:1234567    A Add    Ins/Del    L Reload    S Save');
    getmem(Addr, 33000);                                                { Allocate the work area. }
    Idx := 1;
    Idx2 := 1;
    Val2 := ScreenRows - 6;
    if CostEditCreateFileTime<>0 then begin
      ProcessCostEdit;
      repeat
        MoveCursor(2, Idx + 3);
        LastKey := ReadKeyCode;
        SetHelpTopic('COSTMANA.HLP', '^hCost editor^n');
        if LastKey<>27 then begin
          case LastKey of
            315: begin
              ShowContextHelp;
            end;
            328: begin
              RunCostEdit;
            end;
            336: begin
              CostEditAllocBufferFile;
            end;
            329: begin
              if Idx2>1 then begin
                dec(Idx2, Val2);
                if Idx2<1 then begin
                  Idx2 := 1;
                end;
                Idx := 1;
                ProcessCostEdit;
              end;
            end;
            337: begin
              if Idx2<Num6 then begin
                inc(Idx2, Val2);
                if Idx2>Num6 then begin
                  Idx2 := Num6;
                end;
                if Val2<Num6 then begin
                  Idx := Val2;
                end else begin
                  Idx := Num6;
                end;
                ProcessCostEdit;
              end;
            end;
            327: begin
              if Idx2>1 then begin
                Total9 := 65537;
                ProcessCostEdit;
              end;
            end;
            335: begin
              if Idx2<Num6 then begin
                if Val2<Num6 then begin
                  Idx := Val2;
                end else begin
                  Idx := Num6;
                end;
                Idx2 := Num6;
                ProcessCostEdit;
              end;
            end;
            65, 97, 338: begin
              if Num6<1000 then begin
                Val4 := 0;
                inc(Num6);
                if LastKey=338 then begin
                  for FileNum19 := Num6 - 1 downto Idx2 do begin
                    PField4(Total8)^[FileNum19 + 1] := PField4(Total8)^[FileNum19];
                  end;
                  FileNum19 := Idx2;
                end else begin
                  FileNum19 := Num6;
                end;
                if FileNum19<=1 then begin
                  PField(Total8)^[FileNum19].v := 0;
                  PField13(Total8)^.v[FileNum19].v := 'þþþþþþþ';
                  PField5(Total8)^.v[FileNum19].v := 0;
                  PField6(Total8)^.v[FileNum19].v := 1440;
                  PField7(Total8)^.v[FileNum19].v := 0;
                end else begin
                  PField2(Total8)^[FileNum19].v := PField3(Total8)^[FileNum19 - 1];
                  PField13(Total8)^.v[FileNum19].v := PField12(Total8)^.v[FileNum19 - 1];
                  PField5(Total8)^.v[FileNum19].v := PField5(Total8)^.v[FileNum19 - 1].v;
                  PField6(Total8)^.v[FileNum19].v := PField6(Total8)^.v[FileNum19 - 1].v;
                  PField7(Total8)^.v[FileNum19].v := PField7(Total8)^.v[FileNum19 - 1].v;
                end;
                ProcessCostEdit;
              end else begin
                ShowErrorMessage('Maximum entries ('+LongStr(1000)+') has been reached', 1);
              end;
            end;
            339: begin
              if Num6>1 then begin
                Val4 := 0;
                for FileNum19 := Idx2 to Num6 do begin
                  PField4(Total8)^[FileNum19] := PField4(Total8)^[FileNum19 + 1];
                end;
                dec(Num6);
                if Idx2>Num6 then begin
                  Idx2 := Num6;
                end;
                if Idx>Num6 then begin
                  Idx := Num6;
                end;
                if Idx=0 then begin
                  Idx := 1;
                end;
                if Idx2=0 then begin
                  Idx2 := 1;
                end;
                ProcessCostEdit;
              end;
            end;
            49..55: begin
              Val4 := 0;
              if (PField11(Total8)^.v[Idx2][LastKey - 48])=32 then begin
                PField11(Total8)^.v[Idx2][LastKey - 48] := 254;
              end else begin
                if (PField11(Total8)^.v[Idx2][LastKey - 48])=254 then begin
                  PField11(Total8)^.v[Idx2][LastKey - 48] := 32;
                end;
              end;
              DrawCostEdit(Idx, Idx2);
              PaintCostEdit;
            end;
            13, 32: begin
              Val4 := 0;
              DrawCostEdit(Idx, Idx2);
              SetuNum5 := GetTermEng3(3, Idx + 3, 12, PField2(Total8)^[Idx2].v);
              PField2(Total8)^[Idx2].v := ReplaceChars(PField3(Total8)^[Idx2], [32], 95);
              if SetuNum5<>27 then begin
                ImpoFlag7Text := ZeroPad((PField5(Total8)^.v[Idx2].v) div 60, 2)+':'+ZeroPad((PField5(
Total8)^.v[Idx2].v) mod 60, 2);
                SetuNum5 := RunWinPick4(27, Idx + 3, SetuFlag34, SetuFlag35, 5, ImpoFlag7Text, ConfigCharsView+[58]);
                ImpoFlag7Text := TrimChars(ImpoFlag7Text, [58]);
                PField5(Total8)^.v[Idx2].v := ((LeadingNumber(copy(ImpoFlag7Text, 1, 2))) * 60) + (LeadingNumber(copy(
ImpoFlag7Text, 3, 2)));
              end;
              if SetuNum5<>27 then begin
                ImpoFlag7Text := ZeroPad((PField6(Total8)^.v[Idx2].v) div 60, 2)+':'+ZeroPad((PField6(
Total8)^.v[Idx2].v) mod 60, 2);
                SetuNum5 := RunWinPick4(33, Idx + 3, SetuFlag34, SetuFlag35, 5, ImpoFlag7Text, ConfigCharsView+[58]);
                ImpoFlag7Text := TrimChars(ImpoFlag7Text, [58]);
                PField6(Total8)^.v[Idx2].v := ((LeadingNumber(copy(ImpoFlag7Text, 1, 2))) * 60) + (LeadingNumber(copy(
ImpoFlag7Text, 3, 2)));
              end;
              if CostNum=0 then begin
                if SetuNum5<>27 then begin
                  SetuNum5 := DrawWinPick7(51, Idx + 3, SetuFlag34, SetuFlag35, 10, 999999999, PField8(Total8)^.v[Idx2]);
                end;
              end else begin
                SetuNum5 := DrawWinPick6(40, Idx + 3, SetuFlag34, SetuFlag35, 10, 999999999, PField8(Total8)^.v[Idx2]);
              end;
              if SetuNum5<>27 then begin
                SetuNum5 := DrawWinPick7(68, Idx + 3, SetuFlag34, SetuFlag35, 10, 999999999, PField10(Total8)^.v[Idx2]);
              end;
              DrawCostEdit(Idx, Idx2);
              PaintCostEdit;
            end;
            76, 108: begin
              if CostEditCreateFileTime<>0 then begin
                ProcessCostEdit;
              end else begin
                ShowErrorMessage('Could not open file', 1);
                LastKey := 65535;
              end;
            end;
            83, 115: begin
              CostEditAssignFile;
              ShowErrorMessage('Cost file has been saved', 1);
            end;
          end;
          if LastKey<>65535 then begin
            LastKey := 0;
          end;
        end;
      until (LastKey=27) or (LastKey=301);
      if (Val4=0) and (ConfirmChoice('Save changes', 1, 1)<>0) then begin
        CostEditAssignFile;
      end;
    end else begin
      ShowErrorMessage('Could not open file', 1);
    end;
    freemem(Addr, 33000);                                               { Return the work area to the heap. }
    CloseWindow;
    LastKey := 0;
  end;
end;
end.
