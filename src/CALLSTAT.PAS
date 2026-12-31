{ Phonebook copy/search, cost report. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit CallStat;
interface
uses TTypes;
function PadCallStat(Arg: word): string;
procedure RunCallStat2;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, Dialogs, RegInfo, TermUtil, TermEng, WinPick, Windows, MenuFmt, StrUtil,
  Calendar;
var
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  MonthNamesBuffer: array[0..1] of TStr9 absolute MonthNames;
  DecemberNameText: string absolute DecemberName;
  HelpBufPtr: pointer absolute HelpBuf;
  ConfFlag4Buffer: array[0..1] of byte absolute ConfFlag4;
  PhonFlag18View: TStr30 absolute PhonFlag18;
  CallFlagBuffer: array[0..1] of longint absolute CallFlag;
  CallFlagBuffer2: array[0..1] of TByteArray4 absolute CallFlag;
  CallTotal2Value: byte absolute CallTotal2;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  FileNum19Value: byte absolute FileNum19;
  ImpoFlag7Text: string absolute ImpoFlag7;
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
{ Run call stat. }
procedure RunCallStat2;
  { Write the text in the active window. }
  procedure DrawCallStat;
  begin
    UserFlag51 := SetuFlag34;
    WriteAt(41, 11, StrUtilDeleteText4((CallTotal3 + CallTotal) + CallTotal2));
    CallTotal4 := 0;
    for FileNum19 := 9 to 12 do begin
      inc(CallTotal4, CallFlagBuffer[FileNum19]);
    end;
    WriteAt(41, 13, StrUtilDeleteText4(CallTotal4 + CallTotal3));
    CallTotal4 := 0;
    for FileNum19 := 6 to 12 do begin
      inc(CallTotal4, CallFlagBuffer[FileNum19]);
    end;
    WriteAt(41, 15, StrUtilDeleteText4(CallTotal4 + CallTotal3));
    CallTotal4 := 0;
    for FileNum19 := 3 to 12 do begin
      inc(CallTotal4, CallFlagBuffer[FileNum19]);
    end;
    WriteAt(41, 17, StrUtilDeleteText4(CallTotal4 + CallTotal3));
    CallTotal4 := 0;
    for FileNum19 := 1 to 12 do begin
      inc(CallTotal4, CallFlagBuffer[FileNum19]);
    end;
    WriteAt(68, 23, StrUtilDeleteText4(CallTotal4 + CallTotal3));
  end;
  { Run call stat. }
  procedure RunCallStat;
    { Window for Other information. }
    function CallStatReadDatePhonebook(TCharArray1: byte; Val: byte): string;
    begin
      CallStatReadDatePhonebook := '  '+PadRight(MonthNamesBuffer[TCharArray1], 13)+LongStr(CallNum)+'   '+PadRight(CallArea,
  6)+' '+
StrUtilDeleteText4(CallFlagBuffer[Val]);
    end;
  begin
    if StarFlag16=3 then begin
      ConfirmChoice('Would you like to generate a report ?', 0, 1);
      ConfirmChoice('Would you really, really like to generate a report ?', 0, 1);
      ShowDialogsConfiguration;
    end else begin
      ImpoFlag7Text := PhonArea2+PhonArea4+'.REP';
      if (ShowTermUtil3(ImpoFlag7Text, ' Filename for report (PRN) ', 0))<>0 then begin
        assign(FidoStream, ImpoFlag7Text);
        rewrite(FidoStream);
        FidoNum3 := ioresult;
        if FidoNum3=0 then begin
          writeln(FidoStream, #13#10+CentreText('Terminate report generated '+MenuFmtReadDate+' '+MenuFmtReadTime2, 40));
          writeln(FidoStream, RepeatChar(CallFlag2, 79)+#13#10);
          writeln(FidoStream, CentreText(PhonFlag18View, 40)+#13#10);
          writeln(FidoStream, CentreText(TrimRight(RegistrationLine(1, 0)), 40));
          writeln(FidoStream, CentreText(TrimRight(RegistrationLine(2, 0)), 40));
          writeln(FidoStream, CentreText(TrimRight(RegistrationLine(3, 0)), 40));
          writeln(FidoStream, CentreText(TrimRight(RegistrationLine(4, 0)), 40)+#13#10);
          writeln(FidoStream, RepeatChar(CallFlag2, 79)+#13#10);
          CallTotal5 := 0;
          for FileNum19 := 0 to PhonPosn do begin
            inc(CallTotal5, PWordAt227(DialTotalBuffer[FileNum19])^.v);
          end;
          writeln(FidoStream, '  Total connects    :     '+NumberField(CallTotal5, 9));
          CallTotal6 := 0;
          for FileNum19 := 0 to PhonPosn do begin
            inc(CallTotal6, PLongAt229(DialTotalBuffer[FileNum19])^.v);
          end;
          writeln(FidoStream, '  Total time used   :     '+PadTermEng(CallTotal6));
          CallTotal4 := 0;
          for FileNum19 := 0 to PhonPosn do begin
            inc(CallTotal4, PLongAt241(DialTotalBuffer[FileNum19])^.v);
          end;
          writeln(FidoStream, '  Total costs used  : '+PadRight(CallArea, 5)+StrUtilDeleteText4(CallTotal4));
          if CallTotal5>0 then begin
            CallTotal7 := CallTotal4 div CallTotal5;
          end else begin
            CallTotal7 := 0;
          end;
          writeln(FidoStream, '  Average cost/call : '+PadRight(CallArea, 5)+StrUtilDeleteText4(CallTotal7));
          if CallTotal5>0 then begin
            CallTotal7 := CallTotal6 div CallTotal5;
          end else begin
            CallTotal7 := 0;
          end;
          writeln(FidoStream, '  Average time/call :     '+PadTermEng(CallTotal7));
          CallTotal6 := 0;
          for FileNum19 := 0 to PhonPosn do begin
            inc(CallTotal6, PLongAt237(DialTotalBuffer[FileNum19])^.v);
          end;
          writeln(FidoStream, '  Download kb       :     '+NumberField(CallTotal6, 9));
          if CallTotal5>0 then begin
            CallTotal7 := CallTotal6 div CallTotal5;
          end else begin
            CallTotal7 := 0;
          end;
          writeln(FidoStream, '  Average dl/call   :     '+NumberField(CallTotal7, 9));
          CallTotal6 := 0;
          for FileNum19 := 0 to PhonPosn do begin
            inc(CallTotal6, PLongAt233(DialTotalBuffer[FileNum19])^.v);
          end;
          writeln(FidoStream, '  Upload kb         :     '+NumberField(CallTotal6, 9));
          if CallTotal5>0 then begin
            CallTotal7 := CallTotal6 div CallTotal5;
          end else begin
            CallTotal7 := 0;
          end;
          writeln(FidoStream, '  Average ul/call   :     '+NumberField(CallTotal7, 9));
          writeln(FidoStream, #13#10+RepeatChar(CallFlag2, 79)+#13#10);
          writeln(FidoStream, '  Cost report: '#13#10);
          if CallNum2=12 then begin
            for FileNum19 := 1 to 11 do begin
              writeln(FidoStream, CallStatReadDatePhonebook(FileNum19Value, FileNum19Value));
            end;
          end else begin
            dec(CallNum);
            for FileNum19 := CallNum2 + 1 to 12 do begin
              writeln(FidoStream, CallStatReadDatePhonebook(FileNum19Value, FileNum19 - CallNum2));
            end;
            inc(CallNum);
            for FileNum19 := 1 to CallNum2 - 1 do begin
              writeln(FidoStream, CallStatReadDatePhonebook(FileNum19Value, (12 - CallNum2) + FileNum19));
            end;
          end;
          CallTotal3 := 0;
          for FileNum19 := 1 to PhonPosn do begin
            CallTotal3 := CallTotal3 + (PLongAt245(DialTotalBuffer[FileNum19])^.v);
          end;
          ImpoFlag7Text := '  '+PadRight(MonthNamesBuffer[CallNum2], 13)+LongStr(CallNum)+'   '+PadRight(CallArea, 6)+' ';
          writeln(FidoStream, ImpoFlag7Text+StrUtilDeleteText4(CallTotal3)+' (Phonebook)');
          writeln(FidoStream, ImpoFlag7Text+StrUtilDeleteText4(CallTotal2)+' (Pointsystem/manual)');
          writeln(FidoStream, '  '+RepeatChar(CallFlag2, 35));
          CallTotal4 := 0;
          for FileNum19 := 1 to 12 do begin
            inc(CallTotal4, CallFlagBuffer[FileNum19]);
          end;
          writeln(FidoStream, '  Total               '+PadRight(CallArea, 6)+' '+StrUtilDeleteText4(CallTotal4 +
  CallTotal3)+#13#10);
          writeln(FidoStream, '  Last 2 months       '+PadRight(CallArea, 6)+' '+StrUtilDeleteText4((CallTotal3 +
  CallTotal) +
CallTotal2));
          CallTotal4 := 0;
          for FileNum19 := 9 to 12 do begin
            inc(CallTotal4, CallFlagBuffer[FileNum19]);
          end;
          writeln(FidoStream, '  Last 3 months       '+PadRight(CallArea, 6)+' '+StrUtilDeleteText4(CallTotal4 +
  CallTotal3));
          CallTotal4 := 0;
          for FileNum19 := 6 to 12 do begin
            inc(CallTotal4, CallFlagBuffer[FileNum19]);
          end;
          writeln(FidoStream, '  Last 6 months       '+PadRight(CallArea, 6)+' '+StrUtilDeleteText4(CallTotal4 +
  CallTotal3));
          CallTotal4 := 0;
          for FileNum19 := 3 to 12 do begin
            inc(CallTotal4, CallFlagBuffer[FileNum19]);
          end;
          writeln(FidoStream, '  Last 9 months       '+PadRight(CallArea, 6)+' '+StrUtilDeleteText4(CallTotal4 +
  CallTotal3));
          writeln(FidoStream, #13#10+RepeatChar(CallFlag2, 79)+#13#10);
          writeln(FidoStream, CentreText('Phonebook statistics', 40));
          writeln(FidoStream, CentreText('ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ', 40)+#13#10);
          writeln(FidoStream, 'System                         Last called     Connects  Time used   '+StrUtilCopyData(
TrimRight(CallArea), 10));
          writeln(FidoStream, RepeatChar(196, 79));
          CallTotal3 := 0;
          CallTotal4 := 0;
          CallTotal5 := 0;
          for FileNum19 := 0 to PhonPosn do begin
            inc(CallTotal3, PWordAt227(DialTotalBuffer[FileNum19])^.v);
            inc(CallTotal4, PLongAt229(DialTotalBuffer[FileNum19])^.v);
            inc(CallTotal5, PLongAt241(DialTotalBuffer[FileNum19])^.v);
            if FileNum19=0 then begin
              ImpoFlag7Text := 'Pointsystem/Manual dialing';
            end else begin
              ImpoFlag7Text := PText255At2(DialTotalBuffer[FileNum19])^.v;
            end;
            write(FidoStream, PadRight(ImpoFlag7Text, 31));
            if (PWordAt223(DialTotalBuffer[FileNum19])^.v)=0 then begin
              write(FidoStream, RepeatChar(32, 16));
            end else begin
              DaysToDate(PWordAt223(DialTotalBuffer[FileNum19])^.v, PhonNum5Value);
              write(FidoStream, NumberField(PhonNum7, 2)+'-'+MonthAbbrevBuffer[PhonNum6]+'-'+NumberField(PhonNum5, 2)+' '+
  PadCallStat(
PWordAt225(DialTotalBuffer[FileNum19])^.v));
            end;
            writeln(FidoStream, NumberField(PWordAt227(DialTotalBuffer[FileNum19])^.v, 8)+'  '+PadTermEng(PLongAt229(
DialTotalBuffer[FileNum19])^.v)+'     '+StrUtilDeleteText4(PLongAt241(DialTotalBuffer[FileNum19])^.v));
            if FileNum19=0 then begin
              writeln(FidoStream, RepeatChar(196, 79));
            end;
          end;
          writeln(FidoStream, RepeatChar(CallFlag2, 79));
          writeln(FidoStream, PadRight('Total', 47)+NumberField(CallTotal3, 8)+'  '+PadTermEng(CallTotal4)+'     '+
  StrUtilDeleteText4(
CallTotal5)+#13#10);
          close(FidoStream);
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
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Other information ');
  UserFlag51 := SetuFlag31;
  for FileNum19 := 1 to 23 do begin
    WriteAt(22, FileNum19Value, '³');
  end;
  WriteAt(22, 0, chr(UserFlag3));
  WriteAt(22, 24, chr(UserFlag4));
  WriteAt(0, 5, 'Ã'+RepeatChar(196, 78)+'´');
  PutCellChar(22, 5, 197);
  WriteColourAt(58, 22, FileFlag16, RepeatChar(196, 18));
  DrawWindows(29, 9, 50, 18, SetuFlag31, 1, 1);
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Phonebook comment');
  WriteAt(2, 1, 'Phonebook comment');
  WriteAt(2, 2, 'Total connects');
  WriteAt(2, 3, 'Total time used');
  WriteAt(2, 4, 'Total transfered');
  WriteAt(36, 7, 'C O S T    S T A T I S T I C S');
  WriteAt(24, 4, 'Upload kb:             Download kb:');
  WriteAt(2, 7, 'Generate report');
  getdate(CallNum, CallNum2, StarNum2, PhonNum4);                       { Read the system date. }
  if CallNum2=12 then begin
    for FileNum19 := 1 to 12 do begin
      WriteAt(2, FileNum19 + 8, PadRight(MonthNamesBuffer[FileNum19], 13)+LongStr(CallNum));
    end;
    WriteAt(2, 21, PadRight(DecemberNameText, 13)+LongStr(CallNum));
  end else begin
    for FileNum19 := CallNum2 + 1 to 12 do begin
      WriteAt(2, (FileNum19 + 8) - CallNum2, PadRight(MonthNamesBuffer[FileNum19], 13)+LongStr(CallNum - 1));
    end;
    for FileNum19 := 1 to CallNum2 do begin
      WriteAt(2, (FileNum19 + 8) + (12 - CallNum2), PadRight(MonthNamesBuffer[FileNum19], 13)+LongStr(CallNum));
    end;
    WriteAt(2, 21, PadRight(MonthNamesBuffer[CallNum2], 13)+LongStr(CallNum));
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
  for FileNum19 := 1 to 13 do begin
    WriteAt(58, FileNum19 + 8, CallArea);
  end;
  WriteAt(58, 23, CallArea);
  UserFlag51 := SetuFlag34;
  WriteAt(24, 1, PhonFlag18View);
  CallTotal3 := (((longint(PhonPosn) + 1) * 247) + 101) div 1024;
  WriteAt(65, 1, 'Size: '+LongStr(CallTotal3)+' kb');
  CallTotal3 := 0;
  for FileNum19 := 1 to PhonPosn do begin
    CallTotal3 := (PWordAt227(DialTotalBuffer[FileNum19])^.v) + CallTotal3;
  end;
  WriteNumberAt(24, 2, CallTotal3);
  CallTotal3 := 0;
  for FileNum19 := 1 to PhonPosn do begin
    CallTotal3 := CallTotal3 + (PLongAt229(DialTotalBuffer[FileNum19])^.v);
  end;
  WriteAt(24, 3, PadTermEng(CallTotal3));
  CallTotal3 := 0;
  for FileNum19 := 1 to PhonPosn do begin
    CallTotal3 := CallTotal3 + (PLongAt233(DialTotalBuffer[FileNum19])^.v);
  end;
  WriteNumberAt(35, 4, CallTotal3);
  CallTotal3 := 0;
  for FileNum19 := 1 to PhonPosn do begin
    CallTotal3 := CallTotal3 + (PLongAt237(DialTotalBuffer[FileNum19])^.v);
  end;
  WriteNumberAt(62, 4, CallTotal3);
  for FileNum19 := 1 to 11 do begin
    WriteAt(68, FileNum19 + 8, StrUtilDeleteText4(CallFlagBuffer[FileNum19]));
  end;
  CallTotal3 := 0;
  for FileNum19 := 1 to PhonPosn do begin
    CallTotal3 := CallTotal3 + (PLongAt245(DialTotalBuffer[FileNum19])^.v);
  end;
  WriteAt(68, 20, StrUtilDeleteText4(CallTotal3));
  WriteAt(68, 21, StrUtilDeleteText4(CallTotal2));
  DrawCallStat;
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^hO^n');                              { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    ConfFlag2 := 0;
    for FileNum19 := 2 to 8 do begin
      ConfFlag4Buffer[FileNum19] := 0;
    end;
    ConfFlag9 := 1;
    LastKey := PickItem(1, 21, CallFlag3, SetuFlag36, 1, 21, 0);
    if LastKey<>27 then begin
      case CallFlag3 of
        1: begin
          SetuNum5 := GetTermEng3(24, 1, 30, PhonFlag18View);
        end;
        7: begin
          RunCallStat;
        end;
        9..19: begin
          SetuNum5 := DrawWinPick7(68, CallFlag3, SetuFlag34, SetuFlag35, 8, 99999999, CallFlagBuffer2[CallFlag3 - 8]);
          DrawCallStat;
        end;
        20: begin
          TimeTermUtil4('This field is a total of all phone entries this month', 30, 1);
        end;
        21: begin
          SetuNum5 := DrawWinPick7(68, CallFlag3, SetuFlag34, SetuFlag35, 8, 99999999, CallTotal2Value);
          DrawCallStat;
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;
end.
