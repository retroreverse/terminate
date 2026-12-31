{ Phonebook copy/search. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit CallStat;
interface
uses Imports;
procedure UpdateCallStat(Arg9: byte; var Arg10);
procedure CallStatUpdateCallStat4;
procedure WriteCopy;
procedure UpdateClear;
procedure UpdateSelect(var Arg10);
implementation

procedure UpdateCallStat(Arg9: byte; var Arg10);
var
  Value: byte;

begin
  { Save the screen for the dialogue. }
  OpenWindow(Arg9, 1, char(Arg9+13), char(25), UserArea31, UserArea32, 3, 0, HostArea11, ' BaudRate ');
  UserArea95 := UserArea32;
  for Arg9 := 1 to 23 do begin
    WriteAt(4, Arg9, NumberField(ModeArea11View[Arg9], 6));
  end;
  Value := 1;
  for Arg9 := 1 to 23 do begin
    if ModeArea11View[Arg9]=longint(Arg10) then begin
      Value := Arg9;
    end;
  end;
  if PickItem(1, 23, Value, ord(UserArea34), 1, 0, 0)=13 then begin
    longint(Arg10) := ModeArea11View[Value];
  end else begin
    LastKey := 65535;                                                 { Check the keyboard input. }
  end;
  CloseWindow;
end;


procedure CallStatUpdateCallStat4;

  procedure DrawCallStat;

  begin
    UserArea95 := UserArea33;
    WriteAt(41, 11, StrUtilDeleteText4(CallArea5+CallArea12+CallArea13));
    CallArea6 := 0;
    for CallArea4 := 9 to 12 do begin
      inc(CallArea6, CnstArea92View[CallArea4]);
    end;
    WriteAt(41, 13, StrUtilDeleteText4(CallArea6+CallArea5));
    CallArea6 := 0;
    for CallArea4 := 6 to 12 do begin
      inc(CallArea6, CnstArea92View[CallArea4]);
    end;
    WriteAt(41, 15, StrUtilDeleteText4(CallArea6+CallArea5));
    CallArea6 := 0;
    for CallArea4 := 3 to 12 do begin
      inc(CallArea6, CnstArea92View[CallArea4]);
    end;
    WriteAt(41, 17, StrUtilDeleteText4(CallArea6+CallArea5));
    CallArea6 := 0;
    for CallArea4 := 1 to 12 do begin
      inc(CallArea6, CnstArea92View[CallArea4]);
    end;
    WriteAt(68, 23, StrUtilDeleteText4(CallArea6+CallArea5));
  end;


  procedure RunCallStat;

    function CallStatReadDatePhonebook(Arg12: byte; Arg13: byte): string;

    begin
      CallStatReadDatePhonebook := '  '+PadRight(MonthNamesView[Arg12], 13)+LongStr(CallArea2)+'   '+PadRight(CallArea17,
  6)+' '+StrUtilDeleteText4(
    CnstArea92View[Arg13]);
    end;


  begin
    if SetuArea10=139 then begin
      ConfirmChoice('Would you like to generate a report ?', 0, 1);
      ConfirmChoice('Would you really, really like to generate a report ?', 0, 1);
      ShowDialogsConfiguration;
    end else begin
      PbFiArea2 := PhonArea17+PhonArea2+'.REP';
      if TermKeysGetTermKeys31(PbFiArea2, ' Filename for report (PRN) ', 0) then begin
        assign(PbFiArea18, PbFiArea2);                                { Associate the file with its DOS name. }
        rewrite(PbFiArea18);
        NodeArea7 := ioresult;
        if NodeArea7=0 then begin
          writeln(PbFiArea18, #13#10+CentreText('Terminate report generated '+MenuFmtGetMenuFmt6+' '+MenuFmtReadTime2,
  40));
          writeln(PbFiArea18, RepeatChar(ord(CallArea16), 79)+#13#10);
          writeln(PbFiArea18, CentreText(CallArea10, 40)+#13#10);
          writeln(PbFiArea18, CentreText(TrimRight(GetKeyTables(1, 0)), 40));
          writeln(PbFiArea18, CentreText(TrimRight(GetKeyTables(2, 0)), 40));
          writeln(PbFiArea18, CentreText(TrimRight(GetKeyTables(3, 0)), 40));
          { Finish the output line. }
          writeln(PbFiArea18, CentreText(TrimRight(GetKeyTables(4, 0)), 40)+#13#10);
          writeln(PbFiArea18, RepeatChar(ord(CallArea16), 79)+#13#10);
          CallArea7 := 0;
          for CallArea4 := 0 to PbFiArea3 do begin
            inc(CallArea7, PFields(DialArea27View[CallArea4])^.f);
          end;
          writeln(PbFiArea18, '  Total connects    :     '+NumberField(CallArea7, 9));
          CallArea8 := 0;
          for CallArea4 := 0 to PbFiArea3 do begin
            inc(CallArea8, PFields2(DialArea27View[CallArea4])^.f);
          end;
          { Finish the output line. }
          writeln(PbFiArea18, '  Total time used   :     '+PadTermEng(CallArea8));
          CallArea6 := 0;
          for CallArea4 := 0 to PbFiArea3 do begin
            inc(CallArea6, PFields3(DialArea27View[CallArea4])^.f);
          end;
          writeln(PbFiArea18, '  Total costs used  : '+PadRight(CallArea17, 5)+StrUtilDeleteText4(CallArea6));
          if CallArea7>0 then begin
            CallArea9 := CallArea6 div CallArea7;
          end else begin
            CallArea9 := 0;
          end;
          { Finish the output line. }
          writeln(PbFiArea18, '  Average cost/call : '+PadRight(CallArea17, 5)+StrUtilDeleteText4(CallArea9));
          if CallArea7>0 then begin
            CallArea9 := CallArea8 div CallArea7;
          end else begin
            CallArea9 := 0;
          end;
          writeln(PbFiArea18, '  Average time/call :     '+PadTermEng(CallArea9));
          CallArea8 := 0;
          for CallArea4 := 0 to PbFiArea3 do begin
            inc(CallArea8, PFields4(DialArea27View[CallArea4])^.f);
          end;
          { Finish the output line. }
          writeln(PbFiArea18, '  Download kb       :     '+NumberField(CallArea8, 9));
          if CallArea7>0 then begin
            CallArea9 := CallArea8 div CallArea7;
          end else begin
            CallArea9 := 0;
          end;
          writeln(PbFiArea18, '  Average dl/call   :     '+NumberField(CallArea9, 9));
          CallArea8 := 0;
          for CallArea4 := 0 to PbFiArea3 do begin
            inc(CallArea8, PFields5(DialArea27View[CallArea4])^.f);
          end;
          { Finish the output line. }
          writeln(PbFiArea18, '  Upload kb         :     '+NumberField(CallArea8, 9));
          if CallArea7>0 then begin
            CallArea9 := CallArea8 div CallArea7;
          end else begin
            CallArea9 := 0;
          end;
          writeln(PbFiArea18, '  Average ul/call   :     '+NumberField(CallArea9, 9));
          writeln(PbFiArea18, #13#10+RepeatChar(ord(CallArea16), 79)+#13#10);
          writeln(PbFiArea18, '  Cost report: '#13#10);
          if CallArea3=12 then begin
            for CallArea4 := 1 to 11 do begin
              { Finish the output line. }
              writeln(PbFiArea18, CallStatReadDatePhonebook(ord(CallArea4Ch), ord(CallArea4Ch)));
            end;
          end else begin
            dec(CallArea2);
            for CallArea4 := CallArea3+1 to 12 do begin
              writeln(PbFiArea18, CallStatReadDatePhonebook(ord(CallArea4Ch), CallArea4-CallArea3));
            end;
            inc(CallArea2);
            for CallArea4 := 1 to CallArea3-1 do begin
              writeln(PbFiArea18, CallStatReadDatePhonebook(ord(CallArea4Ch), 12-CallArea3+CallArea4));
            end;
          end;
          CallArea5 := 0;
          for CallArea4 := 1 to PbFiArea3 do begin
            CallArea5 := CallArea5+PFields6(DialArea27View[CallArea4])^.f;
          end;
          PbFiArea2 := '  '+PadRight(MonthNamesView[CallArea3], 13)+LongStr(CallArea2)+'   '+PadRight(CallArea17, 6)+' ';
          { Finish the output line. }
          writeln(PbFiArea18, PbFiArea2+StrUtilDeleteText4(CallArea5)+' (Phonebook)');
          writeln(PbFiArea18, PbFiArea2+StrUtilDeleteText4(CallArea13)+' (Pointsystem/manual)');
          writeln(PbFiArea18, '  '+RepeatChar(ord(CallArea16), 35));
          CallArea6 := 0;
          for CallArea4 := 1 to 12 do begin
            inc(CallArea6, CnstArea92View[CallArea4]);
          end;
          writeln(PbFiArea18, '  Total               '+PadRight(CallArea17, 6)+' '+StrUtilDeleteText4(CallArea6+
  CallArea5)+#13#10);
          writeln(PbFiArea18, '  Last 2 months       '+PadRight(CallArea17, 6)+' '+StrUtilDeleteText4(CallArea5+
  CallArea12+CallArea13));
          CallArea6 := 0;
          for CallArea4 := 9 to 12 do begin
            inc(CallArea6, CnstArea92View[CallArea4]);
          end;
          { Finish the output line. }
          writeln(PbFiArea18, '  Last 3 months       '+PadRight(CallArea17, 6)+' '+StrUtilDeleteText4(CallArea6+
  CallArea5));
          CallArea6 := 0;
          for CallArea4 := 6 to 12 do begin
            inc(CallArea6, CnstArea92View[CallArea4]);
          end;
          writeln(PbFiArea18, '  Last 6 months       '+PadRight(CallArea17, 6)+' '+StrUtilDeleteText4(CallArea6+
  CallArea5));
          CallArea6 := 0;
          for CallArea4 := 3 to 12 do begin
            inc(CallArea6, CnstArea92View[CallArea4]);
          end;
          { Finish the output line. }
          writeln(PbFiArea18, '  Last 9 months       '+PadRight(CallArea17, 6)+' '+StrUtilDeleteText4(CallArea6+
  CallArea5));
          writeln(PbFiArea18, #13#10+RepeatChar(ord(CallArea16), 79)+#13#10);
          writeln(PbFiArea18, CentreText('Phonebook statistics', 40));
          writeln(PbFiArea18, CentreText('ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ', 40)+#13#10);
          writeln(PbFiArea18, 'System                         Last called     Connects  Time used   '+StrUtilCopyData(
    TrimRight(CallArea17), 10));
          writeln(PbFiArea18, RepeatChar(196, 79));
          CallArea5 := 0;
          CallArea6 := 0;
          CallArea7 := 0;
          for CallArea4 := 0 to PbFiArea3 do begin
            inc(CallArea5, PFields(DialArea27View[CallArea4])^.f);
            inc(CallArea6, PFields2(DialArea27View[CallArea4])^.f);
            inc(CallArea7, PFields3(DialArea27View[CallArea4])^.f);
            if CallArea4=0 then begin
              PbFiArea2 := 'Pointsystem/Manual dialing';
            end else begin
              PbFiArea2 := PFields7(DialArea27View[CallArea4])^.f;
            end;
            write(PbFiArea18, PadRight(PbFiArea2, 31));               { Send the next part of the output. }
            if PFields8(DialArea27View[CallArea4])^.f=0 then begin
              write(PbFiArea18, RepeatChar(32, 16));
            end else begin
              DaysToDate(PFields8(DialArea27View[CallArea4])^.f, UserArea94);
              write(PbFiArea18, NumberField(PbFiArea21, 2)+'-'+MonthAbbrevView[PbFiArea20]+'-'+NumberField(UserArea94, 2)+
  ' '+MenuFmtGetMenuFmt10(PFields9(
    DialArea27View[CallArea4])^.f));
            end;
            writeln(PbFiArea18, NumberField(PFields(DialArea27View[CallArea4])^.f, 8)+'  '+PadTermEng(PFields2(
  DialArea27View[CallArea4])^.f)+'     '+
    StrUtilDeleteText4(PFields3(DialArea27View[CallArea4])^.f));
            if CallArea4=0 then begin
              writeln(PbFiArea18, RepeatChar(196, 79));               { Finish the output line. }
            end;
          end;
          writeln(PbFiArea18, RepeatChar(ord(CallArea16), 79));
          writeln(PbFiArea18, PadRight('Total', 47)+NumberField(CallArea5, 8)+'  '+PadTermEng(CallArea6)+'     '+
  StrUtilDeleteText4(
    CallArea7)+#13#10);
          close(PbFiArea18);
          NodeArea7 := ioresult;
          if NodeArea7=0 then begin
            TermKeysUpdateTermKeys19('Report has been generated', 1);
          end else begin
            TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea7), 1);
          end;
        end else begin
          TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea7), 1);
        end;
      end;
    end;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea31, UserArea32, 3, 0, HostArea11,
  ' Other information ');
  UserArea95 := UserArea31;
  for CallArea4 := 1 to 23 do begin
    WriteAt(22, ord(CallArea4Ch), '³');
  end;
  WriteAt(22, 0, UserArea8);
  WriteAt(22, 24, UserArea9);
  WriteAt(0, 5, 'Ã'+RepeatChar(196, 78)+'´');
  PutCellChar(22, 5, char(197));
  WriteColourAt(58, 22, ModeArea39, RepeatChar(196, 18));
  DrawWindows(29, 9, 50, 18, UserArea31, 1, 1);
  UserArea95 := UserArea32;
  WriteAt(2, 1, 'Phonebook comment');
  WriteAt(2, 2, 'Phonebook Password');
  WriteAt(2, 3, 'Total connects/time');
  WriteAt(24, 3, 'Connects :             Time used  :');
  WriteAt(2, 4, 'Total transfered');
  WriteAt(24, 4, 'Upload kb:             Download kb:');
  WriteAt(36, 7, 'C O S T    S T A T I S T I C S');
  WriteAt(2, 7, 'Generate report');
  GetDate(CallArea2, CallArea3, StarArea25, PhonArea);                { Read the system date. }
  if CallArea3=12 then begin
    for CallArea4 := 1 to 12 do begin
      WriteAt(2, CallArea4+8, PadRight(MonthNamesView[CallArea4], 13)+LongStr(CallArea2));
    end;
    WriteAt(2, 21, PadRight(DecemberName, 13)+LongStr(CallArea2));
  end else begin
    for CallArea4 := CallArea3+1 to 12 do begin
      WriteAt(2, CallArea4+8-CallArea3, PadRight(MonthNamesView[CallArea4], 13)+LongStr(CallArea2-1));
    end;
    for CallArea4 := 1 to CallArea3 do begin
      WriteAt(2, CallArea4+8+(12-CallArea3), PadRight(MonthNamesView[CallArea4], 13)+LongStr(CallArea2));
    end;
    WriteAt(2, 21, PadRight(MonthNamesView[CallArea3], 13)+LongStr(CallArea2));
  end;
  WriteAt(31, 10, 'Last 2 months');
  WriteAt(31, 11, CallArea17);
  WriteAt(31, 12, 'Last 3 months');
  WriteAt(31, 13, CallArea17);
  WriteAt(31, 14, 'Last 6 months');
  WriteAt(31, 15, CallArea17);
  WriteAt(31, 16, 'Last 9 months');
  WriteAt(31, 17, CallArea17);
  WriteAt(29, 20, 'Phonebook');
  WriteAt(29, 21, 'Manual+Pointsystem');
  WriteAt(2, 23, 'Total');
  for CallArea4 := 1 to 13 do begin
    WriteAt(58, CallArea4+8, CallArea17);
  end;
  WriteAt(58, 23, CallArea17);
  UserArea95 := UserArea33;
  WriteAt(24, 1, CallArea10);
  CallArea5 := ((longint(PbFiArea3)+1)*247+101) div 1024;
  WriteAt(65, 1, 'Size: '+LongStr(CallArea5)+' kb');
  if CallArea11=nil then begin
    WriteAt(24, 2, 'Disabled');
  end else begin
    WriteAt(24, 2, 'Enabled');
  end;
  CallArea5 := 0;
  for CallArea4 := 0 to PbFiArea3 do begin
    CallArea5 := PFields(DialArea27View[CallArea4])^.f+CallArea5;
  end;
  WriteNumberAt(35, 3, CallArea5);
  CallArea5 := 0;
  for CallArea4 := 0 to PbFiArea3 do begin
    CallArea5 := CallArea5+PFields2(DialArea27View[CallArea4])^.f;
  end;
  WriteAt(61, 3, PadTermEng(CallArea5));
  CallArea5 := 0;
  for CallArea4 := 0 to PbFiArea3 do begin
    CallArea5 := CallArea5+PFields5(DialArea27View[CallArea4])^.f;
  end;
  WriteNumberAt(35, 4, CallArea5);
  CallArea5 := 0;
  for CallArea4 := 0 to PbFiArea3 do begin
    CallArea5 := CallArea5+PFields4(DialArea27View[CallArea4])^.f;
  end;
  WriteNumberAt(62, 4, CallArea5);
  for CallArea4 := 1 to 11 do begin
    WriteAt(68, CallArea4+8, StrUtilDeleteText4(CnstArea92View[CallArea4]));
  end;
  CallArea5 := 0;
  for CallArea4 := 1 to PbFiArea3 do begin
    CallArea5 := CallArea5+PFields6(DialArea27View[CallArea4])^.f;
  end;
  WriteAt(68, 20, StrUtilDeleteText4(CallArea5));
  WriteAt(68, 21, StrUtilDeleteText4(CallArea13));
  DrawCallStat;
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^hO^n');                            { Select help for this screen. }
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    SetuArea9 := 0;
    for CallArea4 := 3 to 8 do begin
      CnstArea2View[CallArea4] := false;
    end;
    ModeArea16 := 1;
    LastKey := PickItem(1, 21, CallArea20, ord(UserArea34), 1, 21, 0);
    if LastKey<>27 then begin
      case CallArea20 of
        1: begin
          SetuArea12 := GetTermEng3(24, 1, 26, CallArea10);
        end;
        2: begin
          if SetuArea10<>187 then begin
            ShowDialogsConfiguration;
          end else begin
            if CallArea11=nil then begin
              PbFiArea2Ch := chr(0);
              UserArea6 := 1;
              GetTermEng3(24, 2, 16, PbFiArea2);
              UserArea6 := 0;
            end else begin
              PbFiArea2Ch := chr(0);
            end;
            if PbFiArea2Ch=#0 then begin
              CallArea11 := nil;
            end else if ConfirmChoice('WARNING, YOU CANNOT ACCESS THE PHONEBOOK WITHOUT THE PASSWORD', 0, 0) and
  ConfirmChoice(
    'ARE YOU SURE ?', 0, 0) then begin
              CallArea11 := pointer(StartupGetStartup5(PbFiArea2));
            end;
            UserArea95 := UserArea33;
            if CallArea11=nil then begin
              WriteAt(24, 2, PadRight('Disabled', 16));
            end else begin
              WriteAt(24, 2, PadRight('Enabled', 16));
            end;
          end;
        end;
        7: begin
          RunCallStat;
        end;
        9..19: begin
          SetuArea12 := DrawWinPick7(68, CallArea20, ord(UserArea33), SetuArea20, 8, pointer(99999999),
  CnstArea92View[CallArea20-8]);
          DrawCallStat;
        end;
        20: begin
          TermKeysUpdateTermKeys20('This field is a total of all phone entries this month', 30, 1);
        end;
        21: begin
          SetuArea12 := DrawWinPick7(68, CallArea20, ord(UserArea33), SetuArea20, 8, pointer(99999999), CallArea13);
          DrawCallStat;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;


procedure WriteCopy;
var
  Temp: TByteArray128;
  Temp2: TByteArray248;
  Temp3: TFields11 absolute Temp;
  Temp4: TFields12 absolute Temp;
  Temp5: TByteArray248 absolute Temp2;
  Temp6: TFields13 absolute Temp;
  Temp7: TByteArray247 absolute Temp2;
  Temp8: TFields14 absolute Temp;

begin
  UpdateWindows;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol+5, 2, char(CentreCol+38), char(10), UserArea31, UserArea32, 3, 2, HostArea11, ' Copy/Move menu ');
  UserArea95 := UserArea32;
  WriteAt(2, 1, 'Set Range (    -    )');
  WriteAt(2, 2, 'Copy range  -=>');
  WriteAt(2, 3, 'Move range  -=>');
  WriteAt(2, 4, 'Copy tagged -=>');
  WriteAt(2, 5, 'Move tagged -=>');
  WriteAt(2, 6, 'Copy range  -=> Other book');
  WriteAt(2, 7, 'Copy tagged -=> Other book');
  UserArea95 := UserArea33;
  WriteAt(13, 1, NumberField(CallArea14, 4));
  WriteAt(18, 1, LongStr(CallArea15));
  assign(Temp3, 'TERMINAT.TMP');                                      { Associate the file with its DOS name. }
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^hC^n');
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 7, CallArea19, ord(UserArea34), 1, 0, 0);
    if LastKey<>27 then begin
      case CallArea19 of
        1: begin
          UserArea95 := UserArea33;
          SetuArea12 := DrawWinPick5(13, 1, ord(UserArea33), SetuArea20, 4, 500, CallArea14Count);
          if SetuArea12<>27 then begin
            SetuArea12 := DrawWinPick5(18, 1, ord(UserArea33), SetuArea20, 4, 500, CallArea15);
          end;
          if CallArea15>PbFiArea3 then begin
            CallArea15 := PbFiArea3;
          end;
          if CallArea14>CallArea15 then begin
            CallArea14 := CallArea15;
          end;
          UserArea95 := UserArea33;
          WriteAt(13, 1, NumberField(CallArea14, 4));
          WriteAt(18, 1, PadRight(LongStr(CallArea15), 4));
        end;
        2..5: begin
          CallArea4 := 0;
          SetuArea12 := DrawWinPick4(18, CallArea19, ord(UserArea33), SetuArea20, 3, PbFiArea3+1, CallArea4);
          if (SetuArea12<>27) and (CallArea4>0) then begin
            rewrite(Temp3, 247);                                      { Start a new file. }
            NodeArea7 := ioresult;
            if NodeArea7=0 then begin
              if (CallArea19 in [2, 4]) and (CallArea15-CallArea14+PbFiArea3>500) then begin
                TermKeysUpdateTermKeys19('Not room in phonebook', 1);
              end else begin
                if CallArea19 in [2..3] then begin
                  for SetuArea12 := CallArea15 downto CallArea14 do begin
                    {$I+}write(Temp4, PFields10(DialArea27View[SetuArea12])^.f); {$I-}
                  end;
                  if CallArea19=3 then begin
                    for SetuArea12 := CallArea15 downto CallArea14 do begin
                      UserProfUpdateUserProf(SetuArea12);
                    end;
                  end;
                end else begin
                  for SetuArea12 := PbFiArea3 downto 1 do begin
                    if PWord(DialArea27View[SetuArea12])^<>0 then begin
                      {$I+}write(Temp4, PFields10(DialArea27View[SetuArea12])^.f); {$I-}
                    end;
                  end;
                  if CallArea19=5 then begin
                    for SetuArea12 := PbFiArea3 downto 1 do begin
                      if PWord(DialArea27View[SetuArea12])^<>0 then begin
                        UserProfUpdateUserProf(SetuArea12);
                      end;
                    end;
                  end;
                end;
                reset(Temp3, 247);                                    { Open an existing file. }
                {$I+}while not eof(Temp3) do begin{$I-}
                  {$I+}read(Temp6, Temp5); {$I-}
                  UpdateUserProf(CallArea4, Temp7);
                end;
                {$I+}close(Temp3); {$I-}
                {$I+}erase(Temp3); {$I-}
              end;
            end;
          end;
        end;
        6..7: begin
          if CallArea19=7 then begin
            IemsArea2 := 0;
            for CallArea4 := 1 to PbFiArea3 do begin
              if PWord(DialArea27View[CallArea4])^<>0 then begin
                inc(IemsArea2);
              end;
            end;
          end else begin
            IemsArea2 := 1;
          end;
          if IemsArea2>0 then begin
            rewrite(Temp3, 247);                                      { Start a new file. }
            NodeArea7 := ioresult;
            if NodeArea7=0 then begin
              if CallArea19=6 then begin
                for CallArea4 := CallArea14 to CallArea15 do begin
                  {$I+}write(Temp8, PFields7(DialArea27View[CallArea4])^.f); {$I-}
                end;
              end else begin
                for CallArea4 := 1 to PbFiArea3 do begin
                  if PWord(DialArea27View[CallArea4])^<>0 then begin
                    {$I+}write(Temp8, PFields7(DialArea27View[CallArea4])^.f); {$I-}
                  end;
                end;
              end;
              close(Temp3);                                           { Release the file handle. }
              NodeArea7 := ioresult;
              if FidoArea8<>0 then begin
                PhoneUIClearSave(0);
              end;
              PbFiArea2 := PhonArea2;
              ModemEdUpdateModemEd9(PhonArea2);
              if PbFiArea2<>PhonArea2 then begin
                PhoneUISetSize;
                reset(Temp3, 247);
                if ioresult=0 then begin                              { Check the file operation. }
                  {$I+}while not eof(Temp3) and (PbFiArea3<500) do begin{$I-}
                    inc(PbFiArea3);
                    getmem(DialArea27View[PbFiArea3], 249);
                    PWord(DialArea27View[PbFiArea3])^ := 65535;
                    {$I+}read(Temp8, PFields7(DialArea27View[PbFiArea3])^.f); {$I-}
                  end;
                  {$I+}close(Temp3); {$I-}
                  {$I+}erase(Temp3); {$I-}
                  if PbFiArea3>=500 then begin
                    TermKeysUpdateTermKeys19('Phone book is full, not all copied', 1);
                  end;
                end;
              end;
            end else begin
              TermKeysUpdateTermKeys19('Dos error : '+FormatDialogsError(NodeArea7), 1);
            end;
          end else begin
            TermKeysUpdateTermKeys19('No entries has been tagged', 1);
          end;
        end;
      end;
      if CallArea19>1 then begin
        LastKey := 27;                                                { Check the keyboard input. }
      end;
    end;
  until LastKey=27;
  if CallArea14<1 then begin
    CallArea14 := 1;
  end;
  if CallArea15>PbFiArea3 then begin
    CallArea15 := PbFiArea3;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
  CloseWindow;
  UpdateWindows2;
end;


procedure UpdateClear;
var
  Value: byte;

begin
  Value := 3;
  CallArea := 0;
  UpdateWindows;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol+4, 1, char(CentreCol+39), char(25), UserArea31, UserArea32, 3, 0, HostArea11, ' Global edit ');
  UserArea95 := UserArea32;
  WriteAt(2, 1, 'Set Range (    -    )');
  WriteAt(2, 2, 'Only tagged');
  WriteAt(2, 3, 'Find/Replace baud');
  WriteAt(2, 4, 'Change baud rates');
  WriteAt(2, 5, 'Change device');
  WriteAt(2, 6, 'Auto login');
  WriteAt(2, 7, 'Download path');
  WriteAt(2, 8, 'Username');
  WriteAt(2, 9, 'Colors');
  WriteAt(2, 10, 'Terminal');
  WriteAt(2, 11, 'Dial prefix');
  WriteAt(2, 12, 'Dial suffix');
  WriteAt(2, 13, 'Tag entries in range');
  WriteAt(2, 14, 'Strip/Insert ''-'' in number');
  WriteAt(2, 15, 'Find/Tag');
  WriteAt(2, 16, 'Tag bad phonenumbers');
  WriteAt(2, 17, 'Tag all with password');
  WriteAt(2, 18, 'Copy password to range');
  WriteAt(2, 19, 'Clear last call');
  WriteAt(2, 20, 'Clear costs');
  WriteAt(2, 21, 'Clear time used');
  WriteAt(2, 22, 'Echo=Off, Strip=Off, BS=On');
  WriteAt(2, 23, 'Clear connects');
  UserArea95 := UserArea33;
  WriteAt(13, 1, NumberField(CallArea14, 4));
  WriteAt(18, 1, LongStr(CallArea15));
  WriteAt(30, 2, YesNo(boolean(CallArea)));
  WriteAt(30, 14, LongStr(word(Value)));
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^hG^n');                            { Select help for this screen. }
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 23, CallArea18, ord(UserArea34), 1, 0, 0);
    if LastKey<>27 then begin
      case CallArea18 of
        1: begin
          UserArea95 := UserArea33;
          SetuArea12 := DrawWinPick5(13, 1, ord(UserArea33), SetuArea20, 4, 500, CallArea14Count);
          if SetuArea12<>27 then begin
            SetuArea12 := DrawWinPick5(18, 1, ord(UserArea33), SetuArea20, 4, 500, CallArea15);
          end;
          if CallArea15>PbFiArea3 then begin
            CallArea15 := PbFiArea3;
          end;
          if CallArea14>CallArea15 then begin
            CallArea14 := CallArea15;
          end;
          UserArea95 := UserArea33;
          WriteAt(13, 1, NumberField(CallArea14, 4));
          WriteAt(18, 1, PadRight(LongStr(CallArea15), 4));
        end;
        2: begin
          ToggleYesNo(30, 2, CallArea);
        end;
        3: begin
          CallArea5 := ModeArea6;
          CallArea6 := ModeArea6;
          UpdateCallStat(60, CallArea5);
          if LastKey<>65535 then begin                                { Check the keyboard input. }
            UpdateCallStat(60, CallArea6);
            if (LastKey<>65535) and ConfirmChoice('Replace '+LongStr(CallArea5)+' with '+LongStr(CallArea6)+' ?', 0, 0)
  then
    begin
              for CallArea4 := CallArea14 to CallArea15 do begin
                if ((CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0)) and (PFields15(
    DialArea27View[CallArea4])^.f=CallArea5) then begin
                  PFields15(DialArea27View[CallArea4])^.f := CallArea6;
                end;
              end;
            end;
          end;
        end;
        4: begin
          SetuArea12 := ShowDialogs('Last connect or minimum baud rate', 'Minimum connect', 'Last connect', 0, 1);
          if SetuArea12<>0 then begin
            CallArea5 := ModeArea6;
            UpdateCallStat(60, CallArea5);
            { Check the keyboard input. }
            if (LastKey<>65535) and ConfirmChoice('Are you sure ?', 0, 0) then begin
              for CallArea4 := CallArea14 to CallArea15 do begin
                if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
                  if SetuArea12=1 then begin
                    move(CallArea5, PFields16(DialArea27View[CallArea4])^.f, 3);
                  end else begin
                    PFields15(DialArea27View[CallArea4])^.f := CallArea5;
                  end;
                end;
              end;
            end;
          end;
        end;
        5: begin
          FileArea14 := ExtPArea27;
          ShowDialogsDevice(50, FileArea14);
          { Check the keyboard input. }
          if (LastKey<>65535) and ConfirmChoice('Are you sure ?', 0, 0) then begin
            for CallArea4 := CallArea14 to CallArea15 do begin
              if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
                PFields17(DialArea27View[CallArea4])^.f := FileArea14;
              end;
            end;
          end;
        end;
        6: begin
          FileArea14 := chr(1);
          UpdateSelect(FileArea14);
          { Check the keyboard input. }
          if (LastKey<>27) and ConfirmChoice('Are you sure ?', 0, 0) then begin
            for CallArea4 := CallArea14 to CallArea15 do begin
              if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
                PFields18(DialArea27View[CallArea4])^.f := FileArea14;
              end;
            end;
          end;
        end;
        7: begin
          FileArea14 := chr(1);
          ModemEdUpdateDownload2(FileArea14);
          { Check the keyboard input. }
          if (LastKey<>27) and ConfirmChoice('Are you sure ?', 0, 0) then begin
            for CallArea4 := CallArea14 to CallArea15 do begin
              if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
                PFields19(DialArea27View[CallArea4])^.f := FileArea14;
              end;
            end;
          end;
        end;
        8: begin
          FileArea14 := IemsArea11;
          if (UserProfGetUser(FileArea14)<>27) and ConfirmChoice('Are you sure ?', 0, 0) then begin
            for CallArea4 := CallArea14 to CallArea15 do begin
              if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
                PFields20(DialArea27View[CallArea4])^.f := FileArea14;
              end;
            end;
          end;
        end;
        9: begin
          FileArea14 := ProtArea16;
          SetuArea12 := GetWindows3(55, 6, ord(UserArea31), UserArea32, ord(HostArea11), FileArea14);
          if (SetuArea12<>27) and ConfirmChoice('Are you sure ?', 0, 0) then begin
            for CallArea4 := CallArea14 to CallArea15 do begin
              if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
                PFields21(DialArea27View[CallArea4])^.f := FileArea14;
              end;
            end;
          end;
        end;
        10: begin
          FileArea14 := StarArea27;
          ModemEdUpdateTerminal2(FileArea14);
          { Check the keyboard input. }
          if (LastKey<>27) and ConfirmChoice('Are you sure ?', 0, 0) then begin
            for CallArea4 := CallArea14 to CallArea15 do begin
              if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
                PFields22(DialArea27View[CallArea4])^.f := FileArea14;
              end;
            end;
          end;
        end;
        11: begin
          FileArea14 := chr(1);
          ModemEdUpdateDial3(FileArea14);
          { Check the keyboard input. }
          if (LastKey<>27) and ConfirmChoice('Are you sure ?', 0, 0) then begin
            for CallArea4 := CallArea14 to CallArea15 do begin
              if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
                PFields23(DialArea27View[CallArea4])^.f := FileArea14;
              end;
            end;
          end;
        end;
        12: begin
          FileArea14 := chr(1);
          ModemEdUpdateDial4(FileArea14);
          { Check the keyboard input. }
          if (LastKey<>27) and ConfirmChoice('Are you sure ?', 0, 0) then begin
            for CallArea4 := CallArea14 to CallArea15 do begin
              if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
                PFields24(DialArea27View[CallArea4])^.f := FileArea14;
              end;
            end;
          end;
        end;
        13: begin
          for CallArea4 := CallArea14 to CallArea15 do begin
            PWord(DialArea27View[CallArea4])^ := 65535;
          end;
        end;
        14: begin
          SetuArea12 := DrawWinPick3(30, 14, ord(UserArea33), SetuArea20, 2, 20, Value);
          if (SetuArea12<>27) and ConfirmChoice('Are you sure ?', 0, 0) then begin
            for CallArea4 := CallArea14 to CallArea15 do begin
              if ((CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0)) and (PFields25(
  DialArea27View[CallArea4])^.f<>0) then
    begin
                PFields26(DialArea27View[CallArea4])^.f := TrimChars(PFields26(DialArea27View[CallArea4])^.f, [45]);
                if Value>0 then begin
                  { Insert the text at the requested position. }
                  insert('-', PFields26(DialArea27View[CallArea4])^.f, Value);
                end;
              end;
            end;
          end;
        end;
        15: begin
          PbFiArea2Ch := chr(0);
          if TermKeysGetTermKeys31(PbFiArea2, 'Search', 1) then begin
            PbFiArea2 := UpdateApmiApmo4(PbFiArea2);
            for CallArea4 := CallArea14 to CallArea15 do begin
              { Locate the text in the string. }
              if (pos(PbFiArea2, UpdateApmiApmo4(PFields7(DialArea27View[CallArea4])^.f))<>0) or ((pos(PbFiArea2,
  UpdateApmiApmo4(PFields26(
    DialArea27View[CallArea4])^.f))<>0) or ((pos(PbFiArea2, UpdateApmiApmo4(PFields27(DialArea27View[CallArea4])^.f))<>0)
  or ((pos(PbFiArea2, UpdateApmiApmo4(
    PFields28(DialArea27View[CallArea4])^.f))<>0) or (pos(PbFiArea2, UpdateApmiApmo4(PFields29(
  DialArea27View[CallArea4])^.f))<>0)))) then begin
                PWord(DialArea27View[CallArea4])^ := 65535;
              end;
            end;
          end;
        end;
        16: begin
          for CallArea4 := CallArea14 to CallArea15 do begin
            PWord(DialArea27View[CallArea4])^ := 65535;
            for SetuArea12 := 1 to PFields25(DialArea27View[CallArea4])^.f do begin
              if PFields30(DialArea27View[CallArea4])^.f[SetuArea12] in [48..57] then begin
                PWord(DialArea27View[CallArea4])^ := 0;
              end;
            end;
          end;
        end;
        17: begin
          for CallArea4 := CallArea14 to CallArea15 do begin
            if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
              if PFields31(DialArea27View[CallArea4])^.f<>0 then begin
                PWord(DialArea27View[CallArea4])^ := 65535;
              end else begin
                PWord(DialArea27View[CallArea4])^ := 0;
              end;
            end;
          end;
        end;
        18: begin
          PbFiArea2Ch := chr(0);
          SetDialogsPassword(PbFiArea2);
          UserArea7 := 0;
          repeat
            SetuArea12 := TermKeysGetTermKeys30(PbFiArea2, 'Password', 24, SetuArea);
          until (SetuArea12=27) or DialogsAllocBufferPassword(PbFiArea2, 255, 1);
          UserArea7 := 1;
          if (SetuArea12<>27) and ((SetuArea12<>65535) and ConfirmChoice('Are you sure ?', 0, 0)) then begin
            FidoArea9 := true;
            for CallArea4 := CallArea14 to CallArea15 do begin
              if ((CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0)) and (PFields31(
  DialArea27View[CallArea4])^.f<>0) then
    begin
                FidoArea9 := false;
              end;
            end;
            if not FidoArea9 then begin
              FidoArea9 := ConfirmChoice('WARNING. Some of the password are used. Are you still sure ?', 0, 0);
            end;
            if FidoArea9 then begin
              for CallArea4 := CallArea14 to CallArea15 do begin
                if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
                  PFields27(DialArea27View[CallArea4])^.f := PbFiArea2;
                end;
              end;
            end;
          end;
        end;
        19: begin
          if ConfirmChoice('Are you sure ?', 0, 0) then begin
            for CallArea4 := CallArea14 to CallArea15 do begin
              PFields8(DialArea27View[CallArea4])^.f := 0;
              PFields9(DialArea27View[CallArea4])^.f := 0;
            end;
          end;
        end;
        20: begin
          if ConfirmChoice('Are you sure ?', 0, 0) then begin
            for CallArea4 := CallArea14 to CallArea15 do begin
              if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
                PFields3(DialArea27View[CallArea4])^.f := 0;
                PFields6(DialArea27View[CallArea4])^.f := 0;
              end;
            end;
          end;
        end;
        21: begin
          if ConfirmChoice('Are you sure ?', 0, 0) then begin
            for CallArea4 := CallArea14 to CallArea15 do begin
              if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
                PFields2(DialArea27View[CallArea4])^.f := 0;
              end;
            end;
          end;
        end;
        22: begin
          if ConfirmChoice('Are you sure ?', 0, 0) then begin
            for CallArea4 := CallArea14 to CallArea15 do begin
              if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
                PFields32(DialArea27View[CallArea4])^.f := 0;
                PFields33(DialArea27View[CallArea4])^.f := 0;
                PFields34(DialArea27View[CallArea4])^.f := 1;
              end;
            end;
          end;
        end;
        23: begin
          if ConfirmChoice('Are you sure ?', 0, 0) then begin
            for CallArea4 := CallArea14 to CallArea15 do begin
              if (CallArea=0) or (CallArea<>0) and (PWord(DialArea27View[CallArea4])^<>0) then begin
                PFields(DialArea27View[CallArea4])^.f := 0;
              end;
            end;
          end;
        end;
      end;
      if CallArea18>2 then begin
        LastKey := 27;                                                { Check the keyboard input. }
      end else begin
        LastKey := 0;
      end;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
  UpdateWindows2;
end;


procedure UpdateSelect(var Arg10);

begin
  CallArea4 := 16;
  while (CallArea4>0) and (CnstArea71View[CallArea4].a=0) do begin
    dec(CallArea4);
  end;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 3, char(CentreCol+40), char(CallArea4+5), UserArea31, UserArea32, 3, 0, HostArea11,
  ' Select autologin method ');
  WriteColourAt(69, CallArea4+1+1, UserArea31, ModeArea3+' E Edit '+ModeArea2);
  ColourRect(70, CallArea4+1+1, 77, CallArea4+1+1, ord(HostArea11));
  UserArea95 := UserArea33;
  WriteAt(2, 1, 'Autologin disabled');
  for SetuArea12 := 1 to CallArea4 do begin
    WriteAt(2, SetuArea12+1, CnstArea71View2[SetuArea12]);
    WriteAt(40, SetuArea12+1, CnstArea72View[SetuArea12]);
  end;
  FileArea14 := char(byte(Arg10)+1);
  if ord(FileArea14)>CallArea4+1 then begin
    FileArea14 := char(CallArea4+1);
  end;
  SetuArea9 := 0;
  for SetuArea12 := 1 to 16 do begin
    if CnstArea71View[SetuArea12].a=0 then begin
      CnstArea2View[SetuArea12+1] := false;
    end;
  end;
  SetHelpTopic('LOGINSCR.HLP', '');                                   { Select help for this screen. }
  UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
  repeat
    ModeArea := 1;
    ModeArea36 := 69;
    SetHelpTopic('USERSSET.HLP', '');
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, CallArea4+1, FileArea14, ord(UserArea34), 1, 0, 0);
    if LastKey=13 then begin
      byte(Arg10) := ord(FileArea14)-1;
    end else if (LastKey=69) and (FileArea14>#1) then begin
      { Check the keyboard input. }
      LastKey := WinPickGetWinPick22(40, ord(FileArea14), UserArea33, char(SetuArea20), 38, CnstArea72View[ord(
  FileArea14)-1], SetuArea);
      LastKey := 0;
    end;
  until (LastKey=27) or (LastKey=13);
  CloseWindow;
end;

end.
