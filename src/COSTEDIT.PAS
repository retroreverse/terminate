{ Cost file editor. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit CostEdit;
interface
uses Imports;
procedure CostEditWriteTime(var Arg);
procedure CostEditUpdateCostEdit19(Arg: byte);
implementation

{ Write "% New costfile created" and other text. }
procedure CostEditWriteTime(var Arg);
var
  Value: byte;

begin
  rewrite(text(Arg));                                                 { Start a new file. }
  NodeArea8 := ioresult;
  if NodeArea8=0 then begin
    {$I+}writeln(text(Arg), chr(37)); {$I-}
    {$I+}writeln(text(Arg), '% New costfile created '+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2); {$I-}
    {$I+}writeln(text(Arg), chr(37)); {$I-}
    {$I+}writeln(text(Arg), '% Keywords:'); {$I-}
    {$I+}writeln(text(Arg), chr(37)); {$I-}
    for Value := 1 to 10 do begin
      {$I+}writeln(text(Arg), '% '+DialerGetConnect(Value)); {$I-}
    end;
    {$I+}writeln(text(Arg), chr(37)); {$I-}
    {$I+}writeln(text(Arg), '%             Days/DT Time-period Units/'); {$I-}
    {$I+}writeln(text(Arg), '%   Number    MTWTFSS Start-Stop  seconds'); {$I-}
    {$I+}writeln(text(Arg), '%-----------| |-----| |---------| |------|'); {$I-}
    {$I+}writeln(text(Arg), '4362          xxxxxxx 00:00-24:00       32'); {$I-}
    {$I+}writeln(text(Arg), 'ALL           xxxxxxx 00:00-24:00       75'); {$I-}
    close(text(Arg));                                                 { Release the file handle. }
    NodeArea8 := ioresult;
  end else begin
    TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea8), 1);
  end;
end;


