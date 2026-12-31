{ Phonebook copy/search, cost report. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit CallStat;
interface
uses TTypes;
function PadCallStat(Arg: word): string;
procedure CallStatUpdate(Arg: byte; var Arg2);
procedure RunCallStat2;
procedure CallStatUpdate2;
procedure CallStatUpdate3;
procedure CallStatUpdate4(var Arg);
implementation
uses Dos, Overlay, TermCnst, TermVars, Config, TermHelp, Dialogs, RegInfo, PhoneIO, TermUtil, PhoneBk, TermEng, WinPick,
  Windows, MenuFmt, StrUtil, Calendar;
type
  TBlock21=record case byte of 0: (p: array[0..32] of byte; v: array[0..1] of byte) end; PField=^TBlock21;
var
  ConfBuf2View: ZSet absolute ConfBuf2;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  MonthNamesBuffer: array[0..1] of TStr9 absolute MonthNames;
  CallBufText: string absolute CallBuf;
  ConfTotal2Buffer: array[0..1] of longint absolute ConfTotal2;
  PhonFlag5View: TByteArray247 absolute PhonFlag5;
  HelpBufPtr: pointer absolute HelpBuf;
  ConfFlag5Buffer: array[0..1] of byte absolute ConfFlag5;
  PhonFlag12View: TStr30 absolute PhonFlag12;
  CallFlag2Buffer: array[0..1] of longint absolute CallFlag2;
  CallFlag2Buffer2: array[0..1] of TByteArray4 absolute CallFlag2;
  CallTotal2Value: byte absolute CallTotal2;
  CallPosnValue: byte absolute CallPosn;
  CallPosn2Value: byte absolute CallPosn2;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  DialTotalBuffer2: array[0..1] of pointer absolute DialTotal;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  Slot128: array[0..1] of record v: byte; f: array[1..40] of byte end absolute CallBuf2;
  CallBuf2Buffer: array[0..1] of TStr40 absolute CallBuf2;
  EmsiBuf3Buffer: array[0..1] of TStr40 absolute EmsiBuf3;
  CallNumValue: byte absolute CallNum;
  EmsiFlag6Word: word absolute EmsiFlag6;
  CallTotal3Value: byte absolute CallTotal3;
  CallTotal4Value: byte absolute CallTotal4;
  ImpoFlag8Text: string absolute ImpoFlag8;
  PhonNum5Value: byte absolute PhonNum5;
{ Pad call stat. }
function PadCallStat(Arg: word): string;
begin
  if MenuFlag<>0 then begin
    PadCallStat := PadRight(NumberField(Arg div 60, 2)+ZoneFlagView+ZeroPad(Arg mod 60, 2), 5)+' ';
  end else begin
    if (Arg div 60)>=12 then begin
      PadCallStat := PadRight(NumberField((Arg div 60) - 12, 2)+ZoneFlagView+ZeroPad(Arg mod 60, 2)+'p', 5);
    end else begin
      PadCallStat := PadRight(NumberField(Arg div 60, 2)+ZoneFlagView+ZeroPad(Arg mod 60, 2)+'a', 5);
    end;
  end;
end;
{ Window for BaudRate. }
procedure CallStatUpdate(Arg: byte; var Arg2);
var
  Val: byte;
  Val2: byte absolute Val;
begin
  OpenWindow(Arg, 2, Arg + 13, 24, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' BaudRate ');
  UserFlag50 := UserFlag9;
  for Arg := 1 to 21 do begin
    WriteAt(4, Arg, NumberField(ConfTotal2Buffer[Arg], 6));
  end;
  Val2 := 1;
  for Arg := 1 to 21 do begin
    if ConfTotal2Buffer[Arg]=longint(Arg2) then begin
      Val2 := Arg;
    end;
  end;
  if PickItem(1, 21, Val2, ConfFlag31, 1, 0, 0)=13 then begin
    longint(Arg2) := ConfTotal2Buffer[Val2];
  end else begin
    LastKey := 65535;
  end;
  CloseWindow;
end;
{ Run call stat. }
procedure RunCallStat2;
  { Write the text in the active window. }
  procedure DrawCallStat;
  begin
    UserFlag50 := SetuFlag10;
    WriteAt(41, 11, StrUtilDeleteText4((CallTotal3 + CallTotal) + CallTotal2));
    CallTotal4 := 0;
    for CallNum := 9 to 12 do begin
      inc(CallTotal4, CallFlag2Buffer[CallNum]);
    end;
    WriteAt(41, 13, StrUtilDeleteText4(CallTotal4 + CallTotal3));
    CallTotal4 := 0;
    for CallNum := 6 to 12 do begin
      inc(CallTotal4, CallFlag2Buffer[CallNum]);
    end;
    WriteAt(41, 15, StrUtilDeleteText4(CallTotal4 + CallTotal3));
    CallTotal4 := 0;
    for CallNum := 3 to 12 do begin
      inc(CallTotal4, CallFlag2Buffer[CallNum]);
    end;
    WriteAt(41, 17, StrUtilDeleteText4(CallTotal4 + CallTotal3));
    CallTotal4 := 0;
    for CallNum := 1 to 12 do begin
      inc(CallTotal4, CallFlag2Buffer[CallNum]);
    end;
    WriteAt(68, 23, StrUtilDeleteText4(CallTotal4 + CallTotal3));
  end;
  { Run call stat. }
  procedure RunCallStat;
    { Window for Other information. }
    function CallStatReadDatePhonebook(TCharArray1: byte; Val3: byte): string;
    begin
      CallStatReadDatePhonebook := '  '+PadRight(MonthNamesBuffer[TCharArray1], 13)+LongStr(CallNum2)+'   '+PadRight(
  CallArea, 6)+' '+
StrUtilDeleteText4(CallFlag2Buffer[Val3]);
    end;
  begin
    if StarFlag17=3 then begin
      ConfirmChoice('Would you like to generate a report ?', 0, 1);
      ConfirmChoice('Would you really, really like to generate a report ?', 0, 1);
      ShowDialogsConfiguration;
    end else begin
      ImpoFlag8Text := PhonArea2+PhonArea4+'.REP';
      if (ShowTermUtil3(ImpoFlag8Text, ' Filename for report (PRN) ', 0))<>0 then begin
        assign(PhonStream, ImpoFlag8Text);
        rewrite(PhonStream);
        FidoNum3 := ioresult;
        if FidoNum3=0 then begin
          writeln(PhonStream, #13#10+CentreText('Terminate report generated '+MenuFmtReadDate+' '+MenuFmtReadTime2, 40));
          writeln(PhonStream, RepeatChar(CallFlag3, 79)+#13#10);
          writeln(PhonStream, CentreText(PhonFlag12View, 40)+#13#10);
          writeln(PhonStream, CentreText(TrimRight(RegistrationLine(1, 0)), 40));
          writeln(PhonStream, CentreText(TrimRight(RegistrationLine(2, 0)), 40));
          writeln(PhonStream, CentreText(TrimRight(RegistrationLine(3, 0)), 40));
          writeln(PhonStream, CentreText(TrimRight(RegistrationLine(4, 0)), 40)+#13#10);
          writeln(PhonStream, RepeatChar(CallFlag3, 79)+#13#10);
          CallTotal5 := 0;
          for CallNum := 0 to PhonPosn do begin
            inc(CallTotal5, PWordAt227(DialTotalBuffer[CallNum])^.v);
          end;
          writeln(PhonStream, '  Total connects    :     '+NumberField(CallTotal5, 9));
          CallTotal6 := 0;
          for CallNum := 0 to PhonPosn do begin
            inc(CallTotal6, PLongAt229(DialTotalBuffer[CallNum])^.v);
          end;
          writeln(PhonStream, '  Total time used   :     '+PadTermEng(CallTotal6));
          CallTotal4 := 0;
          for CallNum := 0 to PhonPosn do begin
            inc(CallTotal4, PLongAt241(DialTotalBuffer[CallNum])^.v);
          end;
          writeln(PhonStream, '  Total costs used  : '+PadRight(CallArea, 5)+StrUtilDeleteText4(CallTotal4));
          if CallTotal5>0 then begin
            CallTotal7 := CallTotal4 div CallTotal5;
          end else begin
            CallTotal7 := 0;
          end;
          writeln(PhonStream, '  Average cost/call : '+PadRight(CallArea, 5)+StrUtilDeleteText4(CallTotal7));
          if CallTotal5>0 then begin
            CallTotal7 := CallTotal6 div CallTotal5;
          end else begin
            CallTotal7 := 0;
          end;
          writeln(PhonStream, '  Average time/call :     '+PadTermEng(CallTotal7));
          CallTotal6 := 0;
          for CallNum := 0 to PhonPosn do begin
            inc(CallTotal6, PLongAt237(DialTotalBuffer[CallNum])^.v);
          end;
          writeln(PhonStream, '  Download kb       :     '+NumberField(CallTotal6, 9));
          if CallTotal5>0 then begin
            CallTotal7 := CallTotal6 div CallTotal5;
          end else begin
            CallTotal7 := 0;
          end;
          writeln(PhonStream, '  Average dl/call   :     '+NumberField(CallTotal7, 9));
          CallTotal6 := 0;
          for CallNum := 0 to PhonPosn do begin
            inc(CallTotal6, PLongAt233(DialTotalBuffer[CallNum])^.v);
          end;
          writeln(PhonStream, '  Upload kb         :     '+NumberField(CallTotal6, 9));
          if CallTotal5>0 then begin
            CallTotal7 := CallTotal6 div CallTotal5;
          end else begin
            CallTotal7 := 0;
          end;
          writeln(PhonStream, '  Average ul/call   :     '+NumberField(CallTotal7, 9));
          writeln(PhonStream, #13#10+RepeatChar(CallFlag3, 79)+#13#10);
          writeln(PhonStream, '  Cost report: '#13#10);
          if CallNum3=12 then begin
            for CallNum := 1 to 11 do begin
              writeln(PhonStream, CallStatReadDatePhonebook(CallNumValue, CallNumValue));
            end;
          end else begin
            dec(CallNum2);
            for CallNum := CallNum3 + 1 to 12 do begin
              writeln(PhonStream, CallStatReadDatePhonebook(CallNumValue, CallNum - CallNum3));
            end;
            inc(CallNum2);
            for CallNum := 1 to CallNum3 - 1 do begin
              writeln(PhonStream, CallStatReadDatePhonebook(CallNumValue, (12 - CallNum3) + CallNum));
            end;
          end;
          CallTotal3 := 0;
          for CallNum := 1 to PhonPosn do begin
            CallTotal3 := CallTotal3 + (PLongAt245(DialTotalBuffer[CallNum])^.v);
          end;
          ImpoFlag8Text := '  '+PadRight(MonthNamesBuffer[CallNum3], 13)+LongStr(CallNum2)+'   '+PadRight(CallArea, 6)+
  ' ';
          writeln(PhonStream, ImpoFlag8Text+StrUtilDeleteText4(CallTotal3)+' (Phonebook)');
          writeln(PhonStream, ImpoFlag8Text+StrUtilDeleteText4(CallTotal2)+' (Pointsystem/manual)');
          writeln(PhonStream, '  '+RepeatChar(CallFlag3, 35));
          CallTotal4 := 0;
          for CallNum := 1 to 12 do begin
            inc(CallTotal4, CallFlag2Buffer[CallNum]);
          end;
          writeln(PhonStream, '  Total               '+PadRight(CallArea, 6)+' '+StrUtilDeleteText4(CallTotal4 +
  CallTotal3)+#13#10);
          writeln(PhonStream, '  Last 2 months       '+PadRight(CallArea, 6)+' '+StrUtilDeleteText4((CallTotal3 +
  CallTotal) +
CallTotal2));
          CallTotal4 := 0;
          for CallNum := 9 to 12 do begin
            inc(CallTotal4, CallFlag2Buffer[CallNum]);
          end;
          writeln(PhonStream, '  Last 3 months       '+PadRight(CallArea, 6)+' '+StrUtilDeleteText4(CallTotal4 +
  CallTotal3));
          CallTotal4 := 0;
          for CallNum := 6 to 12 do begin
            inc(CallTotal4, CallFlag2Buffer[CallNum]);
          end;
          writeln(PhonStream, '  Last 6 months       '+PadRight(CallArea, 6)+' '+StrUtilDeleteText4(CallTotal4 +
  CallTotal3));
          CallTotal4 := 0;
          for CallNum := 3 to 12 do begin
            inc(CallTotal4, CallFlag2Buffer[CallNum]);
          end;
          writeln(PhonStream, '  Last 9 months       '+PadRight(CallArea, 6)+' '+StrUtilDeleteText4(CallTotal4 +
  CallTotal3));
          writeln(PhonStream, #13#10+RepeatChar(CallFlag3, 79)+#13#10);
          writeln(PhonStream, CentreText('Phonebook statistics', 40));
          writeln(PhonStream, CentreText('ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ', 40)+#13#10);
          writeln(PhonStream, 'System                         Last called     Connects  Time used   '+StrUtilCopyData(
TrimRight(CallArea), 10));
          writeln(PhonStream, RepeatChar(196, 79));
          CallTotal3 := 0;
          CallTotal4 := 0;
          CallTotal5 := 0;
          for CallNum := 0 to PhonPosn do begin
            inc(CallTotal3, PWordAt227(DialTotalBuffer[CallNum])^.v);
            inc(CallTotal4, PLongAt229(DialTotalBuffer[CallNum])^.v);
            inc(CallTotal5, PLongAt241(DialTotalBuffer[CallNum])^.v);
            if CallNum=0 then begin
              ImpoFlag8Text := 'Pointsystem/Manual dialing';
            end else begin
              ImpoFlag8Text := PText255At2(DialTotalBuffer[CallNum])^.v;
            end;
            write(PhonStream, PadRight(ImpoFlag8Text, 31));
            if (PWordAt223(DialTotalBuffer[CallNum])^.v)=0 then begin
              write(PhonStream, RepeatChar(32, 16));
            end else begin
              DaysToDate(PWordAt223(DialTotalBuffer[CallNum])^.v, PhonNum5Value);
              write(PhonStream, NumberField(PhonNum7, 2)+'-'+MonthAbbrevBuffer[PhonNum6]+'-'+NumberField(PhonNum5, 2)+' '+
  PadCallStat(
PWordAt225(DialTotalBuffer[CallNum])^.v));
            end;
            writeln(PhonStream, NumberField(PWordAt227(DialTotalBuffer[CallNum])^.v, 8)+'  '+PadTermEng(PLongAt229(
DialTotalBuffer[CallNum])^.v)+'     '+StrUtilDeleteText4(PLongAt241(DialTotalBuffer[CallNum])^.v));
            if CallNum=0 then begin
              writeln(PhonStream, RepeatChar(196, 79));
            end;
          end;
          writeln(PhonStream, RepeatChar(CallFlag3, 79));
          writeln(PhonStream, PadRight('Total', 47)+NumberField(CallTotal3, 8)+'  '+PadTermEng(CallTotal4)+'     '+
  StrUtilDeleteText4(
CallTotal5)+#13#10);
          close(PhonStream);
          FidoNum3 := ioresult;
          if FidoNum3=0 then begin
            ShowErrorMessage('Report has been generated', 1);
          end else begin
            ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
          end;
        end else begin
          ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
        end;
      end;
    end;
  end;
begin
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Other information ');
  UserFlag50 := ConfFlag30;
  for CallNum := 1 to 23 do begin
    WriteAt(22, CallNumValue, '³');
  end;
  WriteAt(22, 0, chr(UserFlag3));
  WriteAt(22, 24, chr(UserFlag4));
  WriteAt(0, 5, 'Ã'+RepeatChar(196, 78)+'´');
  PutCellChar(22, 5, 197);
  WriteColourAt(58, 22, FileFlag14, RepeatChar(196, 18));
  DrawWindows(29, 9, 50, 18, ConfFlag30, 1, 1);
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'Phonebook comment');
  WriteAt(2, 1, 'Phonebook comment');
  WriteAt(2, 2, 'Total connects');
  WriteAt(2, 3, 'Total time used');
  WriteAt(2, 4, 'Total transfered');
  WriteAt(36, 7, 'C O S T    S T A T I S T I C S');
  WriteAt(24, 4, 'Upload kb:             Download kb:');
  WriteAt(2, 7, 'Generate report');
  getdate(CallNum2, CallNum3, StarNum3, PhonNum4);                      { Read the system date. }
  if CallNum3=12 then begin
    for CallNum := 1 to 12 do begin
      WriteAt(2, CallNum + 8, PadRight(MonthNamesBuffer[CallNum], 13)+LongStr(CallNum2));
    end;
    WriteAt(2, 21, PadRight(CallBufText, 13)+LongStr(CallNum2));
  end else begin
    for CallNum := CallNum3 + 1 to 12 do begin
      WriteAt(2, (CallNum + 8) - CallNum3, PadRight(MonthNamesBuffer[CallNum], 13)+LongStr(CallNum2 - 1));
    end;
    for CallNum := 1 to CallNum3 do begin
      WriteAt(2, (CallNum + 8) + (12 - CallNum3), PadRight(MonthNamesBuffer[CallNum], 13)+LongStr(CallNum2));
    end;
    WriteAt(2, 21, PadRight(MonthNamesBuffer[CallNum3], 13)+LongStr(CallNum2));
  end;
  WriteAt(31, 10, 'Last 2 months');
  WriteAt(31, 11, CallArea);
  WriteAt(31, 12, 'Last 3 months');
  WriteAt(31, 13, CallArea);
  WriteAt(31, 14, 'Last 6 months');
  WriteAt(31, 15, CallArea);
  WriteAt(31, 16, 'Last 9 months');
  WriteAt(31, 17, CallArea);
  WriteAt(29, 20, 'Phonebook');
  WriteAt(29, 21, 'Manual+Pointsystem');
  WriteAt(2, 23, 'Total');
  for CallNum := 1 to 13 do begin
    WriteAt(58, CallNum + 8, CallArea);
  end;
  WriteAt(58, 23, CallArea);
  UserFlag50 := SetuFlag10;
  WriteAt(24, 1, PhonFlag12View);
  CallTotal3 := (((longint(PhonPosn) + 1) * 247) + 101) div 1024;
  WriteAt(65, 1, 'Size: '+LongStr(CallTotal3)+' kb');
  CallTotal3 := 0;
  for CallNum := 1 to PhonPosn do begin
    CallTotal3 := (PWordAt227(DialTotalBuffer[CallNum])^.v) + CallTotal3;
  end;
  WriteNumberAt(24, 2, CallTotal3);
  CallTotal3 := 0;
  for CallNum := 1 to PhonPosn do begin
    CallTotal3 := CallTotal3 + (PLongAt229(DialTotalBuffer[CallNum])^.v);
  end;
  WriteAt(24, 3, PadTermEng(CallTotal3));
  CallTotal3 := 0;
  for CallNum := 1 to PhonPosn do begin
    CallTotal3 := CallTotal3 + (PLongAt233(DialTotalBuffer[CallNum])^.v);
  end;
  WriteNumberAt(35, 4, CallTotal3);
  CallTotal3 := 0;
  for CallNum := 1 to PhonPosn do begin
    CallTotal3 := CallTotal3 + (PLongAt237(DialTotalBuffer[CallNum])^.v);
  end;
  WriteNumberAt(62, 4, CallTotal3);
  for CallNum := 1 to 11 do begin
    WriteAt(68, CallNum + 8, StrUtilDeleteText4(CallFlag2Buffer[CallNum]));
  end;
  CallTotal3 := 0;
  for CallNum := 1 to PhonPosn do begin
    CallTotal3 := CallTotal3 + (PLongAt245(DialTotalBuffer[CallNum])^.v);
  end;
  WriteAt(68, 20, StrUtilDeleteText4(CallTotal3));
  WriteAt(68, 21, StrUtilDeleteText4(CallTotal2));
  DrawCallStat;
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^hO^n');                              { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    ConfFlag2 := 0;
    for CallNum := 2 to 8 do begin
      ConfFlag5Buffer[CallNum] := 0;
    end;
    ConfFlag10 := 1;
    LastKey := PickItem(1, 21, CallFlag6, ConfFlag31, 1, 21, 0);
    if LastKey<>27 then begin
      case CallFlag6 of
        1: begin
          SetuNum4 := GetTermEng3(24, 1, 30, PhonFlag12View);
        end;
        7: begin
          RunCallStat;
        end;
        9..19: begin
          SetuNum4 := DrawWinPick7(68, CallFlag6, SetuFlag10, SetuFlag11, 8, 99999999, CallFlag2Buffer2[CallFlag6 - 8]);
          DrawCallStat;
        end;
        20: begin
          TimeTermUtil4('This field is a total of all phone entries this month', 30, 1);
        end;
        21: begin
          SetuNum4 := DrawWinPick7(68, CallFlag6, SetuFlag10, SetuFlag11, 8, 99999999, CallTotal2Value);
          DrawCallStat;
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;
{ Window for Copy/Move menu. }
procedure CallStatUpdate2;
var
  Buf194: array[1..128] of byte;
  Temp: file absolute Buf194;
  Temp2: FByte absolute Buf194;
begin
  ShowTermUtil4;
  OpenWindow(CentreCol + 5, 2, CentreCol + 38, 10, ConfFlag30, UserFlag9, 3, 2, HostFlag27, ' Copy/Move menu ');
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'Set Range (    -    )');
  WriteAt(2, 2, 'Copy range  -=>');
  WriteAt(2, 3, 'Move range  -=>');
  WriteAt(2, 4, 'Copy tagged -=>');
  WriteAt(2, 5, 'Move tagged -=>');
  WriteAt(2, 6, 'Copy range  -=> Other book');
  WriteAt(2, 7, 'Copy tagged -=> Other book');
  UserFlag50 := SetuFlag10;
  WriteAt(13, 1, NumberField(CallPosn, 4));
  WriteAt(18, 1, LongStr(CallPosn2));
  assign(Temp, 'TERMINAT.TMP');
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^hC^n');
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 7, CallFlag5, ConfFlag31, 1, 0, 0);
    if LastKey<>27 then begin
      case CallFlag5 of
        1: begin
          UserFlag50 := SetuFlag10;
          SetuNum4 := DrawWinPick5(13, 1, SetuFlag10, SetuFlag11, 4, 500, CallPosnValue);
          if SetuNum4<>27 then begin
            SetuNum4 := DrawWinPick5(18, 1, SetuFlag10, SetuFlag11, 4, 500, CallPosn2Value);
          end;
          if CallPosn2>PhonPosn then begin
            CallPosn2 := PhonPosn;
          end;
          if CallPosn>CallPosn2 then begin
            CallPosn := CallPosn2;
          end;
          UserFlag50 := SetuFlag10;
          WriteAt(13, 1, NumberField(CallPosn, 4));
          WriteAt(18, 1, PadRight(LongStr(CallPosn2), 4));
        end;
        2..5: begin
          CallNum := 0;
          SetuNum4 := DrawWinPick4(18, CallFlag5, SetuFlag10, SetuFlag11, 3, PhonPosn + 1, CallNumValue);
          if (SetuNum4<>27) and (CallNum>0) then begin
            rewrite(Temp, 247);
            FidoNum3 := ioresult;
            if FidoNum3=0 then begin
              if (CallFlag5 in [2, 4]) and (((CallPosn2 - CallPosn) + PhonPosn)>500) then begin
                ShowErrorMessage('Not room in phonebook', 1);
              end else begin
                if CallFlag5 in [2..3] then begin
                  for SetuNum4 := CallPosn2 downto CallPosn do begin
                    {$I+}write(Temp2, POctetAt2(DialTotalBuffer[SetuNum4])^.v); {$I-}
                  end;
                  if CallFlag5=3 then begin
                    for SetuNum4 := CallPosn2 downto CallPosn do begin
                      PhoneBkFreeBuffer(SetuNum4);
                    end;
                  end;
                end else begin
                  for SetuNum4 := PhonPosn downto 1 do begin
                    if (PWordAt02(DialTotalBuffer[SetuNum4])^)<>0 then begin
                      {$I+}write(Temp2, POctetAt2(DialTotalBuffer[SetuNum4])^.v); {$I-}
                    end;
                  end;
                  if CallFlag5=5 then begin
                    for SetuNum4 := PhonPosn downto 1 do begin
                      if (PWordAt02(DialTotalBuffer[SetuNum4])^)<>0 then begin
                        PhoneBkFreeBuffer(SetuNum4);
                      end;
                    end;
                  end;
                end;
                reset(Temp, 247);
                {$I+}while (byte(eof(Temp)))=0 do begin{$I-}
                  {$I+}read(Temp2, PhonFlag5); {$I-}
                  PhoneBkAllocBuffer(CallNum, PhonFlag5View);
                end;
                {$I+}close(Temp); {$I-}
                {$I+}erase(Temp); {$I-}
              end;
            end;
          end;
        end;
        6..7: begin
          if CallFlag5=7 then begin
            EmsiFlag6Word := 0;
            for CallNum := 1 to PhonPosn do begin
              if (PWordAt02(DialTotalBuffer[CallNum])^)<>0 then begin
                inc(EmsiFlag6Word);
              end;
            end;
          end else begin
            EmsiFlag6Word := 1;
          end;
          if EmsiFlag6Word>0 then begin
            rewrite(Temp, 247);
            FidoNum3 := ioresult;
            if FidoNum3=0 then begin
              if CallFlag5=6 then begin
                for CallNum := CallPosn to CallPosn2 do begin
                  {$I+}write(Temp2, POctetAt2(DialTotalBuffer[CallNum])^.v); {$I-}
                end;
              end else begin
                for CallNum := 1 to PhonPosn do begin
                  if (PWordAt02(DialTotalBuffer[CallNum])^)<>0 then begin
                    {$I+}write(Temp2, POctetAt2(DialTotalBuffer[CallNum])^.v); {$I-}
                  end;
                end;
              end;
              {$I+}close(Temp); {$I-}
              if FidoFlag27<>0 then begin
                PhoneIOWriteBlockPhonebook(0);
              end;
              ImpoFlag8Text := PhonArea4;
              RunConfig2(PhonArea4);
              if ImpoFlag8Text<>PhonArea4 then begin
                PhoneIOReadBlockPhonebook;
                reset(Temp, 247);
                if ioresult=0 then begin
                  {$I+}while ((byte(eof(Temp)))=0) and (PhonPosn<500) do begin{$I-}
                    {$I+}inc(PhonPosn); {$I-}
                    getmem(DialTotalBuffer2[PhonPosn], 249);            { Allocate the work area. }
                    PWordAt02(DialTotalBuffer[PhonPosn])^ := 65535;
                    {$I+}read(Temp2, POctetAt2(DialTotalBuffer[PhonPosn])^.v); {$I-}
                  end;
                  {$I+}close(Temp); {$I-}
                  {$I+}erase(Temp); {$I-}
                  if PhonPosn>=500 then begin
                    ShowErrorMessage('Phone book is full, not all copied', 1);
                  end;
                end;
              end;
            end else begin
              ShowErrorMessage('Dos error : '+FormatDialogsError(FidoNum3), 1);
            end;
          end else begin
            ShowErrorMessage('No entries has been tagged', 1);
          end;
        end;
      end;
      if CallFlag5>1 then begin
        LastKey := 27;
      end;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
  CloseTermUtil;
end;
{ Window for Global edit. }
procedure CallStatUpdate3;
var
  Val: byte;
  Val2: byte absolute Val;
begin
  Val2 := 3;
  CallFlag := 0;
  ShowTermUtil4;
  OpenWindow(CentreCol + 4, 1, CentreCol + 39, 25, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Global edit ');
  UserFlag50 := UserFlag9;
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
  UserFlag50 := SetuFlag10;
  WriteAt(13, 1, NumberField(CallPosn, 4));
  WriteAt(18, 1, LongStr(CallPosn2));
  WriteAt(30, 2, YesNo(CallFlag));
  WriteAt(30, 14, LongStr(Val2));
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^hG^n');                              { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 23, CallFlag4, ConfFlag31, 1, 0, 0);
    if LastKey<>27 then begin
      case CallFlag4 of
        1: begin
          UserFlag50 := SetuFlag10;
          SetuNum4 := DrawWinPick5(13, 1, SetuFlag10, SetuFlag11, 4, 500, CallPosnValue);
          if SetuNum4<>27 then begin
            SetuNum4 := DrawWinPick5(18, 1, SetuFlag10, SetuFlag11, 4, 500, CallPosn2Value);
          end;
          if CallPosn2>PhonPosn then begin
            CallPosn2 := PhonPosn;
          end;
          if CallPosn>CallPosn2 then begin
            CallPosn := CallPosn2;
          end;
          UserFlag50 := SetuFlag10;
          WriteAt(13, 1, NumberField(CallPosn, 4));
          WriteAt(18, 1, PadRight(LongStr(CallPosn2), 4));
        end;
        2: begin
          ToggleYesNo(30, 2, CallFlag);
        end;
        3: begin
          CallTotal3 := ConfTotal5;
          CallTotal4 := ConfTotal5;
          CallStatUpdate(60, CallTotal3Value);
          if LastKey<>65535 then begin
            CallStatUpdate(60, CallTotal4Value);
            if (LastKey<>65535) and ((ConfirmChoice('Replace '+LongStr(CallTotal3)+' with '+LongStr(CallTotal4)+' ?', 0,
0))<>0) then begin
              for CallNum := CallPosn to CallPosn2 do begin
                if ((CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0))) and ((PLongAt59(
DialTotalBuffer[CallNum])^.v)=CallTotal3) then begin
                  PLongAt59(DialTotalBuffer[CallNum])^.v := CallTotal4;
                end;
              end;
            end;
          end;
        end;
        4: begin
          CallTotal3 := ConfTotal5;
          CallStatUpdate(60, CallTotal3Value);
          if (LastKey<>65535) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for CallNum := CallPosn to CallPosn2 do begin
              if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
                PLongAt59(DialTotalBuffer[CallNum])^.v := CallTotal3;
              end;
            end;
          end;
        end;
        5: begin
          FileFlag32 := XferFlag22;
          ShowDialogsDevice(50, FileFlag32);
          if (LastKey<>65535) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for CallNum := CallPosn to CallPosn2 do begin
              if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
                POctetAt58(DialTotalBuffer[CallNum])^.v := FileFlag32;
              end;
            end;
          end;
        end;
        6: begin
          FileFlag32 := 1;
          CallStatUpdate4(FileFlag32);
          if (LastKey<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for CallNum := CallPosn to CallPosn2 do begin
              if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
                POctetAt190(DialTotalBuffer[CallNum])^.v := FileFlag32;
              end;
            end;
          end;
        end;
        7: begin
          FileFlag32 := 1;
          ShowConfigDownload(FileFlag32);
          if (LastKey<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for CallNum := CallPosn to CallPosn2 do begin
              if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
                POctetAt191(DialTotalBuffer[CallNum])^.v := FileFlag32;
              end;
            end;
          end;
        end;
        8: begin
          FileFlag32 := KeysFlag16;
          if (ShowPhoneBkUser(FileFlag32)<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for CallNum := CallPosn to CallPosn2 do begin
              if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
                POctetAt107(DialTotalBuffer[CallNum])^.v := FileFlag32;
              end;
            end;
          end;
        end;
        9: begin
          FileFlag32 := TranFlag10;
          SetuNum4 := RunWindows6(55, 6, ConfFlag30, UserFlag9, HostFlag27, FileFlag32);
          if (SetuNum4<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for CallNum := CallPosn to CallPosn2 do begin
              if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
                POctetAt222(DialTotalBuffer[CallNum])^.v := FileFlag32;
              end;
            end;
          end;
        end;
        10: begin
          FileFlag32 := StarFlag26;
          ShowConfigTerminal(FileFlag32, 0, 1);
          if (LastKey<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for CallNum := CallPosn to CallPosn2 do begin
              if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
                POctetAt75(DialTotalBuffer[CallNum])^.v := FileFlag32;
              end;
            end;
          end;
        end;
        11: begin
          FileFlag32 := 1;
          ShowConfigDial(FileFlag32);
          if (LastKey<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for CallNum := CallPosn to CallPosn2 do begin
              if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
                POctetAt77(DialTotalBuffer[CallNum])^.v := FileFlag32;
              end;
            end;
          end;
        end;
        12: begin
          FileFlag32 := 1;
          ShowConfigDial2(FileFlag32);
          if (LastKey<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for CallNum := CallPosn to CallPosn2 do begin
              if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
                POctetAt76(DialTotalBuffer[CallNum])^.v := FileFlag32;
              end;
            end;
          end;
        end;
        13: begin
          for CallNum := CallPosn to CallPosn2 do begin
            PWordAt02(DialTotalBuffer[CallNum])^ := 65535;
          end;
        end;
        14: begin
          SetuNum4 := DrawWinPick3(30, 14, SetuFlag10, SetuFlag11, 2, 20, Val2);
          if (SetuNum4<>27) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            for CallNum := CallPosn to CallPosn2 do begin
              if ((CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0))) and ((POctetAt33(
DialTotalBuffer[CallNum])^.v)<>0) then begin
                PText24At33(DialTotalBuffer[CallNum])^.v := TrimChars(PText255At33(DialTotalBuffer[CallNum])^.v, [45]);
                if Val2>0 then begin
                  insert('-', PText24At33(DialTotalBuffer[CallNum])^.v, Val2);
                end;
              end;
            end;
          end;
        end;
        15: begin
          ImpoFlag8 := 0;
          if ShowTermUtil3(ImpoFlag8Text, 'Search', 1)<>0 then begin
            ImpoFlag8Text := UpperString(ImpoFlag8Text);
            for CallNum := CallPosn to CallPosn2 do begin
              if ((pos(ImpoFlag8Text, UpperString(PText255At2(DialTotalBuffer[CallNum])^.v)))<>0) or ((pos(ImpoFlag8Text,
  UpperString(
PText255At33(DialTotalBuffer[CallNum])^.v)))<>0) or ((pos(ImpoFlag8Text, UpperString(PText255At78(
  DialTotalBuffer[CallNum])^.v)))<>0) or ((
pos(ImpoFlag8Text, UpperString(PText255At108(DialTotalBuffer[CallNum])^.v)))<>0) or ((pos(ImpoFlag8Text, UpperString(
  PText255At149(
DialTotalBuffer[CallNum])^.v)))<>0) then begin
                PWordAt02(DialTotalBuffer[CallNum])^ := 65535;
              end;
            end;
          end;
        end;
        16: begin
          for CallNum := CallPosn to CallPosn2 do begin
            PWordAt02(DialTotalBuffer[CallNum])^ := 65535;
            for SetuNum4 := 1 to POctetAt33(DialTotalBuffer[CallNum])^.v do begin
              if (PField(DialTotalBuffer[CallNum])^.v[SetuNum4]) in [48..57] then begin
                PWordAt02(DialTotalBuffer[CallNum])^ := 0;
              end;
            end;
          end;
        end;
        17: begin
          for CallNum := CallPosn to CallPosn2 do begin
            if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
              if (POctetAt78(DialTotalBuffer[CallNum])^.v)<>0 then begin
                PWordAt02(DialTotalBuffer[CallNum])^ := 65535;
              end else begin
                PWordAt02(DialTotalBuffer[CallNum])^ := 0;
              end;
            end;
          end;
        end;
        18: begin
          ImpoFlag8 := 0;
          SetDialogsPassword(ImpoFlag8Text);
          UserFlag2 := 0;
          repeat
            SetuNum4 := ShowTermUtil2(ImpoFlag8Text, 'Password', 24, ConfBuf2View);
          until (SetuNum4=27) or (DialogsAllocBufferPassword(ImpoFlag8Text, 255)<>0);
          UserFlag2 := 1;
          if (SetuNum4<>27) and (SetuNum4<>65535) and (ConfirmChoice('Are you sure ?', 0, 0)<>0) then begin
            FidoFlag25 := 1;
            for CallNum := CallPosn to CallPosn2 do begin
              if ((CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0))) and ((POctetAt78(
DialTotalBuffer[CallNum])^.v)<>0) then begin
                FidoFlag25 := 0;
              end;
            end;
            if FidoFlag25=0 then begin
              FidoFlag25 := ConfirmChoice('WARNING. Some of the password are used. Are you still sure ?', 0, 0);
            end;
            if FidoFlag25<>0 then begin
              for CallNum := CallPosn to CallPosn2 do begin
                if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
                  PText24At78(DialTotalBuffer[CallNum])^.v := ImpoFlag8Text;
                end;
              end;
            end;
          end;
        end;
        19: begin
          if ConfirmChoice('Are you sure ?', 0, 0)<>0 then begin
            for CallNum := CallPosn to CallPosn2 do begin
              PWordAt223(DialTotalBuffer[CallNum])^.v := 0;
              PWordAt225(DialTotalBuffer[CallNum])^.v := 0;
            end;
          end;
        end;
        20: begin
          if ConfirmChoice('Are you sure ?', 0, 0)<>0 then begin
            for CallNum := CallPosn to CallPosn2 do begin
              if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
                PLongAt241(DialTotalBuffer[CallNum])^.v := 0;
                PLongAt245(DialTotalBuffer[CallNum])^.v := 0;
              end;
            end;
          end;
        end;
        21: begin
          if ConfirmChoice('Are you sure ?', 0, 0)<>0 then begin
            for CallNum := CallPosn to CallPosn2 do begin
              if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
                PLongAt229(DialTotalBuffer[CallNum])^.v := 0;
              end;
            end;
          end;
        end;
        22: begin
          if ConfirmChoice('Are you sure ?', 0, 0)<>0 then begin
            for CallNum := CallPosn to CallPosn2 do begin
              if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
                POctetAt219(DialTotalBuffer[CallNum])^.v := 0;
                POctetAt220(DialTotalBuffer[CallNum])^.v := 0;
                POctetAt221(DialTotalBuffer[CallNum])^.v := 1;
              end;
            end;
          end;
        end;
        23: begin
          if ConfirmChoice('Are you sure ?', 0, 0)<>0 then begin
            for CallNum := CallPosn to CallPosn2 do begin
              if (CallFlag=0) or ((CallFlag<>0) and ((PWordAt02(DialTotalBuffer[CallNum])^)<>0)) then begin
                PWordAt227(DialTotalBuffer[CallNum])^.v := 0;
              end;
            end;
          end;
        end;
      end;
      if CallFlag4>2 then begin
        LastKey := 27;
      end else begin
        LastKey := 0;
      end;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
  CloseTermUtil;
end;
{ Window for Select autologin method. }
procedure CallStatUpdate4(var Arg);
begin
  CallNum := 16;
  while (CallNum>0) and (Slot128[CallNum].v=0) do begin
    dec(CallNum);
  end;
  OpenWindow(CentreCol - 39, 3, CentreCol + 40, CallNum + 5, ConfFlag30, UserFlag9, 1, 0, HostFlag27,
  ' Select autologin method ');
  WriteColourAt(68, CallNum + 2, HostFlag27, ' E Edit ');
  UserFlag50 := SetuFlag10;
  WriteAt(2, 1, 'Autologin disabled');
  for SetuNum4 := 1 to CallNum do begin
    WriteAt(2, SetuNum4 + 1, CallBuf2Buffer[SetuNum4]);
    WriteAt(40, SetuNum4 + 1, EmsiBuf3Buffer[SetuNum4]);
  end;
  FileFlag32 := byte(Arg) + 1;
  if FileFlag32>(CallNum + 1) then begin
    FileFlag32 := CallNum + 1;
  end;
  ConfFlag2 := 0;
  for SetuNum4 := 1 to 16 do begin
    if Slot128[SetuNum4].v=0 then begin
      ConfFlag5Buffer[SetuNum4 + 1] := 0;
    end;
  end;
  SetHelpTopic('LOGINSCR.HLP', '');
  HelpBufPtr := @ShowContextHelp;
  repeat
    ConfFlag3 := 1;
    ConfNum := 69;
    SetHelpTopic('USERSSET.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, CallNum + 1, FileFlag32, ConfFlag31, 1, 0, 0);
    if LastKey=13 then begin
      byte(Arg) := FileFlag32 - 1;
    end else begin
      if (LastKey=69) and (FileFlag32>1) then begin
        LastKey := RunWinPick4(40, FileFlag32, SetuFlag10, SetuFlag11, 38, EmsiBuf3Buffer[FileFlag32 - 1], ConfBuf2View);
        LastKey := 0;
      end;
    end;
  until (LastKey=27) or (LastKey=13);
  CloseWindow;
end;
end.
