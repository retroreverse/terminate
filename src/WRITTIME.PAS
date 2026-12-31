{ Time display. }
{$G+,A+}
unit WritTime;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, DosUti31, Startup, PhoneUI, PbFiles, TermKeys,
  EntrUser, DosUti26, ColoSele, DosUti28, WritRese, StriMess, StriHelp;
type
  TItems = array[0..16249] of Longint;
  TItems2 = array[0..6499] of TStr9;
  TFields = record x: array[1..227] of Byte; v: Word end;
  TItems3 = array[0..16249] of Pointer;
  PFields = ^TFields;
  TFields2 = record x: array[1..229] of Byte; v: Longint end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..241] of Byte; v: Longint end;
  PFields3 = ^TFields3;
  TFields4 = record x: array[1..237] of Byte; v: Longint end;
  PFields4 = ^TFields4;
  TFields5 = record x: array[1..233] of Byte; v: Longint end;
  PFields5 = ^TFields5;
  TFields6 = record x: array[1..245] of Byte; v: Longint end;
  PFields6 = ^TFields6;
  TFields7 = record x: array[1..2] of Byte; v: String end;
  PFields7 = ^TFields7;
  TFields8 = record x: array[1..223] of Byte; v: Word end;
  PFields8 = ^TFields8;
  TItems4 = array[0..16249] of TStr3;
  TFields9 = record x: array[1..225] of Byte; v: Word end;
  PFields9 = ^TFields9;
  TItems5 = array[0..64999] of Byte;
  TItem = record v: Byte; x: array[1..3] of Byte end;
  TItems6 = array[0..16249] of TItem;
  TFields10 = record x: array[1..2] of Byte; v: Byte end;
  PFields10 = ^TFields10;
  PWord = ^Word;
  TFields11 = record x: array[1..59] of Byte; v: Longint end;
  PFields11 = ^TFields11;
  TFields12 = record x: array[1..63] of Byte; v: Byte end;
  PFields12 = ^TFields12;
  TFields13 = record x: array[1..58] of Byte; v: Byte end;
  PFields13 = ^TFields13;
  TFields14 = record x: array[1..190] of Byte; v: Byte end;
  PFields14 = ^TFields14;
  TFields15 = record x: array[1..191] of Byte; v: Byte end;
  PFields15 = ^TFields15;
  TFields16 = record x: array[1..107] of Byte; v: Byte end;
  PFields16 = ^TFields16;
  TFields17 = record x: array[1..222] of Byte; v: Byte end;
  PFields17 = ^TFields17;
  TFields18 = record x: array[1..75] of Byte; v: Byte end;
  PFields18 = ^TFields18;
  TFields19 = record x: array[1..77] of Byte; v: Byte end;
  PFields19 = ^TFields19;
  TFields20 = record x: array[1..76] of Byte; v: Byte end;
  PFields20 = ^TFields20;
  TFields21 = record x: array[1..33] of Byte; v: Byte end;
  PFields21 = ^TFields21;
  TFields22 = record x: array[1..33] of Byte; v: TStr24 end;
  PFields22 = ^TFields22;
  TFields23 = record x: array[1..33] of Byte; v: String end;
  PFields23 = ^TFields23;
  TFields24 = record x: array[1..78] of Byte; v: String end;
  PFields24 = ^TFields24;
  TFields25 = record x: array[1..108] of Byte; v: String end;
  PFields25 = ^TFields25;
  TFields26 = record x: array[1..149] of Byte; v: String end;
  PFields26 = ^TFields26;
  TItems7 = array[0..64966] of Byte;
  TFields27 = record x: array[1..33] of Byte; v: TItems7 end;
  PFields27 = ^TFields27;
  TFields28 = record x: array[1..78] of Byte; v: Byte end;
  PFields28 = ^TFields28;
  TFields29 = record x: array[1..78] of Byte; v: TStr24 end;
  PFields29 = ^TFields29;
  TFields30 = record x: array[1..241] of Byte; v: Pointer end;
  PFields30 = ^TFields30;
  TFields31 = record x: array[1..245] of Byte; v: Pointer end;
  PFields31 = ^TFields31;
  TFields32 = record x: array[1..229] of Byte; v: Pointer end;
  PFields32 = ^TFields32;
  TFields33 = record x: array[1..219] of Byte; v: Byte end;
  PFields33 = ^TFields33;
  TFields34 = record x: array[1..220] of Byte; v: Byte end;
  PFields34 = ^TFields34;
  TFields35 = record x: array[1..221] of Byte; v: Byte end;
  PFields35 = ^TFields35;
  TItem2 = record v: Byte; x: array[1..40] of Byte end;
  TItems8 = array[0..1584] of TItem2;
  TItems9 = array[0..1584] of TStr40;
var
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  WritArea42Ptr: Pointer absolute WritArea42;
  WritArea38Index: Integer absolute WritArea38;
  LogCArea2Text: String absolute LogCArea2;
  WritArea43Ptr: Pointer absolute WritArea43;
  WritArea44Ptr: Pointer absolute WritArea44;
  WritArea45Ptr: Pointer absolute WritArea45;
  WritArea38Value: Byte absolute WritArea38;
  WritArea41Ptr: Pointer absolute WritArea41;
  WritArea128Value: Byte absolute WritArea128;
  LogCArea3Index: Integer absolute LogCArea3;
  PbFiArea6Count: Longint absolute PbFiArea6;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  PbFiArea6Ptr: Pointer absolute PbFiArea6;
  WritArea94Value: Byte absolute WritArea94;
  WritArea95Index: Integer absolute WritArea95;
  WritArea96Index: Integer absolute WritArea96;
  WritArea95Value: Byte absolute WritArea95;
  WritArea96Value: Byte absolute WritArea96;
  WritArea96Word: Word absolute WritArea96;
  WritArea39Word: Word absolute WritArea39;
  PbFiArea2Value: Byte absolute PbFiArea2;
  HandlerWordsValue: Byte absolute HandlerWords;
  WritArea41Value: Byte absolute WritArea41;
  WritArea42Value: Byte absolute WritArea42;
  AllCharsView: TSet32 absolute AllChars;
  SetuArea9Index: Integer absolute SetuArea9;
  ConnectRatesView: TItems absolute ConnectRates;
  WritArea92View: TItems absolute WritArea92;
  MonthNamesView: TItems2 absolute MonthNames;
  PbFiArea8View: TItems3 absolute PbFiArea8;
  MonthAbbrevView: TItems4 absolute MonthAbbrev;
  ModeArea16View: TItems5 absolute ModeArea16;
  WritArea92View2: TItems6 absolute WritArea92;
  WritArea111View2: TItems8 absolute WritArea111;
  WritArea111View: TItems9 absolute WritArea111;
  DosUArea44View: TItems9 absolute DosUArea44;