{ Write "Comment line" and other text. }
procedure CostEditUpdateCostEdit19(Arg: byte);
var
  Addr: pointer;  { addr }
  Total: longint;  { total }
  Num: word;
  Num2: word;
  Temp: TStr7;  { temp }
  Temp2: TStr13;  { temp2 }
  Total2: longint;  { total2 }
  Num3: word;
  Num4: word;
  Temp3: TStr7;  { temp3 }
  Temp4: TStr13;  { temp4 }
  Total3: longint;  { total3 }
  Value2: byte;
  Temp5: TByteArray1;  { temp5 }
  Num5: word;
  Value3: byte;
  Temp6: TFields11 absolute Total3;
  Idx: integer absolute Total3;
  Temp7: TFields12 absolute Temp3;
  Temp8: TByteArray8 absolute Temp3;
  Value4: byte absolute Temp4;

  { Call TStr13 and TFields. }
  procedure CostEditUpdateCostEdit14(Arg18: string; var Arg19);

  begin
    TStr13(Arg19) := ReplaceChars(WordAt(Arg18, 1), [95], 32);
    TFields(Arg19).f := ReplaceChars(ReplaceChars(UpdateApmiApmo4(WordAt(Arg18, 2)), [46], 32), [88], 120);
    ImpoArea3 := TrimChars(WordAt(Arg18, 3), [58]);
    { Extract the required part of the string. }
    TFields2(Arg19).f := LeadingNumber(copy(ImpoArea3, 1, 2))*60+LeadingNumber(copy(ImpoArea3, 3, 2));
    TFields3(Arg19).f := LeadingNumber(copy(ImpoArea3, 6, 2))*60+LeadingNumber(copy(ImpoArea3, 8, 2));
    TFields4(Arg19).f := LeadingNumber(WordAt(Arg18, 4));
  end;


  { Call ZeroPad. }
  procedure CostEditUpdateCostEdit15(var Arg20: openstring);

  begin
    with PView(@Temp4)^ do begin
      Arg20 := PadRight(ReplaceChars(FieldText, [32], 95), 13)+' '+ReplaceChars(ReplaceChars(FieldText2, [32], 46), [254],
  120)+' '+
    ZeroPad(FieldWord div 60, 2)+':'+ZeroPad(FieldWord mod 60, 2)+'-'+ZeroPad(FieldWord2 div 60, 2)+':'+ZeroPad(
    FieldWord2 mod 60, 2)+' '+NumberField(FieldCount, 8);
    end;
  end;


  { Call PFields7. }
  procedure CostEditUpdateCostEdit16;
  var
    Temp9: boolean;  { LeadingNumber result }
    Temp10: TByteArray1;  { temp10 }
    Num6: word;

  begin
    Temp9 := PbSeArea377<>0;
    for Num6 := 1 to Num5 do begin
      if UpdateApmiApmo4(WordAt(PItems(Addr)^[Num6].a, 1))='@PAYBYPERIOD' then begin
        Temp9 := LeadingNumber(WordAt(PItems(Addr)^[Num6].a, 2))<>0;
      end;
      PFields7(Addr)^.f[Num6].a := Temp9;
    end;
  end;


  { Associate a path with Temp12. }
  function CostEditOpenReset: boolean;
  var
    Temp11: TByteArray257;  { argument to CostEditWriteTime }
    Temp12: text absolute Temp11;  { file used by CostEditOpenReset }

  begin
    CostEditOpenReset := false;
    Value3 := 1;
    fillchar(PByte(Addr)^, 63200, 0);                                 { Initialise the work area. }
    assign(Temp12, SetuArea94+CnstArea82View[Arg]);
    reset(Temp12);
    NodeArea8 := ioresult;
    if NodeArea8<>0 then begin
      if ConfirmChoice('File not found, create new ?', 0, 1) then begin
        CostEditWriteTime(Temp11);
        reset(Temp12);
        NodeArea8 := ioresult;
      end else begin
        exit;
      end;
    end;
    if NodeArea8=0 then begin
      Num5 := 0;
      {$I+}while not eof(Temp12) and (Num5<800) do begin{$I-}
        {$I+}readln(Temp12, PbFiArea2); {$I-}
        if (PbFiArea2Ch<>#0) and (HostArea11='@') then begin
          PbFiArea2 := TrimLeft(PadRight(WordAt(PbFiArea2, 1), 13)+' '+TrimLeft(SkipWord(PbFiArea2, 1)));
        end;
        inc(Num5);
        PItems(Addr)^[Num5].a := copy(PbFiArea2, 1, 78);              { Extract the required part of the string. }
      end;
      close(Temp12);
      NodeArea8 := ioresult;
      CostEditOpenReset := true;
    end;
    CostEditUpdateCostEdit16;
  end;


  { Associate a path with Temp15. }
  procedure CostEditSetClose;
  var
    Temp13: TByteArray256;  { temp13 }
    Temp14: TByteArray256;  { temp14 }
    Temp15: text absolute Temp13;  { file used by CostEditSetClose }
    Temp16: text absolute Temp14;  { file used by CostEditSetClose }
    Temp17: TFields10 absolute Temp14;
    Temp18: TFields10 absolute Temp13;

  begin
    assign(Temp15, SetuArea94+'TERMINAT.TMP');                        { Associate the file with its DOS name. }
    rewrite(Temp15);
    if ioresult=0 then begin
      assign(Temp16, SetuArea94+CnstArea82View[Arg]);
      for CallArea4 := 1 to Num5 do begin
        if (PItems3(Addr)^[CallArea4].a<>0) and not (PFields9(Addr)^.f[CallArea4].a in [37, 59, 64]) then begin
          CostEditUpdateCostEdit14(PItems(Addr)^[CallArea4].a, Temp4);
          CostEditUpdateCostEdit15(PItems(Addr)^[CallArea4].a);
        end;
        {$I+}writeln(Temp15, PItems(Addr)^[CallArea4].a); {$I-}
      end;
      close(Temp15);                                                  { Release the file handle. }
      NodeArea8 := ioresult;
      erase(Temp17);
      rename(Temp18, SetuArea94+CnstArea82View[Arg]);
      NodeArea8 := ioresult;
      Value3 := 1;
    end;
  end;


  { Update PbFiArea2, Temp19, UserArea76 and call DialerGetConnect. }
  procedure CostEditUpdateCostEdit17(Arg20: word; Arg19: word);
  var
    Temp9: TByteArray1;  { temp9 }
    Temp19: TStr80;  { WordAt result }

  begin
    if (PItems3(Addr)^[Arg19].a=0) or (PFields9(Addr)^.f[Arg19].a in [37, 59, 64]) then begin
      PbFiArea2 := PItems(Addr)^[Arg19].a;
      if (PbFiArea2Ch<>#0) and (HostArea11='@') then begin
        Temp19 := WordAt(UpdateApmiApmo4(PbFiArea2), 1);
        if (Temp19=DialerGetConnect(2)) or ((Temp19=DialerGetConnect(3)) or ((Temp19=DialerGetConnect(4)) or (Temp19=
  DialerGetConnect(5)))) then begin
          PbFiArea2 := PadRight(Temp19, 13)+' '+StrUtilDeleteText4(LeadingNumber(WordAt(PbFiArea2, 2)));
        end;
      end;
    end else begin
      CostEditUpdateCostEdit14(PItems(Addr)^[Arg19].a, Temp4);
      with PView2(@Temp4)^ do begin
        PbFiArea2 := ' '+PadRight(ReplaceChars(FieldText3, [32], 95), 13)+' '+ReplaceChars(FieldText4, [120], 254)+'  '+
  ZeroPad(
    FieldWord3 div 60, 2)+':'+ZeroPad(FieldWord3 mod 60, 2)+'-'+ZeroPad(FieldWord4 div 60, 2)+':'+ZeroPad(FieldWord4 mod
  60,
    2);
        if not PFields7(Addr)^.f[Arg19].a then begin
          PbFiArea2 := PbFiArea2+'               '+StrUtilDeleteText4(FieldCount2);
        end else begin
          PbFiArea2 := PbFiArea2+'               '+NumberField(FieldCount2, 8);
        end;
      end;
    end;
    if (PbFiArea2Ch=#0) or (HostArea11 in ['%', ';']) then begin
      UserArea76 := UserArea28;
    end else if HostArea11='@' then begin
      UserArea76 := ModeArea37;
      PbFiArea2 := ' '+PbFiArea2;
    end else begin
      UserArea76 := SetuArea17;
    end;
    WriteAt(2, Arg20+3, PadRight(PbFiArea2, 78));
  end;


  { Call ColourRect and WriteColourAt. }
  procedure CostEditUpdateCostEdit18;

  begin
    ColourRect(2, Temp6.f+3, 79, Temp6.f+3, ord(ModeArea38));
    { Display the text with its screen attribute. }
    WriteColourAt(68, ord(ScreenRows)-1-1, UserArea27, NumberField(Idx, 4)+'/'+PadRight(LongStr(Num5), 4));
  end;


  { Call CostEditUpdateCostEdit17 and WindowsUpdateWindows43. }
  procedure ProcessCostEdit;

  begin
    if Value2>=Num5 then begin
      for CallArea4 := 1 to Num5 do begin
        CostEditUpdateCostEdit17(CallArea4, CallArea4);
      end;
      for CallArea4 := Num5+1 to Value2 do begin
        WindowsUpdateWindows43(char(2), char(CallArea4+3), char(79), char(CallArea4+3), SetuArea17, 32);
      end;
    end else begin
      for CallArea4 := 1 to Value2 do begin
        if Num5>=Idx-Temp6.f+CallArea4 then begin
          CostEditUpdateCostEdit17(CallArea4, Idx-Temp6.f+CallArea4);
        end else begin
          WindowsUpdateWindows43(char(2), char(CallArea4+3), char(79), char(CallArea4+3), SetuArea17, 32);
        end;
      end;
    end;
    CostEditUpdateCostEdit18;
  end;


  { Call CostEditUpdateCostEdit17 and CostEditUpdateCostEdit18. }
  procedure RunCostEdit;

  begin
    if Temp6.f>1 then begin
      CostEditUpdateCostEdit17(Temp6.f, Idx);
      dec(Temp6.f);
      dec(Idx);
      CostEditUpdateCostEdit18;
    end else if Idx>1 then begin
      CostEditUpdateCostEdit17(Temp6.f, Idx);
      DispatchWindows(2, 2, 4, 79, ord(ScreenRows)-3, 1, ord(UserArea28));
      dec(Idx);
      CostEditUpdateCostEdit17(Temp6.f, Idx);
      CostEditUpdateCostEdit18;
    end;
  end;


  { Write "Comment line" and other text. }
  procedure UpdateSave;

  begin
    if Idx<Num5 then begin
      if Value2>Temp6.f then begin
        CostEditUpdateCostEdit17(Temp6.f, Idx);
        inc(Temp6.f);
        inc(Idx);
        CostEditUpdateCostEdit18;
      end else begin
        CostEditUpdateCostEdit17(Temp6.f, Idx);
        DispatchWindows(1, 2, 4, 79, ord(ScreenRows)-3, 1, ord(UserArea28));
        inc(Idx);
        CostEditUpdateCostEdit17(Temp6.f, Idx);
        CostEditUpdateCostEdit18;
      end;
    end;
  end;


begin
  if maxavail<67296 then begin                                        { Check the largest free heap block. }
    TermKeysUpdateTermKeys19('Need more memory', 1);
  end else begin
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), ScreenRows, UserArea26, UserArea28, 0, 0, UserArea27, '');
    DrawWindows(1, 1, 80, ord(ScreenRows)-1-1, UserArea26, 3, 1);
    UserArea76 := UserArea27;
    WriteAt(65, 1, HostArea4+' Cost editor '+HostArea3);
    PutCellAttr(65, 1, UserArea26);
    PutCellAttr(79, 1, UserArea26);
    WriteColourAt(1, 3, UserArea26, 'Ã'+RepeatChar(ord(UserArea10), 78)+'´');
    { Display the text with its screen attribute. }
    WriteColourAt(66, ord(ScreenRows)-1-1, UserArea26, HostArea4+'           '+HostArea3);
    ColourRect(67, ord(ScreenRows)-1-1, 77, ord(ScreenRows)-1-1, ord(UserArea27));
    PbFiArea2 := 'Units/minute or Period-seconds';
    WriteColourAt(3, 2, UserArea28, 'Phone #   Days:MTWTFSS  Hours        '+PbFiArea2);
    PbFiArea2 := '^'+ZeroPad(word(ord(UserArea28)), 3);
    ImpoArea3 := '^'+ZeroPad(word(ord(ModeArea37)), 3);
    WindowsCopyText(2, ord(ScreenRows)-1, ImpoArea3+'Enter'+PbFiArea2+'=Edit Days:'+ImpoArea3+'1234567'+PbFiArea2+' '+
  ImpoArea3+'D'+PbFiArea2+
    '=DT '+ImpoArea3+'A'+PbFiArea2+'=Add '+ImpoArea3+'K'+PbFiArea2+'=Keyword '+ImpoArea3+'C'+PbFiArea2+'=Comment '+
  ImpoArea3+'Ins'+PbFiArea2+
    '/'+ImpoArea3+'Del'+PbFiArea2+' '+ImpoArea3+'L'+PbFiArea2+'=Reload '+ImpoArea3+'S'+PbFiArea2+'=Save');
    getmem(Addr, 63200);
    Temp6.f := 1;
    Idx := 1;
    Value2 := ord(ScreenRows)-6;                                      { Allow for the current screen height. }
    if CostEditOpenReset then begin
      ProcessCostEdit;
      repeat
        UpdateOpCrt5(2, Temp6.f+3);
        LastKey := GetWinPick10(ScreSaveGetScreSave);
        SetHelpTopic('COSTMANA.HLP', '^hCost editor^n');
        if LastKey<>27 then begin
          case LastKey of
            315: begin
              SetupIntlUpdateSetupIntl15;
            end;
            328: begin
              RunCostEdit;
            end;
            336: begin
              UpdateSave;
            end;
            329: begin
              if Idx>1 then begin
                dec(Idx, Value2);
                if Idx<1 then begin
                  Idx := 1;
                end;
                Temp6.f := 1;
                ProcessCostEdit;
              end;
            end;
            337: begin
              if Idx<Num5 then begin
                inc(Idx, Value2);
                if Idx>Num5 then begin
                  Idx := Num5;
                end;
                if Value2<Num5 then begin
                  Temp6.f := Value2;
                end else begin
                  Temp6.f := Num5;
                end;
                ProcessCostEdit;
              end;
            end;
            327: begin
              if Idx>1 then begin
                Total3 := 65537;
                ProcessCostEdit;
              end;
            end;
            335: begin
              if Idx<Num5 then begin
                if Value2<Num5 then begin
                  Temp6.f := Value2;
                end else begin
                  Temp6.f := Num5;
                end;
                Idx := Num5;
                ProcessCostEdit;
              end;
            end;
            67: begin
              if Num5<800 then begin
                CallArea4 := 2;
                if Num5=Idx then begin
                  CallArea4 := ShowDialogs('Comment line', 'Add at bottom', 'Insert', 0, 1);
                end;
                if CallArea4=2 then begin
                  for CallArea4 := Num5 downto Idx do begin
                    PItems4(Addr)^[CallArea4+1] := PItems4(Addr)^[CallArea4];
                  end;
                  CallArea4 := Idx;
                end else if CallArea4=1 then begin
                  CallArea4 := Num5+1;
                end;
                if CallArea4>0 then begin
                  Value3 := 0;
                  PItems(Addr)^[CallArea4].a := '% ';
                  PbFiArea2Ch := chr(0);
                  TermKeysGetTermKeys30(PbFiArea2, 'Comment text', 74, SetuArea);
                  PItems(Addr)^[CallArea4].a := PItems(Addr)^[CallArea4].a+PbFiArea2;
                  inc(Num5);
                  CostEditUpdateCostEdit16;
                  ProcessCostEdit;
                end;
              end;
            end;
            75: begin
              if Num5<800 then begin
                UserArea12 := DialogsGetDialogs27('Select keyword', DialerGetConnect(1), DialerGetConnect(2),
  DialerGetConnect(3), DialerGetConnect(4), DialerGetConnect(5),
    DialerGetConnect(6), DialerGetConnect(7), DialerGetConnect(8), DialerGetConnect(9), DialerGetConnect(10), 0, 1);
                if UserArea12>0 then begin
                  CallArea4 := 2;
                  if Num5=Idx then begin
                    CallArea4 := ShowDialogs('New keyword', 'Add at bottom', 'Insert', 0, 1);
                  end;
                  if CallArea4=2 then begin
                    for CallArea4 := Num5 downto Idx do begin
                      PItems4(Addr)^[CallArea4+1] := PItems4(Addr)^[CallArea4];
                    end;
                    CallArea4 := Idx;
                  end else if CallArea4=1 then begin
                    CallArea4 := Num5+1;
                  end;
                  if CallArea4>0 then begin
                    Value3 := 0;
                    PItems(Addr)^[CallArea4].a := PadRight(DialerGetConnect(ord(UserArea12Ch)), 13)+' ';
                    case UserArea12 of
                      1: begin
                        PbFiArea2Ch := chr(0);
                        TermKeysGetTermKeys30(PbFiArea2, 'Information text', 50, SetuArea);
                        PItems(Addr)^[CallArea4].a := PItems(Addr)^[CallArea4].a+PbFiArea2;
                      end;
                      2: begin
                        PItems(Addr)^[CallArea4].a := PItems(Addr)^[CallArea4].a+LongStr(UserArea56);
                      end;
                      3: begin
                        PItems(Addr)^[CallArea4].a := PItems(Addr)^[CallArea4].a+LongStr(PbSeArea376);
                      end;
                      4: begin
                        PItems(Addr)^[CallArea4].a := PItems(Addr)^[CallArea4].a+LongStr(UserArea57);
                      end;
                      5: begin
                        PItems(Addr)^[CallArea4].a := PItems(Addr)^[CallArea4].a+LongStr(DialArea46);
                      end;
                      6: begin
                        PItems(Addr)^[CallArea4].a := PItems(Addr)^[CallArea4].a+LongStr(word(UserArea58));
                      end;
                      7: begin
                        PItems(Addr)^[CallArea4].a := PItems(Addr)^[CallArea4].a+LongStr(UserArea59);
                      end;
                      8: begin
                        PItems(Addr)^[CallArea4].a := PItems(Addr)^[CallArea4].a+UpdateApmiApmo4(OnOff(UserArea60));
                      end;
                      9: begin
                        PItems(Addr)^[CallArea4].a := PItems(Addr)^[CallArea4].a+LongStr(PbSeArea377);
                      end;
                      10: begin
                        PItems(Addr)^[CallArea4].a := PItems(Addr)^[CallArea4].a+LongStr(word(UserArea61));
                      end;
                    end;
                    inc(Num5);
                    CostEditUpdateCostEdit16;
                    ProcessCostEdit;
                  end;
                end;
              end;
            end;
            65, 97, 338: begin
              if Num5<800 then begin
                Value3 := 0;
                inc(Num5);
                if LastKey=338 then begin                             { Check the keyboard input. }
                  for CallArea4 := Num5-1 downto Idx do begin
                    PItems4(Addr)^[CallArea4+1] := PItems4(Addr)^[CallArea4];
                  end;
                  CallArea4 := Idx;
                end else begin
                  CallArea4 := Num5;
                end;
                if CallArea4>1 then begin
                  UserArea12 := CallArea4;
                  dec(UserArea12);
                  while (UserArea12>0) and ((PItems3(Addr)^[UserArea12].a=0) or (PFields9(Addr)^.f[UserArea12].a in [37,
  59, 64])) do begin
                    dec(UserArea12);
                  end;
                  if UserArea12>0 then begin
                    CostEditUpdateCostEdit14(PItems(Addr)^[UserArea12].a, Temp2);
                    Temp4 := Temp2;
                    Temp3 := Temp;
                    Num4 := Num2;
                    Num3 := Num;
                    Total2 := Total;
                    CostEditUpdateCostEdit15(PItems(Addr)^[CallArea4].a);
                    CallArea4 := 10000;
                  end else begin
                    Temp4 := '_';
                    Temp3 := 'xxxxxxx';
                    Num4 := 0;
                    Num3 := 1440;
                    Total2 := 0;
                    CostEditUpdateCostEdit15(PItems(Addr)^[CallArea4].a);
                    CallArea4 := 10000;
                  end;
                end;
                if CallArea4<=1 then begin
                  Temp4 := '_';
                  Temp3 := 'xxxxxxx';
                  Num4 := 0;
                  Num3 := 1440;
                  Total2 := 0;
                  CostEditUpdateCostEdit15(PItems(Addr)^[CallArea4].a);
                end;
                CostEditUpdateCostEdit16;
                ProcessCostEdit;
              end else begin
                TermKeysUpdateTermKeys19('Maximum entries ('+LongStr(800)+') has been reached', 1);
              end;
            end;
            339: begin
              if Num5>1 then begin
                Value3 := 0;
                for CallArea4 := Idx to Num5 do begin
                  PItems4(Addr)^[CallArea4] := PItems4(Addr)^[CallArea4+1];
                end;
                dec(Num5);
                if Idx>Num5 then begin
                  Idx := Num5;
                end;
                if Temp6.f>Num5 then begin
                  Temp6.f := Num5;
                end;
                if Temp6.f=0 then begin
                  Temp6.f := 1;
                end;
                if Idx=0 then begin
                  Idx := 1;
                end;
                ProcessCostEdit;
              end;
            end;
            49..55: begin
              if (PItems3(Addr)^[Idx].a<>0) and not (PFields9(Addr)^.f[Idx].a in [37, 59, 64]) then begin
                Value3 := 0;
                CostEditUpdateCostEdit14(PItems(Addr)^[Idx].a, Temp4);
                if Temp7.f<>68 then begin
                  if Temp8[LastKey-48]=32 then begin                  { Check the keyboard input. }
                    Temp8[LastKey-48] := 120;
                  end else if Temp8[LastKey-48]=120 then begin
                    Temp8[LastKey-48] := 32;
                  end;
                end;
                CostEditUpdateCostEdit15(PItems(Addr)^[Idx].a);
                CostEditUpdateCostEdit17(Temp6.f, Idx);
                CostEditUpdateCostEdit18;
              end;
            end;
            68, 100: begin
              if (PItems3(Addr)^[Idx].a<>0) and not (PFields9(Addr)^.f[Idx].a in [37, 59, 64]) then begin
                Value3 := 0;
                CostEditUpdateCostEdit14(PItems(Addr)^[Idx].a, Temp4);
                if copy(Temp3, 1, 3)<>'DT:' then begin                { Extract the required part of the string. }
                  Temp3 := 'DT:';
                end;
                WinPArea11 := 0;
                SetuArea8 := 1;
                GetTermEng3(17, Temp6.f+3, 7, Temp3);
                SetuArea8 := 0;
                Temp3 := ReplaceChars(PadRight(Temp3, 7), [32], 46);
                CostEditUpdateCostEdit15(PItems(Addr)^[Idx].a);
                CostEditUpdateCostEdit17(Temp6.f, Idx);
                CostEditUpdateCostEdit18;
              end;
            end;
            13, 32: begin
              Value3 := 0;
              CostEditUpdateCostEdit17(Temp6.f, Idx);
              if (PItems3(Addr)^[Idx].a<>0) and not (PFields9(Addr)^.f[Idx].a in [37, 59, 64]) then begin
                CostEditUpdateCostEdit14(PItems(Addr)^[Idx].a, Temp4);
                UserArea12 := GetTermEng3(3, Temp6.f+3, 13, Temp4);
                Temp4 := ReplaceChars(Temp4, [32], 95);
                if Value4=0 then begin
                  Temp4 := '_';
                end;
                if UserArea12<>27 then begin
                  PbFiArea2 := ZeroPad(Num4 div 60, 2)+':'+ZeroPad(Num4 mod 60, 2);
                  UserArea12 := WinPickGetWinPick22(26, Temp6.f+3, SetuArea17, char(SetuArea18), 5, PbFiArea2, WinPArea+
  [58]);
                  PbFiArea2 := TrimChars(PbFiArea2, [58]);
                  { Extract the required part of the string. }
                  Num4 := LeadingNumber(copy(PbFiArea2, 1, 2))*60+LeadingNumber(copy(PbFiArea2, 3, 2));
                end;
                if UserArea12<>27 then begin
                  PbFiArea2 := ZeroPad(Num3 div 60, 2)+':'+ZeroPad(Num3 mod 60, 2);
                  UserArea12 := WinPickGetWinPick22(32, Temp6.f+3, SetuArea17, char(SetuArea18), 5, PbFiArea2, WinPArea+
  [58]);
                  PbFiArea2 := TrimChars(PbFiArea2, [58]);
                  Num3 := LeadingNumber(copy(PbFiArea2, 1, 2))*60+LeadingNumber(copy(PbFiArea2, 3, 2));
                end;
                if not PFields7(Addr)^.f[Idx].a then begin
                  if UserArea12<>27 then begin
                    UserArea12 := DrawWinPick7(50, Temp6.f+3, ord(SetuArea17), SetuArea18, 10, pointer(999999999),
  Total2);
                  end;
                end else begin
                  UserArea12 := DrawWinPick6(50, Temp6.f+3, ord(SetuArea17), SetuArea18, 10, pointer(999999999), Total2);
                end;
                CostEditUpdateCostEdit15(PItems(Addr)^[Idx].a);
              end else if PFields9(Addr)^.f[Idx].a=64 then begin
                PbFiArea2 := TrimLeft(SkipWord(PItems(Addr)^[Idx].a, 1));
                ImpoArea3 := WordAt(PItems(Addr)^[Idx].a, 1);
                if (ImpoArea3=DialerGetConnect(2)) or ((ImpoArea3=DialerGetConnect(3)) or ((ImpoArea3=DialerGetConnect(
  4)) or (ImpoArea3=DialerGetConnect(
    5)))) then begin
                  CallArea5 := LeadingNumber(PbFiArea2);
                  UserArea12 := DrawWinPick7(17, Temp6.f+3, ord(SetuArea17), SetuArea18, 10, pointer(999999999),
  CallArea5);
                  if UserArea12=13 then begin
                    PItems(Addr)^[Idx].a := PadRight(ImpoArea3, 13)+' '+LongStr(CallArea5);
                  end;
                end else if ImpoArea3=DialerGetConnect(8) then begin
                  if PbFiArea2='ON' then begin
                    PbFiArea2 := 'OFF';
                  end else begin
                    PbFiArea2 := 'ON';
                  end;
                  PItems(Addr)^[Idx].a := PadRight(ImpoArea3, 13)+' '+PbFiArea2;
                end else if (ImpoArea3=DialerGetConnect(6)) or (ImpoArea3=DialerGetConnect(10)) then begin
                  FileArea19 := char(LeadingNumber(PbFiArea2));
                  UserArea12 := DrawWinPick3(17, Temp6.f+3, ord(SetuArea17), SetuArea18, 3, 255, FileArea19);
                  if UserArea12=13 then begin
                    PItems(Addr)^[Idx].a := PadRight(ImpoArea3, 13)+' '+LongStr(word(ord(FileArea19)));
                  end;
                end else if (ImpoArea3=DialerGetConnect(7)) or (ImpoArea3=DialerGetConnect(9)) then begin
                  IemsArea2 := LeadingNumber(PbFiArea2);
                  UserArea12 := DrawWinPick4(17, Temp6.f+3, ord(SetuArea17), SetuArea18, 5, 65535, IemsArea2);
                  if UserArea12=13 then begin
                    PItems(Addr)^[Idx].a := PadRight(ImpoArea3, 13)+' '+LongStr(IemsArea2);
                  end;
                end else begin
                  UserArea12 := GetTermEng3(17, Temp6.f+3, 50, PbFiArea2);
                  if UserArea12=13 then begin
                    PItems(Addr)^[Idx].a := PadRight(ImpoArea3, 13)+' '+PbFiArea2;
                  end;
                end;
              end else begin
                UserArea12 := GetTermEng3(2, Temp6.f+3, 76, PItems(Addr)^[Idx].a);
                if (PItems3(Addr)^[Idx].a<>0) and not (PFields9(Addr)^.f[Idx].a in [37, 64]) then begin
                  PItems(Addr)^[Idx].a := '%'+PItems(Addr)^[Idx].a;
                end;
                if PItems3(Addr)^[Idx].a=0 then begin
                  PItems(Addr)^[Idx].a := '%';
                end;
              end;
              CostEditUpdateCostEdit16;
              ProcessCostEdit;
              CostEditUpdateCostEdit18;
            end;
            76, 108: begin
              if CostEditOpenReset then begin
                ProcessCostEdit;
              end else begin
                TermKeysUpdateTermKeys19('Could not open file', 1);
                LastKey := 65535;                                     { Check the keyboard input. }
              end;
            end;
            83, 115: begin
              CostEditSetClose;
              TermKeysUpdateTermKeys19('Cost file has been saved', 1);
            end;
          end;
          if LastKey<>65535 then begin
            LastKey := 0;
          end;
        end;
      until (LastKey=27) or (LastKey=301);                            { Check the keyboard input. }
      if (Value3=0) and ConfirmChoice('Save changes', 1, 1) then begin
        CostEditSetClose;
      end;
    end else begin
      TermKeysUpdateTermKeys19('Could not open file', 1);
    end;
    freemem(Addr, 63200);
    CloseWindow;
    LastKey := 0;
  end;
end;

end.
