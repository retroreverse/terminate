{ Phonebook copy/search, cost report. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit CallStat;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function PadCallStat(Arg: integer): string;
procedure RunCallStat2;
implementation
uses HelpList, TermHelp, Dialogs, TermUtil, RegInfo, WinPick, Windows, MenuFmt, StrUtil, Calendar;
type
  TBlock10=record case byte of 0: (f: byte); 1: (x: array[1..10] of byte) end;
  TBlock4=record case byte of 0: (f: byte); 1: (x: array[1..4] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Filler: array[1..2] of byte; Temp: string);
    1: (Filler2: array[1..223] of byte; Idx: integer);
    2: (Filler3: array[1..225] of byte; Idx2: integer);
    3: (Filler4: array[1..227] of byte; Num7: word);
    4: (Filler5: array[1..229] of byte; Total: longint);
    5: (Filler6: array[1..233] of byte; Total2: longint);
    6: (Filler7: array[1..237] of byte; Total3: longint);
    7: (Filler8: array[1..241] of byte; Total4: longint);
    8: (Filler9: array[1..245] of byte; Total5: longint) end;
  PString=^string;
  PDataView=^TDataView;
var
  MonthNamesBuffer: array[0..6551] of TBlock10 absolute MonthNames;
  ConfFlag8Buffer: array[0..65519] of byte absolute ConfFlag8;
  MonthAbbrevBuffer: array[0..16379] of TBlock4 absolute MonthAbbrev;
  CallFlagBuffer: array[0..16379] of TBlock4 absolute CallFlag;
  CallFlagBuffer2: array[0..16379] of longint absolute CallFlag;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  ConfFlagValue: byte absolute ConfFlag;
  ConfFlag14Value: byte absolute ConfFlag14;
  CentreColValue: byte absolute CentreCol;
  SetuNum4Value: byte absolute SetuNum4;
  CallLong2Value: byte absolute CallLong2;
  DialFlag15Value: byte absolute DialFlag15;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  SetuFlag23Value: byte absolute SetuFlag23;
  InfoFlag165Value: byte absolute InfoFlag165;
  ConfNum7Value: byte absolute ConfNum7;
  FileFlag15Value: byte absolute FileFlag15;
  InfoNum27Value: byte absolute InfoNum27;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag3Ch: char absolute ConfFlag3;
  ConfFlag4Ch: char absolute ConfFlag4;
  LastKeyIndex: integer absolute LastKey;
  PhonNum6Index: integer absolute PhonNum6;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UINum17Index: integer absolute UINum17;
  HostNum2Index: integer absolute HostNum2;
  ExtPNumIndex: integer absolute ExtPNum;
  InfoNum24Index: integer absolute InfoNum24;
  PhonNum9Index: integer absolute PhonNum9;
  InfoNum28Index: integer absolute InfoNum28;
  CallLongCount: longint absolute CallLong;
  CallLong2Count: longint absolute CallLong2;
  HostNum2Count: longint absolute HostNum2;
  PhonLong17Count: longint absolute PhonLong17;
  DialLongCount: longint absolute DialLong;
  HostLong2Count: longint absolute HostLong2;
  CallLong3Count: longint absolute CallLong3;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  DecemberNameText: string absolute DecemberName;
  PhonBuf6View: TStr30 absolute PhonBuf6;
  PhonBuf6Text: string absolute PhonBuf6;
  InfoFlag29Text: string absolute InfoFlag29;
  InfoBuf64Text: string absolute InfoBuf64;
  UserBuf32Text: string absolute UserBuf32;
  FileFlag15Text: string absolute FileFlag15;
  PhonBuf15Text: string absolute PhonBuf15;
  DialBuf39File: text absolute DialBuf39;
  PhonNum6Word: word absolute PhonNum6;
  ConfNum7Word: word absolute ConfNum7;
  InfoNum24Word: word absolute InfoNum24;
  InfoNum25Word: word absolute InfoNum25;
  PhonNum9Word: word absolute PhonNum9;
  InfoNum26Word: word absolute InfoNum26;
  InfoNum27Word: word absolute InfoNum27;
  InfoBuf214Word: word absolute InfoBuf214;
{$F+}
{ Pad call stat. }
function PadCallStat(Arg: integer): string;
var Num8: word absolute Arg;
begin
  if (SetuNum4Value<>0) then
    PadCallStat := PadRight(NumberField((Num8 div 60), 2)+InfoFlag29Text+ZeroPad((Num8 mod 60), 2), 5)+' '
  else
  begin
    if ((Num8 div 60)>=12) then
      PadCallStat := PadRight(NumberField(((Num8 div 60) - 12), 2)+InfoFlag29Text+ZeroPad((Num8 mod 60), 2)+'p', 5)
    else
      PadCallStat := PadRight(NumberField((Num8 div 60), 2)+InfoFlag29Text+ZeroPad((Num8 mod 60), 2)+'a', 5);
  end;
end;
{ Run call stat. }
procedure RunCallStat2;
  { Write the text in the active window. }
  procedure DrawCallStat;
  begin
    MainFlag18Value := ConfFlag36Value;
    WriteAt(41, 11, StrUtilDeleteText4(((HostNum2Count + CallLongCount) + CallLong2Count)));
    PhonLong17Count := 0;
    for ConfNum7Index := 9 to 12 do
      inc(PhonLong17Count, CallFlagBuffer2[ConfNum7Index]);
    WriteAt(41, 13, StrUtilDeleteText4((PhonLong17Count + HostNum2Count)));
    PhonLong17Count := 0;
    for ConfNum7Index := 6 to 12 do
      inc(PhonLong17Count, CallFlagBuffer2[ConfNum7Index]);
    WriteAt(41, 15, StrUtilDeleteText4((PhonLong17Count + HostNum2Count)));
    PhonLong17Count := 0;
    for ConfNum7Index := 3 to 12 do
      inc(PhonLong17Count, CallFlagBuffer2[ConfNum7Index]);
    WriteAt(41, 17, StrUtilDeleteText4((PhonLong17Count + HostNum2Count)));
    PhonLong17Count := 0;
    for ConfNum7Index := 1 to 12 do
      inc(PhonLong17Count, CallFlagBuffer2[ConfNum7Index]);
    WriteAt(68, 23, StrUtilDeleteText4((PhonLong17Count + HostNum2Count)));
  end;
  { Run call stat. }
  procedure RunCallStat;
    { Window for Other information. }
    function CallStatReadDatePhonebook(RA: byte; Val: byte): string;
    begin
      CallStatReadDatePhonebook := '  '+PadRight(PString(@MonthNamesBuffer[RA].f)^, 13)+LongStr(InfoNum24Word)+'   '+
  PadRight(UserBuf32Text, 6)+' '+StrUtilDeleteText4(
  CallFlagBuffer2[Val]);
    end;
  begin
    InitRegInfo;
    if (DialFlag15Value=3) then
    begin
      ConfirmChoice('Would you like to generate a report ?', 0, 1);
      ConfirmChoice('Would you really, really like to generate a report ?', 0, 1);
      ShowDialogsConfiguration;
    end
    else
    begin
      FileFlag15Text := InfoBuf64Text+PhonBuf15Text+'.REP';
      if ShowTermUtil3(FileFlag15Value, ' Filename for report (PRN) ', 0) then
      begin
        assign(DialBuf39File, FileFlag15Text);
        rewrite(DialBuf39File);
        UINum17Index := ioresult;
        if (UINum17Index=0) then
        begin
          writeln(DialBuf39File, #13#10+CentreText('Terminate report generated '+MenuFmtReadDate+' '+MenuFmtReadTime2,
  40));
          writeln(DialBuf39File, RepeatChar(SetuFlag23Value, 79)+#13#10);
          writeln(DialBuf39File, CentreText(PhonBuf6Text, 40)+#13#10);
          writeln(DialBuf39File, CentreText(TrimRight(RegistrationLine(1, 0)), 40));
          writeln(DialBuf39File, CentreText(TrimRight(RegistrationLine(2, 0)), 40));
          writeln(DialBuf39File, CentreText(TrimRight(RegistrationLine(3, 0)), 40));
          writeln(DialBuf39File, CentreText(TrimRight(RegistrationLine(4, 0)), 40)+#13#10);
          writeln(DialBuf39File, RepeatChar(SetuFlag23Value, 79)+#13#10);
          DialLongCount := 0;
          for ConfNum7Word := 0 to PhonNum6Word do
            inc(DialLongCount, PDataView(PhonBuf9Buffer[ConfNum7Index])^.Num7);
          writeln(DialBuf39File, '  Total connects    :     '+NumberField(DialLongCount, 9));
          HostLong2Count := 0;
          for ConfNum7Word := 0 to PhonNum6Word do
            inc(HostLong2Count, PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total);
          writeln(DialBuf39File, '  Total time used   :     '+PadTermUtil(HostLong2Count));
          PhonLong17Count := 0;
          for ConfNum7Word := 0 to PhonNum6Word do
            inc(PhonLong17Count, PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total4);
          writeln(DialBuf39File, '  Total costs used  : '+PadRight(UserBuf32Text, 5)+StrUtilDeleteText4(PhonLong17Count));
          if (DialLongCount>0) then
            CallLong3Count := (PhonLong17Count div DialLongCount)
          else
            CallLong3Count := 0;
          writeln(DialBuf39File, '  Average cost/call : '+PadRight(UserBuf32Text, 5)+StrUtilDeleteText4(CallLong3Count));
          if (DialLongCount>0) then
            CallLong3Count := (HostLong2Count div DialLongCount)
          else
            CallLong3Count := 0;
          writeln(DialBuf39File, '  Average time/call :     '+PadTermUtil(CallLong3Count));
          HostLong2Count := 0;
          for ConfNum7Word := 0 to PhonNum6Word do
            inc(HostLong2Count, PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total3);
          writeln(DialBuf39File, '  Download kb       :     '+NumberField(HostLong2Count, 9));
          if (DialLongCount>0) then
            CallLong3Count := (HostLong2Count div DialLongCount)
          else
            CallLong3Count := 0;
          writeln(DialBuf39File, '  Average dl/call   :     '+NumberField(CallLong3Count, 9));
          HostLong2Count := 0;
          for ConfNum7Word := 0 to PhonNum6Word do
            inc(HostLong2Count, PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total2);
          writeln(DialBuf39File, '  Upload kb         :     '+NumberField(HostLong2Count, 9));
          if (DialLongCount>0) then
            CallLong3Count := (HostLong2Count div DialLongCount)
          else
            CallLong3Count := 0;
          writeln(DialBuf39File, '  Average ul/call   :     '+NumberField(CallLong3Count, 9));
          writeln(DialBuf39File, #13#10+RepeatChar(SetuFlag23Value, 79)+#13#10);
          writeln(DialBuf39File, '  Cost report: '#13#10);
          if (PhonNum9Index=12) then
          begin
            for ConfNum7Index := 1 to 11 do
              writeln(DialBuf39File, CallStatReadDatePhonebook(ConfNum7Value, ConfNum7Value));
          end
          else
          begin
            dec(InfoNum24Index);
            for ConfNum7Word := (PhonNum9Word + 1) to 12 do
              writeln(DialBuf39File, CallStatReadDatePhonebook(ConfNum7Value, (ConfNum7Index - PhonNum9Index)));
            inc(InfoNum24Index);
            for ConfNum7Word := 1 to (PhonNum9Word - 1) do
              writeln(DialBuf39File, CallStatReadDatePhonebook(ConfNum7Value, ((12 - PhonNum9Index) + ConfNum7Index)));
          end;
          HostNum2Count := 0;
          for ConfNum7Word := 1 to PhonNum6Word do
            HostNum2Count := (HostNum2Count + PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total5);
          FileFlag15Text := '  '+PadRight(PString(@MonthNamesBuffer[PhonNum9Index].f)^, 13)+LongStr(InfoNum24Word)+'   '+
  PadRight(UserBuf32Text, 6)+' ';
          writeln(DialBuf39File, FileFlag15Text+StrUtilDeleteText4(HostNum2Count)+' (Phonebook)');
          writeln(DialBuf39File, FileFlag15Text+StrUtilDeleteText4(CallLong2Count)+' (Pointsystem/manual)');
          writeln(DialBuf39File, '  '+RepeatChar(SetuFlag23Value, 35));
          PhonLong17Count := 0;
          for ConfNum7Index := 1 to 12 do
            inc(PhonLong17Count, CallFlagBuffer2[ConfNum7Index]);
          writeln(DialBuf39File, '  Total               '+PadRight(UserBuf32Text, 6)+' '+StrUtilDeleteText4((
  PhonLong17Count + HostNum2Count))+#13#10);
          writeln(DialBuf39File, '  Last 2 months       '+PadRight(UserBuf32Text, 6)+' '+StrUtilDeleteText4(((
  HostNum2Count + CallLongCount) + CallLong2Count)));
          PhonLong17Count := 0;
          for ConfNum7Index := 9 to 12 do
            inc(PhonLong17Count, CallFlagBuffer2[ConfNum7Index]);
          writeln(DialBuf39File, '  Last 3 months       '+PadRight(UserBuf32Text, 6)+' '+StrUtilDeleteText4((
  PhonLong17Count + HostNum2Count)));
          PhonLong17Count := 0;
          for ConfNum7Index := 6 to 12 do
            inc(PhonLong17Count, CallFlagBuffer2[ConfNum7Index]);
          writeln(DialBuf39File, '  Last 6 months       '+PadRight(UserBuf32Text, 6)+' '+StrUtilDeleteText4((
  PhonLong17Count + HostNum2Count)));
          PhonLong17Count := 0;
          for ConfNum7Index := 3 to 12 do
            inc(PhonLong17Count, CallFlagBuffer2[ConfNum7Index]);
          writeln(DialBuf39File, '  Last 9 months       '+PadRight(UserBuf32Text, 6)+' '+StrUtilDeleteText4((
  PhonLong17Count + HostNum2Count)));
          writeln(DialBuf39File, #13#10+RepeatChar(SetuFlag23Value, 79)+#13#10);
          writeln(DialBuf39File, CentreText('Phonebook statistics', 40));
          writeln(DialBuf39File, CentreText('ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ', 40)+#13#10);
          writeln(DialBuf39File, 'System                         Last called     Connects  Time used   '+StrUtilCopyData(
  TrimRight(
  UserBuf32Text), 10));
          writeln(DialBuf39File, RepeatChar(196, 79));
          HostNum2Count := 0;
          PhonLong17Count := 0;
          DialLongCount := 0;
          for ConfNum7Word := 0 to PhonNum6Word do
          begin
            inc(HostNum2Count, PDataView(PhonBuf9Buffer[ConfNum7Index])^.Num7);
            inc(PhonLong17Count, PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total);
            inc(DialLongCount, PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total4);
            if (ConfNum7Index=0) then
              FileFlag15Text := 'Pointsystem/Manual dialing'
            else
              FileFlag15Text := PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp;
            write(DialBuf39File, PadRight(FileFlag15Text, 31));
            if (PDataView(PhonBuf9Buffer[ConfNum7Index])^.Idx=0) then
              write(DialBuf39File, RepeatChar(32, 16))
            else
            begin
              DaysToDate(PDataView(PhonBuf9Buffer[ConfNum7Index])^.Idx, InfoNum27Value);
              write(DialBuf39File, NumberField(InfoBuf214Word, 2)+'-'+PString(@MonthAbbrevBuffer[InfoNum28Index].f)^+'-'+
  NumberField(InfoNum27Word, 2)+' '+PadCallStat(PDataView(
  PhonBuf9Buffer[ConfNum7Index])^.Idx2));
            end;
            writeln(DialBuf39File, NumberField(PDataView(PhonBuf9Buffer[ConfNum7Index])^.Num7, 8)+'  '+PadTermUtil(
  PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total)+'     '+
  StrUtilDeleteText4(PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total4));
            if (ConfNum7Index=0) then
              writeln(DialBuf39File, RepeatChar(196, 79));
          end;
          writeln(DialBuf39File, RepeatChar(SetuFlag23Value, 79));
          writeln(DialBuf39File, PadRight('Total', 47)+NumberField(HostNum2Count, 8)+'  '+PadTermUtil(PhonLong17Count)+
  '     '+StrUtilDeleteText4(DialLongCount)+
  #13#10);
          close(DialBuf39File);
          UINum17Index := ioresult;
          if (UINum17Index=0) then
            ShowErrorMessage('Report has been generated', 1)
          else
            ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
        end
        else
          ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
      end;
    end;
  end;
begin
  OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 25, ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value,
  ' Other information ');
  MainFlag18Value := ConfFlag33Value;
  for ConfNum7Index := 1 to 23 do
    WriteAt(22, ConfNum7Value, '³');
  WriteAt(22, 0, ConfFlag3Ch);
  WriteAt(22, 24, ConfFlag4Ch);
  WriteAt(0, 5, 'Ã'+RepeatChar(196, 78)+'´');
  PutCellChar(22, 5, 197);
  WriteColourAt(58, 22, ConfFlag37Value, RepeatChar(196, 18));
  DrawWindows(29, 9, 50, 18, ConfFlag33Value, 1, 1);
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Phonebook comment');
  WriteAt(2, 1, 'Phonebook comment');
  WriteAt(2, 2, 'Total connects');
  WriteAt(2, 3, 'Total time used');
  WriteAt(2, 4, 'Total transfered');
  WriteAt(36, 7, 'C O S T    S T A T I S T I C S');
  WriteAt(24, 4, 'Upload kb:             Download kb:');
  WriteAt(2, 7, 'Generate report');
  getdate(InfoNum24Word, PhonNum9Word, InfoNum25Word, InfoNum26Word);   { Read the system date. }
  if (PhonNum9Index=12) then
  begin
    for ConfNum7Index := 1 to 12 do
      WriteAt(2, (ConfNum7Index + 8), PadRight(PString(@MonthNamesBuffer[ConfNum7Index].f)^, 13)+LongStr(InfoNum24Word));
    WriteAt(2, 21, PadRight(DecemberNameText, 13)+LongStr(InfoNum24Word));
  end
  else
  begin
    for ConfNum7Word := (PhonNum9Word + 1) to 12 do
      WriteAt(2, ((ConfNum7Index + 8) - PhonNum9Index), PadRight(PString(@MonthNamesBuffer[ConfNum7Index].f)^, 13)+LongStr((
  InfoNum24Word - 1)));
    for ConfNum7Word := 1 to PhonNum9Word do
      WriteAt(2, ((ConfNum7Index + 8) + (12 - PhonNum9Index)), PadRight(PString(@MonthNamesBuffer[ConfNum7Index].f)^, 13)+
  LongStr(InfoNum24Word));
    WriteAt(2, 21, PadRight(PString(@MonthNamesBuffer[PhonNum9Index].f)^, 13)+LongStr(InfoNum24Word));
  end;
  WriteAt(31, 10, 'Last 2 months');
  WriteAt(31, 11, UserBuf32Text);
  WriteAt(31, 12, 'Last 3 months');
  WriteAt(31, 13, UserBuf32Text);
  WriteAt(31, 14, 'Last 6 months');
  WriteAt(31, 15, UserBuf32Text);
  WriteAt(31, 16, 'Last 9 months');
  WriteAt(31, 17, UserBuf32Text);
  WriteAt(29, 20, 'Phonebook');
  WriteAt(29, 21, 'Manual+Pointsystem');
  WriteAt(2, 23, 'Total');
  for ConfNum7Index := 1 to 13 do
    WriteAt(58, (ConfNum7Index + 8), UserBuf32Text);
  WriteAt(58, 23, UserBuf32Text);
  MainFlag18Value := ConfFlag36Value;
  WriteAt(24, 1, PhonBuf6Text);
  HostNum2Count := ((((longint(PhonNum6Index) + 1) * 247) + 101) div 1024);
  WriteAt(65, 1, 'Size: '+LongStr(HostNum2Count)+' kb');
  HostNum2Count := 0;
  for ConfNum7Word := 1 to PhonNum6Word do
    HostNum2Count := (PDataView(PhonBuf9Buffer[ConfNum7Index])^.Num7 + HostNum2Count);
  WriteNumberAt(24, 2, ExtPNumIndex, HostNum2Index);
  HostNum2Count := 0;
  for ConfNum7Word := 1 to PhonNum6Word do
    HostNum2Count := (HostNum2Count + PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total);
  WriteAt(24, 3, PadTermUtil(HostNum2Count));
  HostNum2Count := 0;
  for ConfNum7Word := 1 to PhonNum6Word do
    HostNum2Count := (HostNum2Count + PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total2);
  WriteNumberAt(35, 4, ExtPNumIndex, HostNum2Index);
  HostNum2Count := 0;
  for ConfNum7Word := 1 to PhonNum6Word do
    HostNum2Count := (HostNum2Count + PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total3);
  WriteNumberAt(62, 4, ExtPNumIndex, HostNum2Index);
  for ConfNum7Index := 1 to 11 do
    WriteAt(68, (ConfNum7Index + 8), StrUtilDeleteText4(CallFlagBuffer2[ConfNum7Index]));
  HostNum2Count := 0;
  for ConfNum7Word := 1 to PhonNum6Word do
    HostNum2Count := (HostNum2Count + PDataView(PhonBuf9Buffer[ConfNum7Index])^.Total5);
  WriteAt(68, 20, StrUtilDeleteText4(HostNum2Count));
  WriteAt(68, 21, StrUtilDeleteText4(CallLong2Count));
  DrawCallStat;
  repeat
    SetHelpTopic('PHONEBOO.HLP', '^bO^n');                              { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    ConfFlagValue := 0;
    for ConfNum7Index := 2 to 8 do
      ConfFlag8Buffer[ConfNum7Index] := 0;
    ConfFlag14Value := 1;
    LastKeyIndex := PickItem(1, 21, InfoFlag165Value, ConfFlag39Value, 1, 21, 0);
    if (LastKeyIndex<>27) then
    begin
      case InfoFlag165Value of
        1:
          ConfNum8Index := GetTermUtil(24, 1, 30, PhonBuf6View);
        7:
          RunCallStat;
        9..19:
        begin
          ConfNum8Index := DrawWinPick7(68, InfoFlag165Value, ConfFlag36Value, ConfFlag38Value, 8, 99999999,
  CallFlagBuffer[(InfoFlag165Value - 8)].f);
          DrawCallStat;
        end;
        20:
          TimeTermUtil('This field is a total of all phone entries this month', 30, 1);
        21:
        begin
          ConfNum8Index := DrawWinPick7(68, InfoFlag165Value, ConfFlag36Value, ConfFlag38Value, 8, 99999999,
  CallLong2Value);
          DrawCallStat;
        end;
      end;
      LastKeyIndex := 0;
    end;
  until (LastKeyIndex=27);
  LastKeyIndex := 0;
  CloseWindow;
end;
end.