procedure UpdateWritTime(Arg: Byte; var Arg2);
procedure WritTimeUpdateWritTime3;
procedure WritTimeWriteCopy;
procedure WritTimeUpdateClear;
procedure WritTimeUpdateSelect(var Arg2);
implementation

{$F+}
procedure UpdateWritTime(Arg: Byte; var Arg2);
var
  Value: Byte;
begin
  WriteMemory(Arg, 1, Arg + 13, 25, CostArea20, CostArea21, 3, 0, HostArea15, ' BaudRate ');
  CostArea99 := CostArea21;
  for Arg := 1 to 23 do
  begin
    ColoSeleUpdateColoSele14(4, Arg, StriMessGetStriMess(ConnectRatesView[Arg], 6));
  end;
  Value := 1;
  for Arg := 1 to 23 do
  begin
    if ConnectRatesView[Arg]=Longint(Arg2) then
    begin
      Value := Arg;
    end;
  end;
  if DosUti26ClearDosUti26(1, 23, Value, CostArea23, 1, 0, 0) = 13 then
  begin
    Longint(Arg2) := ConnectRatesView[Value];
  end
  else
  begin
    LastKey := 65535;                                                 { Check the keyboard input. }
  end;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure WritTimeUpdateWritTime3;
  {$F+}
  procedure WritTimeUpdateWritTime;
  begin
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(41, 11, StriMessGetStriMess43(WritArea41 + WritArea93 + WritArea94));
    WritArea42Ptr := nil;
    for WritArea38Index := 9 to 12 do
    begin
      Inc(WritArea42, WritArea92View[WritArea38]);
    end;
    ColoSeleUpdateColoSele14(41, 13, StriMessGetStriMess43(WritArea42 + WritArea41));
    WritArea42Ptr := nil;
    for WritArea38Index := 6 to 12 do
    begin
      Inc(WritArea42, WritArea92View[WritArea38]);
    end;
    ColoSeleUpdateColoSele14(41, 15, StriMessGetStriMess43(WritArea42 + WritArea41));
    WritArea42Ptr := nil;
    for WritArea38Index := 3 to 12 do
    begin
      Inc(WritArea42, WritArea92View[WritArea38]);
    end;
    ColoSeleUpdateColoSele14(41, 17, StriMessGetStriMess43(WritArea42 + WritArea41));
    WritArea42Ptr := nil;
    for WritArea38Index := 1 to 12 do
    begin
      Inc(WritArea42, WritArea92View[WritArea38]);
    end;
    ColoSeleUpdateColoSele14(68, 23, StriMessGetStriMess43(WritArea42 + WritArea41));
  end;

  {$F+}
  procedure WritTimeUpdateWritTime2;
    {$F+}
    function WritTimeWriteTime(cA: Byte; Value2: Byte): String;
    begin
      WritTimeWriteTime := '  '+StriMessClearStriMess(MonthNamesView[cA], 13)+StriMessGetStriMess2(WritArea31)+'   '+
  StriMessClearStriMess(WritArea112, 6)+' '+
