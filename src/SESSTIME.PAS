{ Session timing. }
{$G+,A+}
unit SessTime;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, DosUti29, DosUti31, TermKeys, DosUti21, DosUti24, DosUti26, ColoSele,
  DosUti28, WritRese, SoundQ, DosUti27, StriMess, StriHelp, OpCrt;
type
  TItems = array[1..65000] of Byte;
  PFields = ^TItems;
  TItems2 = array[0..64999] of Byte;
  TFields = record x: array[1..10] of Byte; v: Byte end;
  PByte = ^Byte;
  TFields2 = record x: array[1..8] of Byte; v: Byte end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..9] of Byte; v: Byte end;
  PFields3 = ^TFields3;
  PFields4 = ^TFields;
  TFields4 = record x: array[1..11] of Byte; v: Byte end;
  PFields5 = ^TFields4;
  TItem = record v: Byte; x: array[1..220] of Byte end;
  TItems3 = array[0..293] of TItem;
  TItems4 = array[0..293] of TStr220;
  TFields5 = record x: array[1..78] of Byte; v: Byte end;
  TItems5 = array[0..16249] of Pointer;
  PFields6 = ^TFields5;
  TFields6 = record x: array[1..78] of Byte; v: String end;
  PFields7 = ^TFields6;
  TView = record case Byte of 0: (Filler: array[1..212] of Byte; FieldValue: Byte);
    1: (Filler2: array[1..213] of Byte; FieldValue2: Byte);
    2: (Filler3: array[1..214] of Byte; FieldValue3: Byte);
    3: (Filler4: array[1..215] of Byte; FieldValue4: Byte);
    4: (Filler5: array[1..216] of Byte; FieldValue5: Byte);
    5: (Filler6: array[1..217] of Byte; FieldValue6: Byte);
    6: (Filler7: array[1..218] of Byte; FieldValue7: Byte);
    7: (Filler8: array[1..219] of Byte; FieldValue8: Byte) end;
  TItem2 = record v: TView; x: array[1..1] of Byte end;
  TItems6 = array[0..293] of TItem2;
var
  CostArea11Value: Byte absolute CostArea11;
  PhonArea18Text: String absolute PhonArea18;
  WritArea39Word: Word absolute WritArea39;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  LogCArea2Text: String absolute LogCArea2;
  SessArea3Value: Byte absolute SessArea3;
  SessArea4Value: Byte absolute SessArea4;
  SessArea5Value: Byte absolute SessArea5;
  SessArea6Value: Byte absolute SessArea6;
  SessArea7Value: Byte absolute SessArea7;
  SessArea8Value: Byte absolute SessArea8;
  SessArea8View: TStr60 absolute SessArea8;
  SessArea9Value: Byte absolute SessArea9;
  TimeArea14View: TByteArray12 absolute TimeArea14;
  WritArea103Text: String absolute WritArea103;
  CostArea53Word: Word absolute CostArea53;
  DownArea23Text: String absolute DownArea23;
  WritArea15Ptr: Pointer absolute WritArea15;
  DownArea51Value: Byte absolute DownArea51;
  OpCrArea14Word: Word absolute OpCrArea14;
  CostArea53View: TItems3 absolute CostArea53;
  CostArea46View: TItems4 absolute CostArea46;
  CostArea47View: TItems4 absolute CostArea47;
  PbFiArea8View: TItems5 absolute PbFiArea8;
  CostArea48View: TItems4 absolute CostArea48;
  DownArea50View: TItems3 absolute DownArea50;
  CostArea46View6: TItems6 absolute CostArea46;
  LogCArea2View: TItems2 absolute LogCArea2;
procedure SessTimeWriteWrite;
procedure UpdateSessTime(Arg: String);
function GetSessTime(Arg: String): Word;
function SessTimeGetSessTime(var Arg2; Arg: Longint): Byte;
function ClearSessTime: Byte;
procedure SessTimeClearSessTime;
procedure SessTimeUpdateSession(Arg: Byte);
function SessTimeGetSessTime2: String;
function SessTimeClearSessTime2: Byte;
procedure SessTimeWriteError;
implementation

