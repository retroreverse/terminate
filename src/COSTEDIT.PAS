{ Cost file editor. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit CostEdit;
interface
uses TTypes;
procedure RunCostEdit2(Arg: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, Dialogs, TermUtil, TermEng, WinPick, KeyInput, Windows, StrUtil, OpCrt;
type
  TBlock0=array[1..2] of record v: byte; f: array[1..36] of byte end; PField=^TBlock0;
  TBlock02=array[1..2] of record v: TStr12; f: array[1..24] of byte end; PField2=^TBlock02;
  TBlock03=array[1..2] of TStr36; PField3=^TBlock03;
  TBlock04=array[1..2] of TByteArray37; PField4=^TBlock04;
  TBlock15=record case byte of 0: (p: array[0..20] of byte; v: array[1..2] of record v: word; f: array[1..35] of byte end)
end; PField5=^TBlock15;
  TBlock17=record case byte of 0: (p: array[0..22] of byte; v: array[1..2] of record v: word; f: array[1..35] of byte end)
end; PField6=^TBlock17;
  TBlock19=record case byte of 0: (p: array[0..24] of byte; v: array[1..2] of record v: longint; f: array[1..33] of byte
end) end; PField7=^TBlock19;
  TBlock192=record case byte of 0: (p: array[0..24] of byte; v: array[1..2] of TByteArray37) end; PField8=^TBlock192;
  TDataFields=record case byte of 0: (p: array[0..28] of byte; v: array[1..2] of record v: longint; f: array[1..33] of
  byte
end) end; PField9=^TDataFields;
  TDataFields2=record case byte of 0: (p: array[0..28] of byte; v: array[1..2] of TByteArray37) end; PField10=
  ^TDataFields2;
  TBlock21=record case byte of 0: (p: array[0..32] of byte; v: array[1..2] of record v: longint; f: array[1..33] of byte
end) end; PField11=^TBlock21;
  TBlock212=record case byte of 0: (p: array[0..32] of byte; v: array[1..2] of TByteArray37) end; PField12=^TBlock212;
  TDataFields3=record case byte of 0: (p: array[0..12] of byte; v: array[1..2] of array[0..36] of byte) end;
  PField13=^TDataFields3;
  TDataFields4=record case byte of 0: (p: array[0..12] of byte; v: array[1..2] of TStr36) end; PField14=^TDataFields4;
  TDataFields5=record case byte of 0: (p: array[0..12] of byte; v: array[1..2] of record v: TStr7; f: array[1..29] of
  byte end)
end; PField15=^TDataFields5;
var
  ConfBufView: ZSet absolute ConfBuf;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  HostBuf2Buffer: array[0..1] of TStr12 absolute HostBuf2;
  PhonStreamView: file absolute PhonStream;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
{ Run cost edit. }
procedure RunCostEdit2(Arg: byte);
var
  Buf194: array[1..4] of byte;
  Total8: longint absolute Buf194;
  Addr: pointer absolute Buf194;
  Buf195: array[1..2] of byte;
  Idx: integer absolute Buf195;
  Buf196: array[1..2] of byte;
  Idx2: integer absolute Buf196;
  Total9: longint absolute Buf196;
  Val: byte;
  Val2: byte absolute Val;
  Buf197: array[1..3] of byte;
  Num6: word absolute Buf197;
  Val3: byte;
  Val4: byte absolute Val3;
  { Fold the text to upper case. }
  function CostEditCreateFileTime: byte;
  begin
    CostEditCreateFileTime := 1;
    Val4 := 1;
    fillchar(Addr^, 37000, 0);
    if TermUtilAssignFile(HostBuf2Buffer[Arg])=0 then begin
      if ConfirmChoice('File not found, create new ?', 0, 1)<>0 then begin
        rewrite(PhonStream);
        FidoNum3 := ioresult;
        if FidoNum3=0 then begin
          {$I+}writeln(PhonStream, '%            Days/DT Time-period Units/   Add      Add'); {$I-}
          {$I+}writeln(PhonStream, '%   Number   MTWTFSS Start-Stop  seconds  Start    Connect'); {$I-}
          {$I+}writeln(PhonStream, '%----------| |-----| |---------| |------| |------| |------|'); {$I-}
          {$I+}writeln(PhonStream, '4362         xxxxxxx 00:00-24:00       32        0        0'); {$I-}
          {$I+}writeln(PhonStream, 'ALL          xxxxxxx 00:00-24:00       75        0        0'); {$I-}
          close(PhonStream);
          reset(PhonStream);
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
      {$I+}while ((byte(eof(PhonStream)))=0) and (PhonNum3<1000) do begin{$I-}
        {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
        if (ImpoFlag8<>0) and (ImpoFlag9<>37) then begin
          inc(PhonNum3);
          PField2(Total8)^[PhonNum3].v := ReplaceChars(WordAt(ImpoFlag8Text, 1), [95], 32);
          PField15(Total8)^.v[PhonNum3].v := ReplaceChars(ReplaceChars(UpperString(WordAt(ImpoFlag8Text, 2)), [46], 32),
  [88],
254);
          UIFlag41Text := TrimChars(WordAt(ImpoFlag8Text, 3), [58]);
          PField5(Total8)^.v[PhonNum3].v := ((LeadingNumber(copy(UIFlag41Text, 1, 2))) * 60) + (LeadingNumber(copy(
  UIFlag41Text, 3,
2)));
          PField6(Total8)^.v[PhonNum3].v := ((LeadingNumber(copy(UIFlag41Text, 6, 2))) * 60) + (LeadingNumber(copy(
  UIFlag41Text, 8,
2)));
          PField7(Total8)^.v[PhonNum3].v := LeadingNumber(WordAt(ImpoFlag8Text, 4));
          PField9(Total8)^.v[PhonNum3].v := LeadingNumber(WordAt(ImpoFlag8Text, 5));
          PField11(Total8)^.v[PhonNum3].v := LeadingNumber(WordAt(ImpoFlag8Text, 6));
        end;
      end;
      close(PhonStream);
      FidoNum3 := ioresult;
      Num6 := PhonNum3;
    end;
  end;
  { Check the file operation. }
  procedure CostEditAssignFile;
  var
    Buf198: array[1..256] of byte;
    Temp: file absolute Buf198;
    Temp2: text absolute Buf198;
  begin
    assign(Temp2, 'TERMINAT.TMP');
    rewrite(Temp2);
    if ioresult=0 then begin
      reset(PhonStream);
      if ioresult=0 then begin
        FidoFlag25 := 0;
        {$I+}while ((byte(eof(PhonStream)))=0) and (FidoFlag25=0) do begin{$I-}
          {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
          if ImpoFlag9=37 then begin
            {$I+}writeln(Temp2, ImpoFlag8Text); {$I-}
          end else begin
            FidoFlag25 := 1;
          end;
        end;
        close(PhonStream);
        FidoNum3 := ioresult;
        for CallNum := 1 to Num6 do begin
          ImpoFlag8Text := PadRight(ReplaceChars(PField3(Total8)^[CallNum], [32], 95), 13)+ReplaceChars(ReplaceChars(
PField14(Total8)^.v[CallNum], [32], 46), [254], 120)+' '+ZeroPad((PField5(Total8)^.v[CallNum].v) div 60, 2)+':'+
ZeroPad((PField5(Total8)^.v[CallNum].v) mod 60, 2)+'-'+ZeroPad((PField6(Total8)^.v[CallNum].v) div 60, 2)+
':'+ZeroPad((PField6(Total8)^.v[CallNum].v) mod 60, 2)+' '+NumberField(PField7(Total8)^.v[CallNum].v, 8)+' '+
NumberField(PField9(Total8)^.v[CallNum].v, 8)+' '+NumberField(PField11(Total8)^.v[CallNum].v, 8);
          {$I+}writeln(Temp2, ImpoFlag8Text); {$I-}
        end;
        close(Temp2);
        FidoNum3 := ioresult;
        erase(PhonStreamView);
        rename(Temp, HostBuf2Buffer[Arg]);
        FidoNum3 := ioresult;
        Val4 := 1;
      end;
    end;
  end;
  { Display the text with its screen attribute. }
  procedure CostEditUpdate(Num7: word; Num8: word);
  begin
    ImpoFlag8Text := ' '+PadRight(ReplaceChars(PField3(Total8)^[Num8], [32], 95), 15)+PField14(Total8)^.v[Num8]+'  '+
ZeroPad((PField5(Total8)^.v[Num8].v) div 60, 2)+':'+ZeroPad((PField5(Total8)^.v[Num8].v) mod 60, 2)+'-'+
ZeroPad((PField6(Total8)^.v[Num8].v) div 60, 2)+':'+ZeroPad((PField6(Total8)^.v[Num8].v) mod 60, 2);
    if CostNum=0 then begin
      ImpoFlag8Text := ImpoFlag8Text+'               '+StrUtilDeleteText4(PField7(Total8)^.v[Num8].v);
    end else begin
      ImpoFlag8Text := ImpoFlag8Text+'  '+PadRight(LongStr(PField7(Total8)^.v[Num8].v), 21);
    end;
    ImpoFlag8Text := ImpoFlag8Text+' '+StrUtilDeleteText4(PField9(Total8)^.v[Num8].v)+' '+StrUtilDeleteText4(PField11(
  Total8)^.v[Num8].v);
    WriteColourAt(2, Num7 + 3, SetuFlag10, PadRight(ImpoFlag8Text, 78));
  end;
  { Paint cost edit. }
  procedure PaintCostEdit;
  begin
    ColourRect(2, Idx + 3, 79, Idx + 3, ConfFlag31);
  end;
  { Process cost edit. }
  procedure ProcessCostEdit;
  begin
    if Val2>=Num6 then begin
      for CallNum := 1 to Num6 do begin
        CostEditUpdate(CallNum, CallNum);
      end;
      for CallNum := Num6 + 1 to Val2 do begin
        ProcessWindows2(2, CallNum + 3, 79, CallNum + 3, SetuFlag10, 32);
      end;
    end else begin
      for CallNum := 1 to Val2 do begin
        if Num6>=((Idx2 - Idx) + CallNum) then begin
          CostEditUpdate(CallNum, word((Idx2 - Idx) + CallNum));
        end else begin
          ProcessWindows2(2, CallNum + 3, 79, CallNum + 3, SetuFlag10, 32);
        end;
      end;
    end;
    PaintCostEdit;
  end;
  { Allow for the current screen height. }
  procedure RunCostEdit;
  begin
    if Idx>1 then begin
      CostEditUpdate(Idx, Idx2);
      dec(Idx);
      dec(Idx2);
      PaintCostEdit;
    end else begin
      if Idx2>1 then begin
        CostEditUpdate(Idx, Idx2);
        DispatchWindows(2, 2, 4, 79, ScreenRows - 3, 1, UserFlag9);
        dec(Idx2);
        CostEditUpdate(Idx, Idx2);
        PaintCostEdit;
      end;
    end;
  end;
  { Cost editor settings and help. }
  procedure CostEditAllocBufferFile;
  begin
    if Idx2<Num6 then begin
      if Val2>Idx then begin
        CostEditUpdate(Idx, Idx2);
        inc(Idx);
        inc(Idx2);
        PaintCostEdit;
      end else begin
        CostEditUpdate(Idx, Idx2);
        DispatchWindows(1, 2, 4, 79, ScreenRows - 3, 1, UserFlag9);
        inc(Idx2);
        CostEditUpdate(Idx, Idx2);
        PaintCostEdit;
      end;
    end;
  end;
begin
  if maxavail<41096 then begin
    ShowErrorMessage('Need more memory', 1);
  end else begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, ConfFlag30, UserFlag9, 0, 0, HostFlag27, '');
    DrawWindows(1, 1, 80, ScreenRows - 2, ConfFlag30, 3, 1);
    UserFlag50 := HostFlag27;
    WriteAt(65, 1, chr(HelpFlag3)+' Cost editor '+chr(HelpFlag2));
    PutCellAttr(65, 1, ConfFlag30);
    PutCellAttr(79, 1, ConfFlag30);
    WriteColourAt(2, 3, TranFlag8, RepeatChar(TranFlag, 78));
    if CostNum=0 then begin
      ImpoFlag8Text := 'Costs in units/minute';
    end else begin
      ImpoFlag8Text := 'Add '+LongStr(CostNum)+' units every X sec';
    end;
    WriteColourAt(3, 2, FileFlag14, 'Phone #   Days:MTWTFSS  Hours        '+ImpoFlag8Text);
    WriteAt(65, 2, 'Start  Connect');
    WriteAt(3, ScreenRows - 1, 'Enter=Edit    Days:1234567    A Add    Ins/Del    L Reload    S Save');
    getmem(Addr, 37000);                                                { Allocate the work area. }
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
                  for CallNum := Num6 - 1 downto Idx2 do begin
                    PField4(Total8)^[CallNum + 1] := PField4(Total8)^[CallNum];
                  end;
                  CallNum := Idx2;
                end else begin
                  CallNum := Num6;
                end;
                if CallNum<=1 then begin
                  PField(Total8)^[CallNum].v := 0;
                  PField15(Total8)^.v[CallNum].v := 'þþþþþþþ';
                  PField5(Total8)^.v[CallNum].v := 0;
                  PField6(Total8)^.v[CallNum].v := 1440;
                  PField7(Total8)^.v[CallNum].v := 0;
                end else begin
                  PField2(Total8)^[CallNum].v := PField3(Total8)^[CallNum - 1];
                  PField15(Total8)^.v[CallNum].v := PField14(Total8)^.v[CallNum - 1];
                  PField5(Total8)^.v[CallNum].v := PField5(Total8)^.v[CallNum - 1].v;
                  PField6(Total8)^.v[CallNum].v := PField6(Total8)^.v[CallNum - 1].v;
                  PField7(Total8)^.v[CallNum].v := PField7(Total8)^.v[CallNum - 1].v;
                end;
                ProcessCostEdit;
              end else begin
                ShowErrorMessage('Maximum entries ('+LongStr(1000)+') has been reached', 1);
              end;
            end;
            339: begin
              if Num6>1 then begin
                Val4 := 0;
                for CallNum := Idx2 to Num6 do begin
                  PField4(Total8)^[CallNum] := PField4(Total8)^[CallNum + 1];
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
              if (PField13(Total8)^.v[Idx2][LastKey - 48])=32 then begin
                PField13(Total8)^.v[Idx2][LastKey - 48] := 254;
              end else begin
                if (PField13(Total8)^.v[Idx2][LastKey - 48])=254 then begin
                  PField13(Total8)^.v[Idx2][LastKey - 48] := 32;
                end;
              end;
              CostEditUpdate(Idx, Idx2);
              PaintCostEdit;
            end;
            13, 32: begin
              Val4 := 0;
              CostEditUpdate(Idx, Idx2);
              SetuNum4 := GetTermEng3(3, Idx + 3, 12, PField2(Total8)^[Idx2].v);
              PField2(Total8)^[Idx2].v := ReplaceChars(PField3(Total8)^[Idx2], [32], 95);
              if SetuNum4<>27 then begin
                ImpoFlag8Text := ZeroPad((PField5(Total8)^.v[Idx2].v) div 60, 2)+':'+ZeroPad((PField5(
Total8)^.v[Idx2].v) mod 60, 2);
                SetuNum4 := RunWinPick4(27, Idx + 3, SetuFlag10, SetuFlag11, 5, ImpoFlag8Text, ConfBufView+[58]);
                ImpoFlag8Text := TrimChars(ImpoFlag8Text, [58]);
                PField5(Total8)^.v[Idx2].v := ((LeadingNumber(copy(ImpoFlag8Text, 1, 2))) * 60) + (LeadingNumber(copy(
ImpoFlag8Text, 3, 2)));
              end;
              if SetuNum4<>27 then begin
                ImpoFlag8Text := ZeroPad((PField6(Total8)^.v[Idx2].v) div 60, 2)+':'+ZeroPad((PField6(
Total8)^.v[Idx2].v) mod 60, 2);
                SetuNum4 := RunWinPick4(33, Idx + 3, SetuFlag10, SetuFlag11, 5, ImpoFlag8Text, ConfBufView+[58]);
                ImpoFlag8Text := TrimChars(ImpoFlag8Text, [58]);
                PField6(Total8)^.v[Idx2].v := ((LeadingNumber(copy(ImpoFlag8Text, 1, 2))) * 60) + (LeadingNumber(copy(
ImpoFlag8Text, 3, 2)));
              end;
              if CostNum=0 then begin
                if SetuNum4<>27 then begin
                  SetuNum4 := DrawWinPick7(51, Idx + 3, SetuFlag10, SetuFlag11, 10, 999999999, PField8(Total8)^.v[Idx2]);
                end;
              end else begin
                SetuNum4 := DrawWinPick6(40, Idx + 3, SetuFlag10, SetuFlag11, 10, 999999999, PField8(Total8)^.v[Idx2]);
              end;
              if SetuNum4<>27 then begin
                SetuNum4 := DrawWinPick7(62, Idx + 3, SetuFlag10, SetuFlag11, 8, 99999999, PField10(Total8)^.v[Idx2]);
              end;
              if SetuNum4<>27 then begin
                SetuNum4 := DrawWinPick7(71, Idx + 3, SetuFlag10, SetuFlag11, 8, 99999999, PField12(Total8)^.v[Idx2]);
              end;
              CostEditUpdate(Idx, Idx2);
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
    freemem(Addr, 37000);                                               { Return the work area to the heap. }
    CloseWindow;
    LastKey := 0;
  end;
end;
end.
