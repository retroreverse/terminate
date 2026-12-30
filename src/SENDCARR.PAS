{ Sending and carrier status. }
{$G+,A+}
unit SendCarr;
interface
uses TTypes, TermVars, Dos, TermCnst, Dialogs, TermScr, TermKeys, DosUti24, DosUti28, WritRese, StriMess;
type
  TItem = record v: Byte; x: array[1..220] of Byte end;
  TItems = array[0..293] of TItem;
  TItems2 = array[0..293] of TStr220;
  TItems3 = array[0..64999] of Byte;
  PFields = ^TItems3;
  TFields = record x: array[1..78] of Byte; v: Byte end;
  TItems4 = array[0..16249] of Pointer;
  PFields2 = ^TFields;
  TFields2 = record x: array[1..78] of Byte; v: String end;
  PFields3 = ^TFields2;
  TFields3 = record x: array[1..2] of Byte; v: String end;
  PFields4 = ^TFields3;
var
  LogCArea2Text: String absolute LogCArea2;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  DownArea7Text: String absolute DownArea7;
  WritArea15Ptr: Pointer absolute WritArea15;
  WritArea75Ptr: Pointer absolute WritArea75;
  MainArea8Word: Word absolute MainArea8;
  SetuArea10Ptr: Pointer absolute SetuArea10;
  AllCharsView: TSet32 absolute AllChars;
  CostArea46View2: TItems absolute CostArea46;
  CostArea46View: TItems2 absolute CostArea46;
  PbFiArea8View: TItems4 absolute PbFiArea8;
  CostArea48View2: TItems absolute CostArea48;
  CostArea48View: TItems2 absolute CostArea48;
procedure SendCarrUpdateCarrier;
procedure SendCarrUpdateCountry;
procedure SendCarrUpdateSend;
implementation

{$F+}
procedure SendCarrUpdateCarrier;
var
  Num: Word;
begin
  if (DosUti24GetDosUti249(WritArea15) <> 0) or (ConnArea18 <> 0) then
  begin
    CostArea9 := 88;
    CostArea10 := 72;
    if ConnArea18 <> 0 then
    begin
      LogCArea2Text := 'Voice call in progress';
    end
    else
    begin
      LogCArea2Text := 'Carrier Detect is high';
    end;
    Num := DialogsGetDialogs13(LogCArea2Text, '^'+StriMessGetStriMess2(CostArea21)+'E^'+StriMessGetStriMess2(ModeArea44)+
  'x^'+StriMessGetStriMess2(CostArea21)+'it', 'Don''t exit',
'^'+StriMessGetStriMess2(ModeArea44)+'H^'+StriMessGetStriMess2(CostArea21)+'angup & Exit', 2, 2);
    if Num = 1 then
    begin
      ReportDialogsCarrier(0);
      LastKey := 65535;                                               { Check the keyboard input. }
    end
    else if Num = 3 then
    begin
      DialogsUpdateCarrier2(0);
      LastKey := 65535;
    end;
  end
  else
  begin
    WritReseUpdateWritRese24;
  end;
end;

{$F+}
procedure SendCarrUpdateCountry;
var
  Num: Integer;
  Num2: Word;
  Temp: TByteArray1;
  Num3: Word absolute Num;
begin
  { Locate the text in the string. }
  if (ConnArea19 <> 0) and (Pos(#13#253#254#255#253#7'TER_REQ'#12, DownArea7Text) <> 0) then
  begin
    TermKeysUpdateTermKeys12;
    if DownArea11 <> 0 then
    begin
      TermScrUpdateAbort(0);
      TermScrUpdateAbort(0);
    end;
    DosUti24UpdateDosUti249(WritArea15Ptr, TermKeysGetTermKeys5(0)+#13#10);
    DosUti24UpdateDosUti249(WritArea15Ptr, StriMessGetStriMess35(KeysArea36, 666));
    for Num := 1 to 12 do
    begin
      if CostArea46View2[Num3].v <> 0 then
      begin
        DosUti24UpdateDosUti249(WritArea15Ptr, CostArea46View[Num3]+#13#10);
      end;
    end;
    DosUti24UpdateDosUti249(WritArea15Ptr, PbSeArea348+#13#10);
    DosUti24UpdateDosUti249(WritArea15Ptr, CostArea50+#13#10);
    DosUti24UpdateDosUti249(WritArea15Ptr, 'Country: '+StriMessGetStriMess2(PbSeArea53)+#13#10);
    UpdateDosUti28(400);
    while GetWritRese(FileArea50) <> 0 do
    begin
    end;
    WritReseClearWritRese;
    WritArea75Ptr := nil;
    for Num2 := 0 to MainArea8Word - 1 do
    begin
      PFields(SetuArea10Ptr)^[Num2] := 32;
    end;
    TermKeysUpdateTermKeys12;
  end;
end;

{$F+}
procedure SendCarrUpdateSend;
var
  Num: Word;
begin
  if (SendArea <> 65535) and (ClosArea65 <> 0) and (PFields2(PbFiArea8View[SendArea])^.v <> 0) then
  begin
    WritReseUpdateDial(PFields3(PbFiArea8View[SendArea])^.v+#13, 0);
    TermKeysUpdateTermKeys9('Password from phonebook send', 7, 1);
  end
  else if (SendArea <> 65535) and (ClosArea65 <> 0) and (PFields2(PbFiArea8View[SendArea])^.v = 0) then
  begin
    Num := 0;
    if CostArea48View2[DosUArea45].v <> 0 then
    begin
      Num := DialogsGetDialogs12('Enter password for   : '+PFields4(PbFiArea8View[SendArea])^.v,
'Enter password and send', 'Send default user password', 0, 1);
    end
    else if DialogsGetDialogs11('No password defined enter new ?', 0, 1) <> 0 then
    begin
      Num := 1;
    end;
    if Num = 1 then
    begin
      CostArea2 := 1;
      SetDialogsPassword(PFields2(PbFiArea8View[SendArea])^.v);
      repeat
        SetuArea9 := TermKeysGetTermKeys17(PFields2(PbFiArea8View[SendArea])^.v, 'Enter password', 24, AllCharsView);
      until (SetuArea9 = 27) or (DialogsAllocBufferPassword(PFields2(PbFiArea8View[SendArea])^.v, 24, 1) <> 0);
      CostArea2 := 0;
      if SetuArea9 = 13 then
      begin
        WritReseUpdateDial(PFields3(PbFiArea8View[SendArea])^.v+#13, 0);
        TermKeysUpdateTermKeys9('Password from phonebook send', 7, 1);
      end;
    end
    else if Num = 2 then
    begin
      WritReseUpdateDial(CostArea48View[DosUArea45]+#13, 0);
      TermKeysUpdateTermKeys9('Default password send', 7, 1);
    end;
  end
  else if CostArea48View2[DosUArea45].v <> 0 then
  begin
    WritReseUpdateDial(CostArea48View[DosUArea45]+#13, 0);
    TermKeysUpdateTermKeys9('Default password send', 7, 1);
  end
  else
  begin
    TermKeysUpdateTermKeys8('No default password defined', 1);
  end;
end;

end.