StriMessGetStriMess43(WritArea92View[Value2]);
    end;

  begin
    if SetuArea7 = 139 then
    begin
      DialogsGetDialogs11('Would you like to generate a report ?', 0, 1);
      DialogsGetDialogs11('Would you really, really like to generate a report ?', 0, 1);
      DialogsUpdateMenu;
    end
    else
    begin
      LogCArea2Text := PbFiArea19+PbFiArea2+'.REP';
      if TermKeysGetTermKeys18(LogCArea2, ' Filename for report (PRN) ', 0) <> 0 then
      begin
        Assign(LogCArea20, LogCArea2Text);                            { Associate the file with its DOS name. }
        Rewrite(LogCArea20);
        KeysArea22 := IOResult;
        if KeysArea22 = 0 then
        begin
          WriteLn(LogCArea20, #13#10+StriMessGetStriMess9('Terminate report generated '+ReadDateDosUti28+' '+
  DosUti28ReadTimeDosUti282, 40));
          WriteLn(LogCArea20, ClearStriMess(WritArea104, 79)+#13#10);
          WriteLn(LogCArea20, StriMessGetStriMess9(WritArea91, 40)+#13#10);
          WriteLn(LogCArea20, StriMessGetStriMess9(StriMessGetStriMess17(StartupGetStartup2(1, 0)), 40));
          WriteLn(LogCArea20, StriMessGetStriMess9(StriMessGetStriMess17(StartupGetStartup2(2, 0)), 40));
          { Finish the output line. }
          WriteLn(LogCArea20, StriMessGetStriMess9(StriMessGetStriMess17(StartupGetStartup2(3, 0)), 40));
          WriteLn(LogCArea20, StriMessGetStriMess9(StriMessGetStriMess17(StartupGetStartup2(4, 0)), 40)+#13#10);
          WriteLn(LogCArea20, ClearStriMess(WritArea104, 79)+#13#10);
          WritArea43Ptr := nil;
          for WritArea38 := 0 to LogCArea3 do
          begin
            Inc(WritArea43, PFields(PbFiArea8View[WritArea38])^.v);
          end;
          WriteLn(LogCArea20, '  Total connects    :     '+StriMessGetStriMess(WritArea43, 9));
          WritArea44Ptr := nil;
          for WritArea38 := 0 to LogCArea3 do
          begin
            Inc(WritArea44, PFields2(PbFiArea8View[WritArea38])^.v);
          end;
          { Finish the output line. }
          WriteLn(LogCArea20, '  Total time used   :     '+WritReseGetWritRese(WritArea44));
          WritArea42Ptr := nil;
          for WritArea38 := 0 to LogCArea3 do
          begin
            Inc(WritArea42, PFields3(PbFiArea8View[WritArea38])^.v);
          end;
          WriteLn(LogCArea20, '  Total costs used  : '+StriMessClearStriMess(WritArea112, 5)+StriMessGetStriMess43(
  WritArea42));
          if WritArea43>0 then
          begin
            WritArea45 := WritArea42 div WritArea43;
          end
          else
          begin
            WritArea45Ptr := nil;
          end;
          { Finish the output line. }
          WriteLn(LogCArea20, '  Average cost/call : '+StriMessClearStriMess(WritArea112, 5)+StriMessGetStriMess43(
  WritArea45));
          if WritArea43>0 then
          begin
            WritArea45 := WritArea44 div WritArea43;
          end
          else
          begin
            WritArea45Ptr := nil;
          end;
          WriteLn(LogCArea20, '  Average time/call :     '+WritReseGetWritRese(WritArea45));
          WritArea44Ptr := nil;
          for WritArea38 := 0 to LogCArea3 do
          begin
            Inc(WritArea44, PFields4(PbFiArea8View[WritArea38])^.v);
          end;
          { Finish the output line. }
          WriteLn(LogCArea20, '  Download kb       :     '+StriMessGetStriMess(WritArea44, 9));
          if WritArea43>0 then
          begin
            WritArea45 := WritArea44 div WritArea43;
          end
          else
          begin
            WritArea45Ptr := nil;
          end;
          WriteLn(LogCArea20, '  Average dl/call   :     '+StriMessGetStriMess(WritArea45, 9));
          WritArea44Ptr := nil;
          for WritArea38 := 0 to LogCArea3 do
          begin
            Inc(WritArea44, PFields5(PbFiArea8View[WritArea38])^.v);
          end;
          { Finish the output line. }
          WriteLn(LogCArea20, '  Upload kb         :     '+StriMessGetStriMess(WritArea44, 9));
          if WritArea43>0 then
          begin
            WritArea45 := WritArea44 div WritArea43;
          end
          else
          begin
            WritArea45Ptr := nil;
          end;
          WriteLn(LogCArea20, '  Average ul/call   :     '+StriMessGetStriMess(WritArea45, 9));
          { Finish the output line. }
          WriteLn(LogCArea20, #13#10+ClearStriMess(WritArea104, 79)+#13#10);
          WriteLn(LogCArea20, '  Cost report: '#13#10);
          if WritArea32 = 12 then
          begin
            for WritArea38Index := 1 to 11 do
            begin
              WriteLn(LogCArea20, WritTimeWriteTime(WritArea38Value, WritArea38Value));
            end;
          end
          else
          begin
            Dec(WritArea31);
            for WritArea38 := WritArea32 + 1 to 12 do
            begin
              { Finish the output line. }
              WriteLn(LogCArea20, WritTimeWriteTime(WritArea38Value, WritArea38 - WritArea32));
            end;
            Inc(WritArea31);
            for WritArea38 := 1 to WritArea32 - 1 do
            begin
              WriteLn(LogCArea20, WritTimeWriteTime(WritArea38Value, 12 - WritArea32 + WritArea38));
            end;
          end;
          WritArea41Ptr := nil;
          for WritArea38 := 1 to LogCArea3 do
          begin
            WritArea41 := WritArea41 + PFields6(PbFiArea8View[WritArea38])^.v;
          end;
          LogCArea2Text := '  '+StriMessClearStriMess(MonthNamesView[WritArea32], 13)+StriMessGetStriMess2(WritArea31)+
  '   '+StriMessClearStriMess(WritArea112, 6)+
' ';
          { Finish the output line. }
          WriteLn(LogCArea20, LogCArea2Text+StriMessGetStriMess43(WritArea41)+' (Phonebook)');
          WriteLn(LogCArea20, LogCArea2Text+StriMessGetStriMess43(WritArea94)+' (Pointsystem/manual)');
          WriteLn(LogCArea20, '  '+ClearStriMess(WritArea104, 35));
          WritArea42Ptr := nil;
          for WritArea38Index := 1 to 12 do
          begin
            Inc(WritArea42, WritArea92View[WritArea38]);
          end;
          WriteLn(LogCArea20, '  Total               '+StriMessClearStriMess(WritArea112, 6)+' '+StriMessGetStriMess43(
  WritArea42 + WritArea41)+#13#10);
          WriteLn(LogCArea20, '  Last 2 months       '+StriMessClearStriMess(WritArea112, 6)+' '+StriMessGetStriMess43(
  WritArea41 + WritArea93 + WritArea94));
          WritArea42Ptr := nil;
          for WritArea38Index := 9 to 12 do
          begin
            Inc(WritArea42, WritArea92View[WritArea38]);
          end;
          { Finish the output line. }
          WriteLn(LogCArea20, '  Last 3 months       '+StriMessClearStriMess(WritArea112, 6)+' '+StriMessGetStriMess43(
  WritArea42 + WritArea41));
          WritArea42Ptr := nil;
          for WritArea38Index := 6 to 12 do
          begin
            Inc(WritArea42, WritArea92View[WritArea38]);
          end;
          WriteLn(LogCArea20, '  Last 6 months       '+StriMessClearStriMess(WritArea112, 6)+' '+StriMessGetStriMess43(
  WritArea42 + WritArea41));
          WritArea42Ptr := nil;
          for WritArea38Index := 3 to 12 do
          begin
            Inc(WritArea42, WritArea92View[WritArea38]);
          end;
          { Finish the output line. }
          WriteLn(LogCArea20, '  Last 9 months       '+StriMessClearStriMess(WritArea112, 6)+' '+StriMessGetStriMess43(
  WritArea42 + WritArea41));
          WriteLn(LogCArea20, #13#10+ClearStriMess(WritArea104, 79)+#13#10);
          WriteLn(LogCArea20, StriMessGetStriMess9('Phonebook statistics', 40));
          WriteLn(LogCArea20, StriMessGetStriMess9((#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196#196), 40)+#13#10);
          WriteLn(LogCArea20, ('System                         Las'+'t called     Connects  Time used   ')+
  StriMessClearStriMess2(
StriMessGetStriMess17(WritArea112), 10));
          WriteLn(LogCArea20, ClearStriMess(196, 79));
          WritArea41Ptr := nil;
          WritArea42Ptr := nil;
          WritArea43Ptr := nil;
          for WritArea38 := 0 to LogCArea3 do
          begin
            Inc(WritArea41, PFields(PbFiArea8View[WritArea38])^.v);
            Inc(WritArea42, PFields2(PbFiArea8View[WritArea38])^.v);
            Inc(WritArea43, PFields3(PbFiArea8View[WritArea38])^.v);
            if WritArea38 = 0 then
            begin
              LogCArea2Text := 'Pointsystem/Manual dialing';
            end
            else
            begin
              LogCArea2Text := PFields7(PbFiArea8View[WritArea38])^.v;
            end;
            { Send the next part of the output. }
            Write(LogCArea20, StriMessClearStriMess(LogCArea2Text, 31));
            if PFields8(PbFiArea8View[WritArea38])^.v = 0 then
            begin
              Write(LogCArea20, ClearStriMess(32, 16));
            end
            else
            begin
              UpdateDosUti31(PFields8(PbFiArea8View[WritArea38])^.v, WritArea128Value);
              Write(LogCArea20, StriMessGetStriMess(LogCArea22, 2)+'-'+MonthAbbrevView[LogCArea21]+'-'+StriMessGetStriMess(
  WritArea128, 2)+' '+
DosUti28GetDosUti285(PFields9(PbFiArea8View[WritArea38])^.v));
            end;
            { Finish the output line. }
            WriteLn(LogCArea20, StriMessGetStriMess(PFields(PbFiArea8View[WritArea38])^.v, 8)+'  '+WritReseGetWritRese(
PFields2(PbFiArea8View[WritArea38])^.v)+'     '+StriMessGetStriMess43(PFields3(
PbFiArea8View[WritArea38])^.v));
            if WritArea38 = 0 then
            begin
              WriteLn(LogCArea20, ClearStriMess(196, 79));
            end;
          end;
          WriteLn(LogCArea20, ClearStriMess(WritArea104, 79));
          WriteLn(LogCArea20, StriMessClearStriMess('Total', 47)+StriMessGetStriMess(WritArea41, 8)+'  '+
  WritReseGetWritRese(WritArea42)+'     '+StriMessGetStriMess43(
WritArea43)+#13#10);
          Close(LogCArea20);                                          { Release the file handle. }
          KeysArea22 := IOResult;
          if KeysArea22 = 0 then
          begin
            TermKeysUpdateTermKeys8('Report has been generated', 1);
          end
          else
          begin
            TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
          end;
        end
        else
        begin
          TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
        end;
      end;
    end;
  end;

begin
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, CostArea20, CostArea21, 3, 0, HostArea15, ' Other information ');
  CostArea99 := CostArea20;
  for WritArea38Index := 1 to 23 do
  begin
    ColoSeleUpdateColoSele14(22, WritArea38Value, #179);
  end;
  ColoSeleUpdateColoSele14(22, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(22, 24, Chr(CostArea4));
  ColoSeleUpdateColoSele14(0, 5, #195+ClearStriMess(196, 78)+#180);
  ColoSeleUpdateColoSele8(22, 5, 197);
  ColoSeleUpdateColoSele16(58, 22, ModeArea44, ClearStriMess(196, 18));
  ColoSeleUpdateColoSele26(29, 9, 50, 18, CostArea20, 1, 1);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Phonebook comment');
  ColoSeleUpdateColoSele14(2, 2, 'Phonebook Password');
  ColoSeleUpdateColoSele14(2, 3, 'Total connects/time');
  ColoSeleUpdateColoSele14(24, 3, 'Connects :             Time used  :');
  ColoSeleUpdateColoSele14(2, 4, 'Total transfered');
  ColoSeleUpdateColoSele14(24, 4, 'Upload kb:             Download kb:');
  ColoSeleUpdateColoSele14(36, 7, 'C O S T    S T A T I S T I C S');
  ColoSeleUpdateColoSele14(2, 7, 'Generate report');
  GetDate(WritArea31, WritArea32, PhonArea27, PbFiArea);              { Read the system date. }
  if WritArea32 = 12 then
  begin
    for WritArea38Index := 1 to 12 do
    begin
      ColoSeleUpdateColoSele14(2, WritArea38 + 8, StriMessClearStriMess(MonthNamesView[WritArea38], 13)+
  StriMessGetStriMess2(WritArea31));
    end;
    ColoSeleUpdateColoSele14(2, 21, StriMessClearStriMess(DecemberName, 13)+StriMessGetStriMess2(WritArea31));
  end
  else
  begin
    for WritArea38 := WritArea32 + 1 to 12 do
    begin
      ColoSeleUpdateColoSele14(2, WritArea38 + 8 - WritArea32, StriMessClearStriMess(MonthNamesView[WritArea38], 13)+
  StriMessGetStriMess2(WritArea31 - 1));
    end;
    for WritArea38 := 1 to WritArea32 do
    begin
      ColoSeleUpdateColoSele14(2, WritArea38 + 8 + (12 - WritArea32), StriMessClearStriMess(MonthNamesView[WritArea38],
  13)+StriMessGetStriMess2(WritArea31));
    end;
    ColoSeleUpdateColoSele14(2, 21, StriMessClearStriMess(MonthNamesView[WritArea32], 13)+StriMessGetStriMess2(
  WritArea31));
  end;
  ColoSeleUpdateColoSele14(31, 10, 'Last 2 months');
  ColoSeleUpdateColoSele14(31, 11, WritArea112);
  ColoSeleUpdateColoSele14(31, 12, 'Last 3 months');
  ColoSeleUpdateColoSele14(31, 13, WritArea112);
  ColoSeleUpdateColoSele14(31, 14, 'Last 6 months');
  ColoSeleUpdateColoSele14(31, 15, WritArea112);
  ColoSeleUpdateColoSele14(31, 16, 'Last 9 months');
  ColoSeleUpdateColoSele14(31, 17, WritArea112);
  ColoSeleUpdateColoSele14(29, 20, 'Phonebook');
  ColoSeleUpdateColoSele14(29, 21, 'Manual+Pointsystem');
  ColoSeleUpdateColoSele14(2, 23, 'Total');
  for WritArea38Index := 1 to 13 do
  begin
    ColoSeleUpdateColoSele14(58, WritArea38 + 8, WritArea112);
  end;
  ColoSeleUpdateColoSele14(58, 23, WritArea112);
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(24, 1, WritArea91);
  WritArea41 := ((Longint(LogCArea3Index) + 1) * 247 + 101) div 1024;
  ColoSeleUpdateColoSele14(65, 1, 'Size: '+StriMessGetStriMess2(WritArea41)+' kb');
  if PbFiArea6Count=0 then
  begin
    ColoSeleUpdateColoSele14(24, 2, 'Disabled');
  end
  else
  begin
    ColoSeleUpdateColoSele14(24, 2, 'Enabled');
  end;
  WritArea41Ptr := nil;
  for WritArea38 := 0 to LogCArea3 do
  begin
    WritArea41 := PFields(PbFiArea8View[WritArea38])^.v + WritArea41;
  end;
  ColoSeleUpdateColoSele18(35, 3, WritArea41);
  WritArea41Ptr := nil;
  for WritArea38 := 0 to LogCArea3 do
  begin
    WritArea41 := WritArea41 + PFields2(PbFiArea8View[WritArea38])^.v;
  end;
  ColoSeleUpdateColoSele14(61, 3, WritReseGetWritRese(WritArea41));
  WritArea41Ptr := nil;
  for WritArea38 := 0 to LogCArea3 do
  begin
    WritArea41 := WritArea41 + PFields5(PbFiArea8View[WritArea38])^.v;
  end;
  ColoSeleUpdateColoSele18(35, 4, WritArea41);
  WritArea41Ptr := nil;
  for WritArea38 := 0 to LogCArea3 do
  begin
    WritArea41 := WritArea41 + PFields4(PbFiArea8View[WritArea38])^.v;
  end;
  ColoSeleUpdateColoSele18(62, 4, WritArea41);
  for WritArea38Index := 1 to 11 do
  begin
    ColoSeleUpdateColoSele14(68, WritArea38 + 8, StriMessGetStriMess43(WritArea92View[WritArea38]));
  end;
  WritArea41Ptr := nil;
  for WritArea38 := 1 to LogCArea3 do
  begin
    WritArea41 := WritArea41 + PFields6(PbFiArea8View[WritArea38])^.v;
  end;
  ColoSeleUpdateColoSele14(68, 20, StriMessGetStriMess43(WritArea41));
  ColoSeleUpdateColoSele14(68, 21, StriMessGetStriMess43(WritArea94));
  WritTimeUpdateWritTime;
  repeat
    DosUti26UpdateDosUti2611('PHONEBOO.HLP', '^hO^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    ModeArea3 := 0;
    for WritArea38Index := 3 to 8 do
    begin
      ModeArea16View[WritArea38] := 0;
    end;
    ModeArea21 := 1;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 21, WritArea117, CostArea23, 1, 21, 0);
    if LastKey <> 27 then
    begin
      case WritArea117 of
        1:
          begin
            SetuArea9 := WritReseGetWritRese2(24, 1, 26, WritArea91);
          end;
        2:
          begin
            if SetuArea7 <> 187 then
            begin
              DialogsUpdateMenu;
            end
            else
            begin
              if PbFiArea6Count=0 then
              begin
                LogCArea2 := 0;
                CostArea := 1;
                WritReseGetWritRese2(24, 2, 16, LogCArea2Text);
                CostArea := 0;
              end
              else
              begin
                LogCArea2 := 0;
              end;
              if LogCArea2 = 0 then
              begin
                PbFiArea6Ptr := nil;
              end
              else if (DialogsGetDialogs11('WARNING, YOU CANNOT ACCESS THE PHONEBOOK WITHOUT THE PASSWORD', 0, 0) <> 0)
  and (
DialogsGetDialogs11('ARE YOU SURE ?', 0, 0) <> 0) then
              begin
                PbFiArea6Count := GetPhoneUI(LogCArea2Text);
              end;
              CostArea99 := CostArea22;
              if PbFiArea6Count=0 then
              begin
                ColoSeleUpdateColoSele14(24, 2, StriMessClearStriMess('Disabled', 16));
              end
              else
              begin
                ColoSeleUpdateColoSele14(24, 2, StriMessClearStriMess('Enabled', 16));
              end;
            end;
          end;
        7:
          begin
            WritTimeUpdateWritTime2;
          end;
        9..19:
          begin
            SetuArea9 := DosUti26GetDosUti2617(68, WritArea117, CostArea22, SetuArea17, 8, 99999999,
  WritArea92View2[WritArea117 - 8].v);
            WritTimeUpdateWritTime;
          end;
        20:
          begin
            TermKeysUpdateTermKeys9('This field is a total of all phone entries this month', 30, 1);
          end;
        21:
          begin
            SetuArea9 := DosUti26GetDosUti2617(68, WritArea117, CostArea22, SetuArea17, 8, 99999999, WritArea94Value);
            WritTimeUpdateWritTime;
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  LastKey := 0;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure WritTimeWriteCopy;
var
  Dispatch31: TFile;
  Temp: TByteArray248;
  Temp2: TFileB absolute Dispatch31;
  Value3: Byte absolute Temp;
  Temp3: TByteArray247 absolute Temp;
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol + 5, 2, CentreCol + 38, 10, CostArea20, CostArea21, 3, 2, HostArea15, ' Copy/Move menu ');
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Set Range (    -    )');
  ColoSeleUpdateColoSele14(2, 2, 'Copy range  -=>');
  ColoSeleUpdateColoSele14(2, 3, 'Move range  -=>');
  ColoSeleUpdateColoSele14(2, 4, 'Copy tagged -=>');
  ColoSeleUpdateColoSele14(2, 5, 'Move tagged -=>');
  ColoSeleUpdateColoSele14(2, 6, 'Copy range  -=> Other book');
  ColoSeleUpdateColoSele14(2, 7, 'Copy tagged -=> Other book');
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(13, 1, StriMessGetStriMess(WritArea95Index, 4));
  ColoSeleUpdateColoSele14(18, 1, StriMessGetStriMess2(WritArea96Index));
  Assign(Dispatch31, 'TERMINAT.TMP');                                 { Associate the file with its DOS name. }
  repeat
    DosUti26UpdateDosUti2611('PHONEBOO.HLP', '^hC^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    LastKey := DosUti26ClearDosUti26(1, 7, WritArea116, CostArea23, 1, 0, 0);
    if LastKey <> 27 then
    begin
      case WritArea116 of
        1:
          begin
            CostArea99 := CostArea22;
            SetuArea9 := DosUti26GetDosUti2615(13, 1, CostArea22, SetuArea17, 4, 500, WritArea95Value);
            if SetuArea9 <> 27 then
            begin
              SetuArea9 := DosUti26GetDosUti2615(18, 1, CostArea22, SetuArea17, 4, 500, WritArea96Value);
            end;
            if WritArea96Index > LogCArea3Index then
            begin
              WritArea96Word := LogCArea3;
            end;
            if WritArea95Index > WritArea96Index then
            begin
              WritArea95 := WritArea96Word;
            end;
            CostArea99 := CostArea22;
            ColoSeleUpdateColoSele14(13, 1, StriMessGetStriMess(WritArea95Index, 4));
            ColoSeleUpdateColoSele14(18, 1, StriMessClearStriMess(StriMessGetStriMess2(WritArea96Index), 4));
          end;
        2..5:
          begin
            WritArea38 := 0;
            SetuArea9 := DosUti26GetDosUti2614(18, WritArea116, CostArea22, SetuArea17, 3, LogCArea3 + 1,
  WritArea38Value);
            if (SetuArea9 <> 27) and (WritArea38 > 0) then
            begin
              Rewrite(Dispatch31, 247);                               { Start a new file. }
              KeysArea22 := IOResult;
              if KeysArea22 = 0 then
              begin
                if (WritArea116 in [2, 4]) and (WritArea96Index - WritArea95Index + LogCArea3Index > 500) then
                begin
                  TermKeysUpdateTermKeys8('Not room in phonebook', 1);
                end
                else
                begin
                  if WritArea116 in [2, 3] then
                  begin
                    for SetuArea9 := WritArea96Word downto WritArea95 do
                    begin
                      {$I+}Write(Temp2, PFields10(PbFiArea8View[SetuArea9])^.v);
                    end;
                    if WritArea116 = 3 then
                    begin
                      for SetuArea9 := WritArea96Word downto WritArea95 do
                      begin
                        EntrUserUpdateEntrUser(SetuArea9);
                      end;
                    end;
                  end
                  else
                  begin
                    for SetuArea9 := LogCArea3 downto 1 do
                    begin
                      if PWord(PbFiArea8View[SetuArea9])^ <> 0 then
                      begin
                        { Send the next part of the output. }
                        Write(Temp2, PFields10(PbFiArea8View[SetuArea9])^.v);
                      end;
                    end;
                    if WritArea116 = 5 then
                    begin
                      for SetuArea9 := LogCArea3 downto 1 do
                      begin
                        if PWord(PbFiArea8View[SetuArea9])^ <> 0 then
                        begin
                          EntrUserUpdateEntrUser(SetuArea9);
                        end;
                      end;
                    end;
                  end;
                  {$I-}Reset(Dispatch31, 247);
                  {$I+}while Byte(Eof(Dispatch31)) = 0 do
                  begin
                    Read(Temp2, Value3);
                    UpdateEntrUser(WritArea38, Temp3);
                  end;
                  Close(Dispatch31);                                  { Release the file handle. }
                  Erase(Dispatch31);
                end;
              end;
            end;
          end;
        6..7:
          begin
            if WritArea116 = 7 then
            begin
              WritArea39Word := 0;
              for WritArea38 := 1 to LogCArea3 do
              begin
                if PWord(PbFiArea8View[WritArea38])^ <> 0 then
                begin
                  Inc(WritArea39Word);
                end;
              end;
            end
            else
            begin
              WritArea39Word := 1;
            end;
            if WritArea39Word > 0 then
            begin
              {$I-}Rewrite(Dispatch31, 247);
              KeysArea22 := IOResult;                                 { Check the file operation. }
              if KeysArea22 = 0 then
              begin
                if WritArea116 = 6 then
                begin
                  for WritArea38 := WritArea95 to WritArea96Word do
                  begin
                    {$I+}Write(Temp2, PFields10(PbFiArea8View[WritArea38])^.v);
                  end;
                end
                else
                begin
                  for WritArea38 := 1 to LogCArea3 do
                  begin
                    if PWord(PbFiArea8View[WritArea38])^ <> 0 then
                    begin
                      { Send the next part of the output. }
                      Write(Temp2, PFields10(PbFiArea8View[WritArea38])^.v);
                    end;
                  end;
                end;
                {$I-}Close(Dispatch31);
                KeysArea22 := IOResult;
                if ClosArea65 <> 0 then
                begin
                  ClearSave(0);
                end;
                LogCArea2Text := PbFiArea2;
                ModemEdUpdateModemEd9(PbFiArea2Value);
                if LogCArea2Text<>PbFiArea2 then
                begin
                  SetSize;
                  Reset(Dispatch31, 247);                             { Open an existing file. }
                  if IOResult = 0 then
                  begin
                    {$I+}while (Byte(Eof(Dispatch31)) = 0) and (LogCArea3Index < 500) do
                    begin
                      Inc(LogCArea3);
                      GetMem(PbFiArea8View[LogCArea3], 249);
                      PWord(PbFiArea8View[LogCArea3])^ := 65535;
                      Read(Temp2, PFields10(PbFiArea8View[LogCArea3])^.v);
                    end;
                    Close(Dispatch31);                                { Release the file handle. }
                    Erase(Dispatch31);
                    if LogCArea3Index >= 500 then
                    begin
                      TermKeysUpdateTermKeys8('Phone book is full, not all copied', 1);
                    end;
                  end;
                end;
              end
              else
              begin
                TermKeysUpdateTermKeys8('Dos error : '+FormatDialogsError(KeysArea22), 1);
              end;
            end
            else
            begin
              TermKeysUpdateTermKeys8('No entries has been tagged', 1);
            end;
          end;
      end;
      if WritArea116 > 1 then
      begin
        LastKey := 27;                                                { Check the keyboard input. }
      end;
    end;
  until LastKey = 27;
  if WritArea95Index < 1 then
  begin
    WritArea95 := 1;
  end;
  if WritArea96Index > LogCArea3Index then
  begin
    WritArea96Word := LogCArea3;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
procedure WritTimeUpdateClear;
var
  Value: Byte;
begin
  Value := 3;
  HandlerWordsValue := 0;
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol + 4, 1, CentreCol + 39, 25, CostArea20, CostArea21, 3, 0, HostArea15, ' Global edit ');
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Set Range (    -    )');
  ColoSeleUpdateColoSele14(2, 2, 'Only tagged');
  ColoSeleUpdateColoSele14(2, 3, 'Find/Replace baud');
  ColoSeleUpdateColoSele14(2, 4, 'Change baud rates');
  ColoSeleUpdateColoSele14(2, 5, 'Change device');
  ColoSeleUpdateColoSele14(2, 6, 'Auto login');
  ColoSeleUpdateColoSele14(2, 7, 'Download path');
  ColoSeleUpdateColoSele14(2, 8, 'Username');
  ColoSeleUpdateColoSele14(2, 9, 'Colors');
  ColoSeleUpdateColoSele14(2, 10, 'Terminal');
  ColoSeleUpdateColoSele14(2, 11, 'Dial prefix');
  ColoSeleUpdateColoSele14(2, 12, 'Dial suffix');
  ColoSeleUpdateColoSele14(2, 13, 'Tag entries in range');
  ColoSeleUpdateColoSele14(2, 14, 'Strip/Insert ''-'' in number');
  ColoSeleUpdateColoSele14(2, 15, 'Find/Tag');
  ColoSeleUpdateColoSele14(2, 16, 'Tag bad phonenumbers');
  ColoSeleUpdateColoSele14(2, 17, 'Tag all with password');
  ColoSeleUpdateColoSele14(2, 18, 'Copy password to range');
  ColoSeleUpdateColoSele14(2, 19, 'Clear last call');
  ColoSeleUpdateColoSele14(2, 20, 'Clear costs');
  ColoSeleUpdateColoSele14(2, 21, 'Clear time used');
  ColoSeleUpdateColoSele14(2, 22, 'Echo=Off, Strip=Off, BS=On');
  ColoSeleUpdateColoSele14(2, 23, 'Clear connects');
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(13, 1, StriMessGetStriMess(WritArea95Index, 4));
  ColoSeleUpdateColoSele14(18, 1, StriMessGetStriMess2(WritArea96Index));
  ColoSeleUpdateColoSele14(30, 2, StriMessGetStriMess28(HandlerWordsValue));
  ColoSeleUpdateColoSele14(30, 14, StriMessGetStriMess2(Value));
  repeat
    DosUti26UpdateDosUti2611('PHONEBOO.HLP', '^hG^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 23, WritArea115, CostArea23, 1, 0, 0);
    if LastKey <> 27 then
    begin
      case WritArea115 of
        1:
          begin
            CostArea99 := CostArea22;
            SetuArea9 := DosUti26GetDosUti2615(13, 1, CostArea22, SetuArea17, 4, 500, WritArea95Value);
            if SetuArea9 <> 27 then
            begin
              SetuArea9 := DosUti26GetDosUti2615(18, 1, CostArea22, SetuArea17, 4, 500, WritArea96Value);
            end;
            if WritArea96Index > LogCArea3Index then
            begin
              WritArea96Word := LogCArea3;
            end;
            if WritArea95Index > WritArea96Index then
            begin
              WritArea95 := WritArea96Word;
            end;
            CostArea99 := CostArea22;
            ColoSeleUpdateColoSele14(13, 1, StriMessGetStriMess(WritArea95Index, 4));
            ColoSeleUpdateColoSele14(18, 1, StriMessClearStriMess(StriMessGetStriMess2(WritArea96Index), 4));
          end;
        2:
          begin
            ColoSeleUpdateColoSele25(30, 2, HandlerWordsValue);
          end;
        3:
          begin
            WritArea41 := ModeArea8;
            WritArea42 := ModeArea8;
            UpdateWritTime(60, WritArea41Value);
            if LastKey <> 65535 then                                  { Check the keyboard input. }
            begin
              UpdateWritTime(60, WritArea42Value);
              if (LastKey <> 65535) and (DialogsGetDialogs11('Replace '+StriMessGetStriMess2(WritArea41)+' with '+
  StriMessGetStriMess2(WritArea42)+' ?', 0, 0)
<> 0) then
              begin
                for WritArea38 := WritArea95 to WritArea96Word do
                begin
                  if ((HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0)) and (
PFields11(PbFiArea8View[WritArea38])^.v=WritArea41) then
                  begin
                    PFields11(PbFiArea8View[WritArea38])^.v := WritArea42;
                  end;
                end;
              end;
            end;
          end;
        4:
          begin
            SetuArea9 := DialogsGetDialogs12('Last connect or minimum baud rate', 'Minimum connect', 'Last connect', 0,
  1);
            if SetuArea9 <> 0 then
            begin
              WritArea41 := ModeArea8;
              UpdateWritTime(60, WritArea41Value);
              { Check the keyboard input. }
              if (LastKey <> 65535) and (DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0) then
              begin
                for WritArea38 := WritArea95 to WritArea96Word do
                begin
                  if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
                  begin
                    if SetuArea9 = 1 then
                    begin
                      Move(WritArea41Value, PFields12(PbFiArea8View[WritArea38])^.v, 3);
                    end
                    else
                    begin
                      PFields11(PbFiArea8View[WritArea38])^.v := WritArea41;
                    end;
                  end;
                end;
              end;
            end;
          end;
        5:
          begin
            ClosArea71 := FileArea52;
            ShowDialogsDevice(50, ClosArea71);
            { Check the keyboard input. }
            if (LastKey <> 65535) and (DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0) then
            begin
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
                begin
                  PFields13(PbFiArea8View[WritArea38])^.v := ClosArea71;
                end;
              end;
            end;
          end;
        6:
          begin
            ClosArea71 := 1;
            WritTimeUpdateSelect(ClosArea71);
            { Check the keyboard input. }
            if (LastKey <> 27) and (DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0) then
            begin
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
                begin
                  PFields14(PbFiArea8View[WritArea38])^.v := ClosArea71;
                end;
              end;
            end;
          end;
        7:
          begin
            ClosArea71 := 1;
            ModemEdUpdateDownload(ClosArea71);
            { Check the keyboard input. }
            if (LastKey <> 27) and (DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0) then
            begin
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
                begin
                  PFields15(PbFiArea8View[WritArea38])^.v := ClosArea71;
                end;
              end;
            end;
          end;
        8:
          begin
            ClosArea71 := DosUArea45;
            if (EntrUserGetUser(ClosArea71) <> 27) and (DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0) then
            begin
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
                begin
                  PFields16(PbFiArea8View[WritArea38])^.v := ClosArea71;
                end;
              end;
            end;
          end;
        9:
          begin
            ClosArea71 := InfoArea12;
            SetuArea9 := ColoSeleGetColoSele4(55, 6, CostArea20, CostArea21, HostArea15, ClosArea71);
            if (SetuArea9 <> 27) and (DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0) then
            begin
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
                begin
                  PFields17(PbFiArea8View[WritArea38])^.v := ClosArea71;
                end;
              end;
            end;
          end;
        10:
          begin
            ClosArea71 := DownArea29;
            ModemEdUpdateTerminal(ClosArea71);
            { Check the keyboard input. }
            if (LastKey <> 27) and (DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0) then
            begin
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
                begin
                  PFields18(PbFiArea8View[WritArea38])^.v := ClosArea71;
                end;
              end;
            end;
          end;
        11:
          begin
            ClosArea71 := 1;
            ModemEdUpdateDial(ClosArea71);
            { Check the keyboard input. }
            if (LastKey <> 27) and (DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0) then
            begin
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
                begin
                  PFields19(PbFiArea8View[WritArea38])^.v := ClosArea71;
                end;
              end;
            end;
          end;
        12:
          begin
            ClosArea71 := 1;
            ModemEdUpdateDial2(ClosArea71);
            { Check the keyboard input. }
            if (LastKey <> 27) and (DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0) then
            begin
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
                begin
                  PFields20(PbFiArea8View[WritArea38])^.v := ClosArea71;
                end;
              end;
            end;
          end;
        13:
          begin
            for WritArea38 := WritArea95 to WritArea96Word do
            begin
              PWord(PbFiArea8View[WritArea38])^ := 65535;
            end;
          end;
        14:
          begin
            SetuArea9 := DosUti26GetDosUti2612(30, 14, CostArea22, SetuArea17, 2, 20, Value);
            if (SetuArea9 <> 27) and (DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0) then
            begin
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                if ((HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0)) and (
PFields21(PbFiArea8View[WritArea38])^.v <> 0) then
                begin
                  PFields22(PbFiArea8View[WritArea38])^.v := StriMessGetStriMess12(PFields23(
PbFiArea8View[WritArea38])^.v, [45]);
                  if Value > 0 then
                  begin
                    { Insert the text at the requested position. }
                    Insert('-', PFields22(PbFiArea8View[WritArea38])^.v, Value);
                  end;
                end;
              end;
            end;
          end;
        15:
          begin
            LogCArea2 := 0;
            if TermKeysGetTermKeys18(LogCArea2, 'Search', 1) <> 0 then
            begin
              LogCArea2Text := StriHelpGetStriHelp12(LogCArea2Text);
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                { Locate the text in the string. }
                if (Pos(LogCArea2Text, StriHelpGetStriHelp12(PFields7(PbFiArea8View[WritArea38])^.v)) <> 0) or (Pos(
  LogCArea2Text,
StriHelpGetStriHelp12(PFields23(PbFiArea8View[WritArea38])^.v)) <> 0) or (Pos(LogCArea2Text, StriHelpGetStriHelp12(
  PFields24(
PbFiArea8View[WritArea38])^.v)) <> 0) or (Pos(LogCArea2Text, StriHelpGetStriHelp12(PFields25(
PbFiArea8View[WritArea38])^.v)) <> 0) or (Pos(LogCArea2Text, StriHelpGetStriHelp12(PFields26(
PbFiArea8View[WritArea38])^.v)) <> 0) then
                begin
                  PWord(PbFiArea8View[WritArea38])^ := 65535;
                end;
              end;
            end;
          end;
        16:
          begin
            for WritArea38 := WritArea95 to WritArea96Word do
            begin
              PWord(PbFiArea8View[WritArea38])^ := 65535;
              for SetuArea9 := 1 to PFields21(PbFiArea8View[WritArea38])^.v do
              begin
                if PFields27(PbFiArea8View[WritArea38])^.v[SetuArea9] in [48..57] then
                begin
                  PWord(PbFiArea8View[WritArea38])^ := 0;
                end;
              end;
            end;
          end;
        17:
          begin
            for WritArea38 := WritArea95 to WritArea96Word do
            begin
              if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
              begin
                if PFields28(PbFiArea8View[WritArea38])^.v <> 0 then
                begin
                  PWord(PbFiArea8View[WritArea38])^ := 65535;
                end
                else
                begin
                  PWord(PbFiArea8View[WritArea38])^ := 0;
                end;
              end;
            end;
          end;
        18:
          begin
            LogCArea2 := 0;
            SetDialogsPassword(LogCArea2);
            CostArea2 := 0;
            repeat
              SetuArea9 := TermKeysGetTermKeys17(LogCArea2, 'Password', 24, AllCharsView);
            until (SetuArea9 = 27) or (DialogsAllocBufferPassword(LogCArea2, 255, 1) <> 0);
            CostArea2 := 1;
            if (SetuArea9 <> 27) and (SetuArea9 <> 65535) and (DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0) then
            begin
              ClosArea72 := 1;
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                if ((HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0)) and (
PFields28(PbFiArea8View[WritArea38])^.v <> 0) then
                begin
                  ClosArea72 := 0;
                end;
              end;
              if ClosArea72 = 0 then
              begin
                ClosArea72 := DialogsGetDialogs11('WARNING. Some of the password are used. Are you still sure ?', 0, 0);
              end;
              if ClosArea72 <> 0 then
              begin
                for WritArea38 := WritArea95 to WritArea96Word do
                begin
                  if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
                  begin
                    PFields29(PbFiArea8View[WritArea38])^.v := LogCArea2Text;
                  end;
                end;
              end;
            end;
          end;
        19:
          begin
            if DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0 then
            begin
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                PFields8(PbFiArea8View[WritArea38])^.v := 0;
                PFields9(PbFiArea8View[WritArea38])^.v := 0;
              end;
            end;
          end;
        20:
          begin
            if DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0 then
            begin
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
                begin
                  PFields30(PbFiArea8View[WritArea38])^.v := nil;
                  PFields31(PbFiArea8View[WritArea38])^.v := nil;
                end;
              end;
            end;
          end;
        21:
          begin
            if DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0 then
            begin
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
                begin
                  PFields32(PbFiArea8View[WritArea38])^.v := nil;
                end;
              end;
            end;
          end;
        22:
          begin
            if DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0 then
            begin
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
                begin
                  PFields33(PbFiArea8View[WritArea38])^.v := 0;
                  PFields34(PbFiArea8View[WritArea38])^.v := 0;
                  PFields35(PbFiArea8View[WritArea38])^.v := 1;
                end;
              end;
            end;
          end;
        23:
          begin
            if DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0 then
            begin
              for WritArea38 := WritArea95 to WritArea96Word do
              begin
                if (HandlerWordsValue = 0) or (HandlerWordsValue <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
                begin
                  PFields(PbFiArea8View[WritArea38])^.v := 0;
                end;
              end;
            end;
          end;
      end;
      if WritArea115 > 2 then
      begin
        LastKey := 27;                                                { Check the keyboard input. }
      end
      else
      begin
        LastKey := 0;
      end;
    end;
  until LastKey = 27;
  LastKey := 0;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
procedure WritTimeUpdateSelect(var Arg2);
begin
  WritArea38 := 16;
  while (WritArea38 > 0) and (WritArea111View2[WritArea38].v = 0) do
  begin
    Dec(WritArea38);
  end;
  WriteMemory(CentreCol - 39, 3, CentreCol + 40, WritArea38 + 5, CostArea20, CostArea21, 3, 0, HostArea15,
  ' Select autologin method ');
  ColoSeleUpdateColoSele16(69, WritArea38 + 2, CostArea20, Chr(ModeArea6)+' E Edit '+Chr(ModeArea5));
  ColoSeleUpdateColoSele10(70, WritArea38 + 2, 77, WritArea38 + 2, HostArea15);
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(2, 1, 'Autologin disabled');
  for SetuArea9 := 1 to WritArea38 do
  begin
    ColoSeleUpdateColoSele14(2, SetuArea9 + 1, WritArea111View[SetuArea9]);
    ColoSeleUpdateColoSele14(40, SetuArea9 + 1, DosUArea44View[SetuArea9]);
  end;
  ClosArea71 := Byte(Arg2) + 1;
  if ClosArea71 > WritArea38 + 1 then
  begin
    ClosArea71 := WritArea38 + 1;
  end;
  ModeArea3 := 0;
  for SetuArea9Index := 1 to 16 do
  begin
    if WritArea111View2[SetuArea9].v = 0 then
    begin
      ModeArea16View[SetuArea9 + 1] := 0;
    end;
  end;
  DosUti26UpdateDosUti2611('LOGINSCR.HLP', '');
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  repeat
    ModeArea4 := 1;
    ModeArea40 := 69;
    DosUti26UpdateDosUti2611('USERSSET.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, WritArea38 + 1, ClosArea71, CostArea23, 1, 0, 0);
    if LastKey = 13 then
    begin
      Byte(Arg2) := ClosArea71 - 1;
    end
    else if (LastKey = 69) and (ClosArea71 > 1) then
    begin
      LastKey := DosUti26GetDosUti2611(40, ClosArea71, CostArea22, SetuArea17, 38, DosUArea44View[ClosArea71 - 1],
  AllCharsView);
      LastKey := 0;
    end;
  until (LastKey = 27) or (LastKey = 13);                             { Check the keyboard input. }
  ColoSeleUpdateColoSele28;
end;

end.