{$F+}
procedure SessTimeWriteWrite;
begin
  if (SetuArea78 <> 0) and (CostArea11Value = 4) then
  begin
    Assign(LogCArea20, PhonArea18Text+'EMSI.TXT');                    { Associate the file with its DOS name. }
    Append(LogCArea20);
    if IOResult <> 0 then
    begin
      {$I+}Rewrite(LogCArea20);
    end;
    WriteLn(LogCArea20, '---- '+ReadDateDosUti28+' '+DosUti28ReadTimeDosUti283+' ----');
    for WritArea38 := 1 to TimeArea4 do
    begin
      Write(LogCArea20, Chr(PFields(SessArea2)^[WritArea38]));
    end;
    { Finish the output line. }
    WriteLn(LogCArea20, #13#10'------------------------------------');
    Close(LogCArea20);
  end;
end;

{$F+}
procedure UpdateSessTime(Arg: String);
var
  Value: Byte absolute Arg;
  Temp: TItems2 absolute Arg;
begin
  if Value + TimeArea4 > 2048 then
  begin
    Exit;
  end;
  for ClosArea71 := 1 to Value do
  begin
    PFields(SessArea2)^[ClosArea71 + TimeArea4] := Temp[ClosArea71];
  end;
  Inc(TimeArea4, Value);
end;

{$F+}
function GetSessTime(Arg: String): Word;
var
  Value2: Byte;
  Value3: Byte;
  Num: Word;
  Value: Byte absolute Arg;
  Temp: TItems2 absolute Arg;
begin
  Value2 := 0;
  WritArea39Word := 1;
  while (Value + WritArea39Word <= TimeArea4) and (Value2 = 0) do
  begin
    Value3 := 1;
    Num := 1;
    while (Value > Num) and (Value3 <> 0) do
    begin
      if PFields(SessArea2)^[Num + WritArea39Word - 1] <> Temp[Num] then
      begin
        Value3 := 0;
      end;
      Inc(Num);
    end;
    if Value3 <> 0 then
    begin
      Value2 := 1;
    end
    else
    begin
      Inc(WritArea39Word);
    end;
  end;
  if Value2 = 0 then
  begin
    GetSessTime := 0;
  end
  else
  begin
    GetSessTime := WritArea39Word;
  end;
end;

{$F+}
function SessTimeGetSessTime(var Arg2; Arg: Longint): Byte;
var
  Num2: TByteArray1;
begin
  SessTimeGetSessTime := 0;
  TStr10(Arg2) := '          ';
  DosUti28ReadTimeDosUti28(6);
  repeat
    if GetWritRese(FidoArea4) <> 0 then
    begin
      TStr10(Arg2) := Copy(String(Arg2), 2, 9)+Chr(FidoArea4);        { Extract the required part of the string. }
    end;
    if StriHelpGetStriHelp12(Copy(String(Arg2), 3, 8))='**EMSI_*' then
    begin
      TStr10(Arg2) := '         *';
    end;
    if (Copy(String(Arg2), 1, 9)='         ') and (TFields(Arg2).v <> 42) or (StriHelpGetStriHelp12(Copy(String(Arg2), 3,
  7))='**EMSI_')
and (Pos(Chr(TFields(Arg2).v), 'RIANCTHD') = 0) then
    begin
      TStr10(Arg2) := '          ';
    end;
    if KeyReady <> 0 then
    begin
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
      if LastKey = 27 then
      begin
        Exit;
      end;
      LastKey := 0;
    end;
    if (DosUti24GetDosUti249(WritArea15) = 0) or (DosUti28GetDosUti28(6)>Arg) then
    begin
      Exit;
    end;
  { Extract the required part of the string. }
  until StriHelpGetStriHelp12(Copy(String(Arg2), 1, 7))='**EMSI_';
  SessTimeGetSessTime := 1;
end;

{$F+}
function ClearSessTime: Byte;
var
  Temp2: TByteArray5;
  Total: Longint absolute Temp2;
begin
  ClearSessTime := 0;
  LastKey := 0;                                                       { Check the keyboard input. }
  TimeArea4 := 0;
  FillChar(PByte(SessArea2)^, 2048, 0);
  UpdateSessTime('EMSI_ISI');
  DosUti28ReadTimeDosUti28(4);
  WritArea38 := 0;
  repeat
    if GetWritRese(FileArea50) <> 0 then
    begin
      UpdateSessTime(Chr(FileArea50));
      Inc(WritArea38);
    end;
    if KeyReady <> 0 then
    begin
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
    end;
    if (DosUti28GetDosUti28(4)>5) or (LastKey = 27) then
    begin
      Exit;
    end;
  until WritArea38 >= 4;
  WritArea41 := UppercaseDosUti29(Chr(PFields2(SessArea2)^.v)+Chr(PFields3(SessArea2)^.v)+Chr(PFields4(SessArea2)^.v)+Chr(
  PFields5(
SessArea2)^.v));
  DosUti28ReadTimeDosUti28(4);
  WritArea38 := 0;
  repeat
    if GetWritRese(FileArea50) <> 0 then
    begin
      UpdateSessTime(Chr(FileArea50));
      Inc(WritArea38);
    end;
    if KeyReady <> 0 then
    begin
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
    end;
    if (DosUti28GetDosUti28(4)>12) or (LastKey = 27) then
    begin
      Exit;
    end;
  until WritArea38>=WritArea41 + 8;
  if LastKey <> 27 then
  begin
    Total := -1;
    for WritArea39Word := 1 to Word(WritArea41 + 12) do
    begin
      Total := UpdateCrc32(PFields(SessArea2)^[WritArea39Word], Total);
    end;
    LogCArea2 := 0;
    for ClosArea71 := 1 to 8 do
    begin
      LogCArea2Text := LogCArea2Text+Chr(PFields(SessArea2)^[Word(WritArea41 + 12 + ClosArea71)]);
    end;
    if UppercaseDosUti29(LogCArea2Text)=Total then
    begin
      ClearSessTime := 1;
    end;
  end;
end;

{$F+}
procedure SessTimeClearSessTime;
var
  Num2: Word;
begin
  SessArea := 1;
  Num2 := GetSessTime('EMSI_ISI');
  FillChar(SessArea3Value, 336, 0);                                   { Initialise the work area. }
  WritArea39Word := Num2 + 13;
  while PFields(SessArea2)^[WritArea39Word] <> 125 do
  begin
    if SessArea3Value < 60 then
    begin
      SessArea3 := SessArea3+Chr(PFields(SessArea2)^[WritArea39Word]);
    end;
    Inc(WritArea39Word);
  end;
  SessArea3 := StriMessGetStriMess40(SessArea3);
  Inc(WritArea39Word, 2);
  while PFields(SessArea2)^[WritArea39Word] <> 125 do
  begin
    if SessArea4Value < 60 then
    begin
      SessArea4 := SessArea4+Chr(PFields(SessArea2)^[WritArea39Word]);
    end;
    Inc(WritArea39Word);
  end;
  if SessArea4=StriMessGetStriMess37(#127'W'#12#7#215#207#137, 43597, -1161943318) then
  begin
    UpdateTransfer(0);
    DownArea17 := 1;
  end;
  SessArea4 := StriMessGetStriMess40(SessArea4);
  Inc(WritArea39Word, 2);
  while PFields(SessArea2)^[WritArea39Word] <> 125 do
  begin
    if SessArea5Value < 60 then
    begin
      SessArea5 := SessArea5+Chr(PFields(SessArea2)^[WritArea39Word]);
    end;
    Inc(WritArea39Word);
  end;
  SessArea5 := StriMessGetStriMess40(SessArea5);
  Inc(WritArea39Word, 2);
  while PFields(SessArea2)^[WritArea39Word] <> 125 do
  begin
    if SessArea6Value < 60 then
    begin
      SessArea6 := SessArea6+Chr(PFields(SessArea2)^[WritArea39Word]);
    end;
    Inc(WritArea39Word);
  end;
  SessArea6 := StriMessGetStriMess40(SessArea6);
  Inc(WritArea39Word, 2);
  while PFields(SessArea2)^[WritArea39Word] <> 125 do
  begin
    if SessArea7Value < 8 then
    begin
      SessArea7 := SessArea7+Chr(PFields(SessArea2)^[WritArea39Word]);
    end;
    Inc(WritArea39Word);
  end;
  SessArea7 := StriMessGetStriMess40(SessArea7);
  Inc(WritArea39Word, 2);
  while PFields(SessArea2)^[WritArea39Word] <> 125 do
  begin
    if SessArea8Value < 60 then
    begin
      SessArea8View := SessArea8+Chr(PFields(SessArea2)^[WritArea39Word]);
    end;
    Inc(WritArea39Word);
  end;
  SessArea8View := StriMessGetStriMess40(SessArea8);
  Inc(WritArea39Word, 2);
  while PFields(SessArea2)^[WritArea39Word] <> 125 do
  begin
    Inc(WritArea39Word);
  end;
  Inc(WritArea39Word, 2);
  while PFields(SessArea2)^[WritArea39Word] <> 125 do
  begin
    if SessArea9Value < 20 then
    begin
      SessArea9 := SessArea9+Chr(PFields(SessArea2)^[WritArea39Word]);
    end;
    Inc(WritArea39Word);
  end;
  SessArea9 := StriMessGetStriMess40(SessArea9);
  { Locate the text in the string. }
  if (CostArea53View[DosUArea45].v <> 0) and ((Pos('ZAP', StriHelpGetStriHelp12(SessArea9)) <> 0) or (Pos('cess,2.',
  SessArea3)
<> 0)) then
  begin
    DownArea14 := 1;
  end;
end;

{$F+}
procedure SessTimeUpdateSession(Arg: Byte);
begin
  WriteMemory(CentreCol - 38, 4, CentreCol + 38, 14, CostArea20, CostArea21, 3, 1, HostArea15, ' IEMSI Server ');
  ColoSeleUpdateColoSele22;
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele14(0, 2, Chr(CostArea6)+ClearStriMess(InfoArea, 75)+Chr(CostArea7));
  ColoSeleUpdateColoSele11(13, 3, 13, 9, CostArea5);
  ColoSeleUpdateColoSele14(13, 2, #194);
  ColoSeleUpdateColoSele14(13, 10, Chr(CostArea4));
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 3, 'Id');
  ColoSeleUpdateColoSele14(2, 4, 'Name');
  ColoSeleUpdateColoSele14(2, 5, 'Location');
  ColoSeleUpdateColoSele14(2, 6, 'Operator');
  ColoSeleUpdateColoSele14(2, 7, 'Notice');
  ColoSeleUpdateColoSele14(2, 8, 'Local time');
  ColoSeleUpdateColoSele14(2, 9, 'Capabil.');
  CostArea99 := CostArea22;
  if SessArea <> 0 then
  begin
    ColoSeleUpdateColoSele14(2, 1, 'You have reached');
  end
  else if SessArea3Value = 0 then
  begin
    ColoSeleUpdateColoSele14(2, 1, 'No IEMSI connection has been made in this session');
  end
  else
  begin
    ColoSeleUpdateColoSele14(2, 1, 'Last IEMSI session');
  end;
  ColoSeleUpdateColoSele14(15, 3, SessArea3);
  ColoSeleUpdateColoSele14(15, 4, SessArea4);
  ColoSeleUpdateColoSele14(15, 5, SessArea5);
  ColoSeleUpdateColoSele14(15, 6, SessArea6);
  ColoSeleUpdateColoSele14(15, 7, SessArea8);
  ColoSeleUpdateColoSele14(15, 9, SessArea9);
  if SessArea7Value <> 0 then
  begin
    { Separate the DOS date and time. }
    UnpackTime(DosUti21GetDosUti21(SessArea7), DateTime(TimeArea14View));
    ColoSeleUpdateColoSele14(15, 8, StriMessGetStriMess3(TimeArea16, 2)+WritArea103Text+StriMessGetStriMess3(TimeArea17,
  2));
  end;
  if Arg <> 0 then
  begin
    DosUti28ReadTimeDosUti28(2);
    while (CostArea52 * 10>DosUti28GetDosUti282(2)) and (KeyReady = 0) do
    begin
    end;
  end
  else
  begin
    LastKey := GetDosUti27;                                           { Check the keyboard input. }
  end;
  DosUti26UpdateDosUti2610;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele21;
end;

{$F+}
function SessTimeGetSessTime2: String;
var
  Num2: Word;
  Num3: Word;
  Temp2: Word;
  Temp3: TByteArray4;
  Value4: Byte absolute Temp2;
begin
  if (CostArea53Word = 0) or (CostArea53Word = 21914) then
  begin
    SessTimeGetSessTime2 := '{}';
  end
  else
  begin
    UpdateDosUti31(CostArea53Word, Value4);
    if Temp2 < 1000 then
    begin
      Inc(Temp2, 1900);
    end;
    SessTimeGetSessTime2 := '{'+StriMessGetStriMess3(Temp2, 4)+StriMessGetStriMess3(Num3, 2)+StriMessGetStriMess3(Num2,
  2)+'}';
  end;
end;

{$F+}
function SessTimeClearSessTime2: Byte;
var
  Temp2: TByteArray5;
  Dispatch21: TStr81;
  Temp4: TStr80 absolute Dispatch21;
  Value5: Byte absolute Dispatch21;
  Temp5: TItems2 absolute Dispatch21;
  Total: Longint absolute Temp2;
begin
  SessTimeClearSessTime2 := 1;
  TimeArea4 := 0;
  FillChar(PByte(SessArea2)^, 2048, 0);                               { Initialise the work area. }
  UpdateSessTime('**EMSI_ICI0000');
  LogCArea2Text := TermKeysGetTermKeys3;
  DownArea23Text := CostArea46View[DosUArea45];
  if DownArea23 = 0 then
  begin
    DownArea23Text := PbSeArea351;
  end;
  if DownArea23 = 0 then
  begin
    SessTimeClearSessTime2 := 0;
    DosUti24UpdateDosUti249(WritArea15Ptr, '**EMSI_IIR61E2'#13);
  end
  else
  begin
    UpdateSessTime('{'+DownArea23Text+LogCArea2Text+'}{'+StriMessGetStriMess39(CostArea47View[DosUArea45])+LogCArea2Text+
  '}'+'{'+StriMessGetStriMess39(
PbSeArea348)+'}{'+StriMessGetStriMess39(CostArea50)+'}{}');
    if (SendArea <> 65535) and (ClosArea65 <> 0) and (PFields6(PbFiArea8View[SendArea])^.v <> 0) then
    begin
      UpdateSessTime('{'+StriMessGetStriMess39(PFields7(PbFiArea8View[SendArea])^.v)+'}');
    end
    else
    begin
      UpdateSessTime('{'+StriMessGetStriMess39(CostArea48View[DosUArea45])+'}');
    end;
    UpdateSessTime(SessTimeGetSessTime2);
    case KeysArea24 of
      1..2:
        begin
          LogCArea2Text := 'ANSI';
        end;
      3..8:
        begin
          LogCArea2Text := 'AVT0';
        end;
      9:
        begin
          LogCArea2Text := 'VT52';
        end;
      10:
        begin
          LogCArea2Text := 'VT100';
        end;
      11:
        begin
          LogCArea2Text := 'VT220';
        end;
    else
      LogCArea2Text := 'TTY';
    end;
    if DownArea50View[DosUArea45].v <> 0 then
    begin
      DownArea51 := 'CHT,';
    end
    else
    begin
      DownArea51Value := 0;
    end;
    if CostArea53View[DosUArea45].v <> 0 then
    begin
      DownArea23Text := 'ZAP,';
    end
    else
    begin
      DownArea23 := 0;
    end;
    UpdateSessTime('{'+LogCArea2Text+','+StriMessGetStriMess2(EmulArea21)+','+StriMessGetStriMess2(EmulArea22)+',0}'+'{'+
  DownArea23Text+'ZMO,KER}{'+DownArea51+
'TAB,ASCII8}');
    Temp4 := '{';
    with CostArea46View6[DosUArea45].v do
    begin
      if FieldValue <> 0 then
      begin
        Temp4 := Dispatch21+'HOT,';
      end;
      if FieldValue2 <> 0 then
      begin
        Temp4 := Dispatch21+'HUSH,';
      end;
      if FieldValue3 <> 0 then
      begin
        Temp4 := Dispatch21+'MORE,';
      end;
      if FieldValue4 <> 0 then
      begin
        Temp4 := Dispatch21+'FSED,';
      end;
      if FieldValue5 <> 0 then
      begin
        Temp4 := Dispatch21+'NEWS,';
      end;
      if FieldValue6 <> 0 then
      begin
        Temp4 := Dispatch21+'MAIL,';
      end;
      if FieldValue7 <> 0 then
      begin
        Temp4 := Dispatch21+'FILE,';
      end;
      if FieldValue8 <> 0 then
      begin
        Temp4 := Dispatch21+'CLR,';
      end;
      if Temp5[Value5] = 44 then
      begin
        Value5 := Value5 - 1;
      end;
      Temp4 := Dispatch21+'}';
    end;
    UpdateSessTime(Dispatch21);
    UpdateSessTime(TermKeysGetTermKeys5(1));
    LogCArea2Text := DosUti29GetDosUti292(TimeArea4 - 14);
    for ClosArea71 := 1 to 4 do
    begin
      PFields(SessArea2)^[ClosArea71 + 10] := LogCArea2View[ClosArea71];
    end;
    Total := -1;
    for WritArea39Word := 3 to TimeArea4 do
    begin
      Total := UpdateCrc32(PFields(SessArea2)^[WritArea39Word], Total);
    end;
    UpdateSessTime(DosUti29GetDosUti29(Total)+#13);
    for WritArea39Word := 1 to TimeArea4 do
    begin
      FaxCArea26(WritArea15, PFields(SessArea2)^[WritArea39Word]);
      WaitMillis(1);
    end;
  end;
end;

{$F+}
procedure SessTimeWriteError;
label Branch, Branch2;
var
  Value6: Byte;
  Temp6: TStr10;
  vCb: Byte absolute Temp6;
begin
  WriteMemory(CentreCol + 6, 4, CentreCol + 38, 10, InfoArea7, InfoArea8, 3, 1, ScrArea30, ' Negotiating IEMSI ');
  CostArea99 := InfoArea8;
  Inc(OpCrArea14Word);
  MoveCursor(1, 1);                                                   { Position the cursor in the window. }
  WriteLn('Recieved IEMSI request');
  if GetSoundQ <> 0 then
  begin
    WriteLn('Nice tune');
    SoundQUpdateSoundQ17;
  end;
  GetMem(SessArea2, 2048);
  LastKey := 0;
  DosUti28ReadTimeDosUti28(3);
  Value6 := 0;
  Branch:
  WriteLn('Sending Client package');                                  { Finish the output line. }
  UpdateDosUti28(20);
  if SessTimeClearSessTime2 <> 0 then
  begin
    while True do
    begin
      DosUti28ReadTimeDosUti28(2);
      Inc(Value6);
      while True do
      begin
        if (Value6 > 3) or (DosUti28GetDosUti28(3)>60) or (DosUti24GetDosUti249(WritArea15) = 0) then
        begin
          goto Branch2;
        end;
        if DosUti28GetDosUti28(2)>20 then
        begin
          goto Branch;
        end;
        if (SessTimeGetSessTime(vCb, 10) <> 0) and (StriHelpGetStriHelp12(Temp6)='**EMSI_ISI') then
        begin
          Break;
        end;
        if StriHelpGetStriHelp12(Temp6)='**EMSI_IIR' then
        begin
          WriteLn('Interrupted');                                     { Finish the output line. }
          goto Branch2;
        end;
        if StriHelpGetStriHelp12(Temp6)='**EMSI_NAK' then
        begin
          WriteLn('Got NAK');
          goto Branch;
        end;
        if LastKey = 27 then
        begin
          DosUti24UpdateDosUti249(WritArea15Ptr, '**EMSI_IIR61E2'#13);
          goto Branch2;
        end;
        Inc(Value6);
        WriteLn('No Server package ?');                               { Finish the output line. }
      end;
      WriteLn('Received Server package');
      if ClearSessTime <> 0 then
      begin
        SessTimeClearSessTime;
        WriteLn('Sending ACK twice');
        DosUti24UpdateDosUti249(WritArea15Ptr, '**EMSI_ACKA490'#13);
        DosUti24UpdateDosUti249(WritArea15Ptr, '**EMSI_ACKA490'#13);
        if SetuArea78 <> 0 then
        begin
          SessTimeWriteWrite;
        end;
        Break;
        Break;
      end;
      WriteLn('CRC-error, sending NAK');                              { Finish the output line. }
      DosUti24UpdateDosUti249(WritArea15Ptr, '**EMSI_NAKEEC3'#13);
    end;
  end;
  Branch2:
  FreeMem(SessArea2, 2048);
  ColoSeleUpdateColoSele28;
  if SessArea <> 0 then
  begin
    if CostArea52 > 0 then
    begin
      SessTimeUpdateSession(1);
    end;
    WritReseUpdateWritRese('----------- IEMSI information -');
    WritReseUpdateWritRese('Software : '+SessArea3);
    WritReseUpdateWritRese('Name     : '+SessArea4);
    WritReseUpdateWritRese('Location : '+SessArea5);
    WritReseUpdateWritRese('Sysop    : '+SessArea6);
    WritReseUpdateWritRese('Notice   : '+SessArea8);
    if SessArea7Value <> 0 then
    begin
      { Separate the DOS date and time. }
      UnpackTime(DosUti21GetDosUti21(SessArea7), DateTime(TimeArea14View));
      WritReseUpdateWritRese('Time     : '+StriMessGetStriMess3(TimeArea16, 2)+WritArea103Text+StriMessGetStriMess3(
  TimeArea17, 2));
    end;
    if SessArea9Value <> 0 then
    begin
      WritReseUpdateWritRese('Capabil. : '+SessArea9);
    end;
    WritReseUpdateWritRese('-------------------------------');
  end
  else
  begin
    TermKeysUpdateTermKeys8('IEMSI aborted', 1);
    WritReseClearWritRese;
    DosUti24UpdateDosUti2413(WritArea15);
  end;
end;

end.
