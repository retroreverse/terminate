{ Cost file editor. }
{$G+,A+}
unit CostEdit;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, TermScr, PbServ, DosUti31, PhoneUI, TermKeys, InfoText,
  KeybWrit, TwoObje, InitOpen, WritTime, LineTime, ClosRe10, ConnStri, DosUti26, ColoSele, WritRese, StriMess;
type
  TView = record case Byte of 0: (Filler: array[1..24] of Byte; FieldValue: Byte);
    1: (Filler2: array[1..25] of Byte; FieldValue2: Byte);
    2: (Filler3: array[1..26] of Byte; FieldValue3: Byte);
    3: (Filler4: array[1..27] of Byte; FieldValue4: Byte);
    4: (Filler5: array[1..28] of Byte; FieldValue5: Byte);
    5: (Filler6: array[1..29] of Byte; FieldValue6: Byte);
    6: (Filler7: array[1..31] of Byte; FieldValue7: Byte) end;
  TItem = record v: Byte; x: array[1..38] of Byte end;
  TItems = array[0..1665] of TItem;
  TItem2 = record v: TView; x: array[1..7] of Byte end;
  TItems2 = array[0..1665] of TItem2;
  TView2 = record case Byte of 0: (Filler: array[1..25] of Byte; FieldValue2: Byte);
    1: (Filler2: array[1..26] of Byte; FieldValue3: Byte);
    2: (Filler3: array[1..27] of Byte; FieldValue4: Byte);
    3: (Filler4: array[1..32] of Byte; FieldValue8: Byte);
    4: (Filler5: array[1..32] of Byte; FieldWord: Word);
    5: (Filler6: array[1..34] of Byte; FieldValue9: Byte);
    6: (Filler7: array[1..36] of Byte; FieldValue10: Byte);
    7: (Filler8: array[1..37] of Byte; FieldValue11: Byte) end;
  TItem3 = record v: TView2; x: array[1..1] of Byte end;
  TItems3 = array[0..1665] of TItem3;
  TView3 = record case Byte of 0: (Filler: array[1..25] of Byte; FieldValue2: Byte);
    1: (Filler2: array[1..26] of Byte; FieldValue3: Byte);
    2: (Filler3: array[1..27] of Byte; FieldValue4: Byte);
    3: (Filler4: array[1..32] of Byte; FieldValue8: Byte);
    4: (Filler5: array[1..32] of Byte; FieldWord: Word);
    5: (Filler6: array[1..34] of Byte; FieldValue9: Byte);
    6: (Filler7: array[1..35] of Byte; FieldValue12: Byte);
    7: (Filler8: array[1..36] of Byte; FieldValue10: Byte);
    8: (Filler9: array[1..37] of Byte; FieldValue11: Byte);
    9: (Filler10: array[1..38] of Byte; FieldValue13: Byte) end;
  TItems4 = array[0..1665] of TView3;
  TView4 = record case Byte of 0: (Filler: array[1..1] of Byte; FieldValue14: Byte);
    1: (Filler2: array[1..2] of Byte; FieldText: TStr36);
    2: (Filler3: array[1..2] of Byte; FieldData: TStr10);
    3: (Filler4: array[1..13] of Byte; FieldValue15: Byte);
    4: (Filler5: array[1..13] of Byte; FieldText2: TStr25);
    5: (Filler6: array[1..22] of Byte; FieldValue16: Byte);
    6: (Filler7: array[1..23] of Byte; FieldValue17: Byte) end;
  TItems5 = array[0..1665] of TView4;
  TItems6 = array[0..1665] of TStr38;
  TItem4 = record v: Boolean; x: array[1..38] of Byte end;
  TItems7 = array[0..1665] of TItem4;
  TItems8 = array[0..1202] of TStr53;
  TItems9 = array[0..801] of TStr80;
  TItem5 = record v: TStr8; x: array[1..45] of Byte end;
  TItems10 = array[0..1202] of TItem5;
  TItem6 = record v: TStr44; x: array[1..9] of Byte end;
  TItems11 = array[0..1202] of TItem6;
  TItems12 = array[0..1584] of TStr40;
  TItems13 = array[0..64999] of Byte;
  TItems14 = array[0..3822] of TStr16;
  TItem7 = record v: Byte; x: array[1..16] of Byte end;
  TItems15 = array[0..3822] of TItem7;
  TItems16 = array[0..16249] of TStr3;
  TItems17 = array[0..293] of TStr220;
  TItem8 = record v: TByteArray8; x: array[1..213] of Byte end;
  TItems18 = array[0..293] of TItem8;
  TItem9 = record v: Byte; x: array[1..220] of Byte end;
  TItems19 = array[0..293] of TItem9;
  TItem10 = record v: TStr50; x: array[1..170] of Byte end;
  TItems20 = array[0..293] of TItem10;
  TView5 = record case Byte of 0: (FieldValue18: Byte);
    1: (FieldText3: TStr220);
    2: (FieldData2: TStr50) end;
  TItems21 = array[0..293] of TView5;
  TItem11 = record v: TStr24; x: array[1..196] of Byte end;
  TItems22 = array[0..293] of TItem11;
  TItems23 = array[0..1082] of TStr59;
  TItem12 = record v: Byte; x: array[1..59] of Byte end;
  TItems24 = array[0..1082] of TItem12;
  TItems25 = array[0..1249] of TStr51;
  TItem13 = record v: Longint; x: array[1..56] of Byte end;
  TItems26 = array[0..1082] of TItem13;
  TItem14 = record v: TStr16; x: array[1..43] of Byte end;
  TItems27 = array[0..1082] of TItem14;
  TItem15 = record v: TStr25; x: array[1..34] of Byte end;
  TItems28 = array[0..1082] of TItem15;
  TItem16 = record v: TStr8; x: array[1..51] of Byte end;
  TItems29 = array[0..1082] of TItem16;
  TItem17 = record v: TStr12; x: array[1..39] of Byte end;
  TItems30 = array[0..1249] of TItem17;
  TItem18 = record v: TStr25; x: array[1..26] of Byte end;
  TItems31 = array[0..1249] of TItem18;
  TItems32 = array[0..7221] of TStr8;
  TItem19 = record v: Byte; x: array[1..8] of Byte end;
  TItems33 = array[0..7221] of TItem19;
  TItem20 = record v: TStr6; x: array[1..2] of Byte end;
  TItems34 = array[0..7221] of TItem20;
var
  WritArea38Index: Integer absolute WritArea38;
  WritArea38Value: Byte absolute WritArea38;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  SetupTabValue: Byte absolute SetupTab;
  LogCArea2Text: String absolute LogCArea2;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  DownArea23Text: String absolute DownArea23;
  DialArea29Value: Byte absolute DialArea29;
  CostArea40Value: Byte absolute CostArea40;
  CostArea41Value: Byte absolute CostArea41;
  CostArea27Text: String absolute CostArea27;
  CostArea27View: TStr46 absolute CostArea27;
  AllCharsView: TSet32 absolute AllChars;
  ModemCharsView: TSet32 absolute ModemChars;
  CostArea31Value: Byte absolute CostArea31;
  CostArea36View: TStr50 absolute CostArea36;
  CostArea42View: TStr46 absolute CostArea42;
  WritArea122View2: TFile absolute WritArea122;
  CostArea19Value: Byte absolute CostArea19;
  WritArea122View: TFileB absolute WritArea122;
  LogCArea20View: TFile absolute LogCArea20;
  CostArea11Value: Byte absolute CostArea11;
  CostArea17Value: Byte absolute CostArea17;
  CostArea53Word: Word absolute CostArea53;
  DialArea25Text: String absolute DialArea25;
  ConfigCharsView: TSet32 absolute ConfigChars;
  DownArea6Value: Byte absolute DownArea6;
  PbSeArea348View: TStr40 absolute PbSeArea348;
  CostArea50View: TStr40 absolute CostArea50;
  CostArea64Flag: Boolean absolute CostArea64;
  CostArea82Value: Byte absolute CostArea82;
  CostArea69View: TStr30 absolute CostArea69;
  CostArea73View: TStr25 absolute CostArea73;
  ClosArea114View: TStr45 absolute ClosArea114;
  CostArea79View: TStr46 absolute CostArea79;
  CostArea24View: TItems absolute CostArea24;
  CostArea24View3: TItems2 absolute CostArea24;
  CostArea24View2: TItems3 absolute CostArea24;
  CostArea24View4: TItems4 absolute CostArea24;
  CostArea24View5: TItems5 absolute CostArea24;
  ModeArea68View: TItems absolute ModeArea68;
  ModeArea69View: TItems6 absolute ModeArea69;
  CostArea24View6: TItems7 absolute CostArea24;
  CostArea37View2: TItems8 absolute CostArea37;
  CostArea43View: TItems8 absolute CostArea43;
  ModeArea15View: TItems9 absolute ModeArea15;
  CostArea37View: TItems10 absolute CostArea37;
  CostArea43View2: TItems11 absolute CostArea43;
  DosUArea42View: TItems12 absolute DosUArea42;
  DosUArea43View: TItems12 absolute DosUArea43;
  WritArea111View: TItems12 absolute WritArea111;
  DosUArea44View: TItems12 absolute DosUArea44;
  CostArea12View: TItems13 absolute CostArea12;
  CostArea13View: TItems13 absolute CostArea13;
  CostArea14View: TItems13 absolute CostArea14;
  CostArea16View: TItems14 absolute CostArea16;
  CostArea16View2: TItems15 absolute CostArea16;
  MonthAbbrevView: TItems16 absolute MonthAbbrev;
  CostArea46View: TItems17 absolute CostArea46;
  CostArea48View: TItems17 absolute CostArea48;
  CostArea49View: TItems17 absolute CostArea49;
  ModeArea71View: TItems18 absolute ModeArea71;
  CostArea51View: TItems17 absolute CostArea51;
  CostArea47View: TItems17 absolute CostArea47;
  CostArea53View: TItems19 absolute CostArea53;
  CostArea54View: TItems19 absolute CostArea54;
  PbSeArea349View: TItems19 absolute PbSeArea349;
  CostArea55View: TItems19 absolute CostArea55;
  CostArea56View: TItems19 absolute CostArea56;
  CostArea57View: TItems19 absolute CostArea57;
  PbSeArea350View: TItems19 absolute PbSeArea350;
  CostArea58View: TItems19 absolute CostArea58;
  CostArea59View: TItems19 absolute CostArea59;
  DownArea50View: TItems19 absolute DownArea50;
  CostArea46View4: TItems20 absolute CostArea46;
  CostArea46View2: TItems19 absolute CostArea46;
  CostArea46View5: TItems21 absolute CostArea46;
  CostArea48View2: TItems19 absolute CostArea48;
  CostArea48View3: TItems22 absolute CostArea48;
  CostArea49View2: TItems19 absolute CostArea49;
  CostArea49View3: TItems22 absolute CostArea49;
  ModeArea71View2: TItems19 absolute ModeArea71;
  CostArea51View2: TItems20 absolute CostArea51;
  CostArea47View2: TItems20 absolute CostArea47;
  CostArea60View2: TItems23 absolute CostArea60;
  PbSeArea370View: TItems23 absolute PbSeArea370;
  CostArea61View: TItems24 absolute CostArea61;
  ModeArea52View: TItems25 absolute ModeArea52;
  HostArea38View: TItems24 absolute HostArea38;
  CostArea62View: TItems23 absolute CostArea62;
  CostArea63View: TItems24 absolute CostArea63;
  HostArea41View: TItems24 absolute HostArea41;
  PbSeArea371View: TItems26 absolute PbSeArea371;
  CostArea60View3: TItems27 absolute CostArea60;
  PbSeArea370View2: TItems28 absolute PbSeArea370;
  CostArea62View2: TItems29 absolute CostArea62;
  CostArea62View3: TItems24 absolute CostArea62;
  PbSeArea371View2: TItems24 absolute PbSeArea371;
  CostArea70View: TItems25 absolute CostArea70;
  CostArea71View: TItems25 absolute CostArea71;
  CostArea72View: TItems25 absolute CostArea72;
  CostArea70View2: TItems30 absolute CostArea70;
  CostArea71View2: TItems31 absolute CostArea71;
  CostArea72View2: TItems30 absolute CostArea72;
  CostArea74View2: TItems32 absolute CostArea74;
  PbSeArea379View: TItems33 absolute PbSeArea379;
  ModeArea51View: TItems25 absolute ModeArea51;
  PbSeArea380View: TItems33 absolute PbSeArea380;
  CostArea74View: TItems34 absolute CostArea74;
procedure CostEditUpdateSelect(var Arg);
function GetCostEdit(Arg: Byte): TStr10;
procedure CostEditUpdateSelect2(var Arg);
procedure CostEditUpdateSelect3(var Arg);
procedure CostEditUpdateCostEdit6;
procedure CostEditUpdateCostEdit7;
procedure CostEditUpdateCostEdit8;
procedure CostEditUpdateCostEdit11;
procedure CostEditUpdateCostEdit13;
implementation

{$F+}
procedure CostEditUpdateSelect(var Arg);
var
  Value: Byte;
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - 15, 7, CentreCol + 15, 15, CostArea20, CostArea21, 3, 1, HostArea15, ' Select codepage ');
  CostArea99 := CostArea22;
  for WritArea38Index := 1 to 7 do
  begin
    ColoSeleUpdateColoSele14(2, WritArea38Value, InfoTextGetInfoText3(InfoTextGetInfoText(WritArea38Value)));
  end;
  DosUti26UpdateDosUti2611('EMULATIO.HLP', '');
  Value := InfoTextGetInfoText2(Word(Arg));
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  { Check the keyboard input. }
  LastKey := DosUti26ClearDosUti26(1, 7, Value, CostArea23, 1, 0, 0);
  if LastKey = 13 then
  begin
    Word(Arg) := InfoTextGetInfoText(Value);
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
function GetCostEdit(Arg: Byte): TStr10;
begin
  case Arg of
    0:
      begin
        GetCostEdit := 'VT-100';
      end;
    1:
      begin
        GetCostEdit := 'VT-101';
      end;
    2:
      begin
        GetCostEdit := 'VT-102';
      end;
    3:
      begin
        GetCostEdit := 'VT-220';
      end;
  end;
end;

{$F+}
procedure CostEditUpdateSelect2(var Arg);
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - 15, 7, CentreCol + 15, 12, CostArea20, CostArea21, 3, 1, HostArea15, ' Select terminal ID ');
  CostArea99 := CostArea22;
  for WritArea38Index := 1 to 4 do
  begin
    ColoSeleUpdateColoSele14(2, WritArea38Value, GetCostEdit(WritArea38 - 1));
  end;
  DosUti26UpdateDosUti2611('EMULATIO.HLP', '');
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  ClosArea71 := Byte(Arg) + 1;
  { Check the keyboard input. }
  LastKey := DosUti26ClearDosUti26(1, 4, ClosArea71, CostArea23, 1, 0, 0);
  if LastKey = 13 then
  begin
    Byte(Arg) := ClosArea71 - 1;
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
procedure CostEditUpdateSelect3(var Arg);
var
  Value: Byte;
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - 19, 5, CentreCol + 19, 22, CostArea20, CostArea21, 3, 1, HostArea15, ' Select keyboard ID ');
  CostArea99 := CostArea22;
  for WritArea38Index := 1 to 16 do
  begin
    ColoSeleUpdateColoSele14(2, WritArea38Value, InfoTextGetInfoText5(WritArea38 - 1));
  end;
  DosUti26UpdateDosUti2611('EMULATIO.HLP', '');
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  Value := Byte(Arg) + 1;
  { Check the keyboard input. }
  LastKey := DosUti26ClearDosUti26(1, 16, Value, CostArea23, 1, 0, 0);
  if LastKey = 13 then
  begin
    Byte(Arg) := Value - 1;
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
procedure CostEditUpdateCostEdit6;
  {$F+}
  procedure UpdateScreen(InnerArg: Byte);
  begin
    WriteMemory(CentreCol - 26, 9, CentreCol + 26, 18, CostArea20, CostArea21, 1, 1, HostArea15, '');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(18, 1, 18, 8, CostArea5);
    ColoSeleUpdateColoSele14(18, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(18, 9, #193);
    ColoSeleUpdateColoSele14(0, 0, Chr(CostArea6));
    ColoSeleUpdateColoSele14(18, 0, Chr(SetupTabValue));
    ColoSeleUpdateColoSele14(52, 0, Chr(CostArea7));
    CostArea99 := CostArea21;
    TermKeysUpdateTermKeys16(2, 1, 'S', 'Scroll screen');
    TermKeysUpdateTermKeys16(2, 2, 'L', 'Local echo');
    TermKeysUpdateTermKeys16(2, 3, 'A', 'Add linefeed');
    TermKeysUpdateTermKeys16(2, 4, 'T', 'Strip high');
    TermKeysUpdateTermKeys16(2, 5, 'R', 'Erase backspace');
    TermKeysUpdateTermKeys16(2, 6, 'G', 'Ignore null');
    TermKeysUpdateTermKeys16(2, 7, 'N', 'ANSI music');
    TermKeysUpdateTermKeys16(2, 8, 'C', 'Center screen');
    with CostArea24View3[InnerArg].v do
    begin
      ColoSeleUpdateColoSele16(20, 1, CostArea22, StriMessGetStriMess28(FieldValue3));
      ColoSeleUpdateColoSele14(20, 2, StriMessGetStriMess28(FieldValue5));
      ColoSeleUpdateColoSele14(20, 3, StriMessGetStriMess28(FieldValue4));
      ColoSeleUpdateColoSele14(20, 4, StriMessGetStriMess28(FieldValue6));
      ColoSeleUpdateColoSele14(20, 5, StriMessGetStriMess28(FieldValue2));
      ColoSeleUpdateColoSele14(20, 6, StriMessGetStriMess28(EmulArea24));
      ColoSeleUpdateColoSele14(20, 7, StriMessGetStriMess28(FieldValue7));
      ColoSeleUpdateColoSele14(20, 8, StriMessGetStriMess28(FieldValue));
      repeat
        DosUti26UpdateDosUti2611('EMULATIO.HLP', '^hSetup terminal^n');
        LogCArea2Text := 'SLATRGNC';
        Move(CostArea8, CostArea9, LogCArea2);                        { Copy the data to the destination. }
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        LineTimeOpenLine(25);
        LastKey := DosUti26ClearDosUti26(1, 8, CostArea86, CostArea23, 1, 17, 1);
        if LastKey = 13 then
        begin
          case CostArea86 of
            1:
              begin
                ColoSeleUpdateColoSele25(20, 1, FieldValue3);
              end;
            2:
              begin
                ColoSeleUpdateColoSele25(20, 2, FieldValue5);
              end;
            3:
              begin
                ColoSeleUpdateColoSele25(20, 3, FieldValue4);
              end;
            4:
              begin
                ColoSeleUpdateColoSele25(20, 4, FieldValue6);
              end;
            5:
              begin
                ColoSeleUpdateColoSele25(20, 5, FieldValue2);
              end;
            6:
              begin
                ColoSeleUpdateColoSele25(20, 6, EmulArea24);
              end;
            7:
              begin
                ColoSeleUpdateColoSele25(20, 7, FieldValue7);
              end;
            8:
              begin
                ColoSeleUpdateColoSele25(20, 8, FieldValue);
              end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until LastKey = 27;
    end;
    LastKey := 0;
    ColoSeleUpdateColoSele28;
  end;

  {$F+}
  procedure CostEditUpdateTerminal(InnerArg: Byte);
  begin
    WriteMemory(CentreCol - 26, 9, CentreCol + 26, 17, CostArea20, CostArea21, 1, 1, HostArea15, '');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(18, 1, 18, 7, CostArea5);
    ColoSeleUpdateColoSele14(18, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(18, 8, #193);
    ColoSeleUpdateColoSele14(0, 0, Chr(CostArea6));
    ColoSeleUpdateColoSele14(18, 0, Chr(SetupTabValue));
    ColoSeleUpdateColoSele14(52, 0, Chr(CostArea7));
    CostArea99 := CostArea21;
    TermKeysUpdateTermKeys16(2, 1, 'C', 'Code page');
    TermKeysUpdateTermKeys16(2, 2, 'R', 'Relaxed mode');
    TermKeysUpdateTermKeys16(2, 3, 'E', 'Erase backspace');
    TermKeysUpdateTermKeys16(2, 4, 'S', 'Scroll screen');
    TermKeysUpdateTermKeys16(2, 5, 'W', 'Wrap line');
    TermKeysUpdateTermKeys16(2, 6, 'A', 'Add linefeed');
    TermKeysUpdateTermKeys16(2, 7, 'T', 'Terminal ID');
    with CostArea24View2[InnerArg].v do
    begin
      ColoSeleUpdateColoSele16(20, 1, CostArea22, InfoTextGetInfoText3(FieldWord));
      ColoSeleUpdateColoSele14(20, 2, StriMessGetStriMess28(FieldValue10));
      ColoSeleUpdateColoSele14(20, 3, StriMessGetStriMess28(FieldValue2));
      ColoSeleUpdateColoSele14(20, 4, StriMessGetStriMess28(FieldValue3));
      ColoSeleUpdateColoSele14(20, 5, StriMessGetStriMess28(FieldValue11));
      ColoSeleUpdateColoSele14(20, 6, StriMessGetStriMess28(FieldValue4));
      ColoSeleUpdateColoSele14(20, 7, GetCostEdit(FieldValue9));
      DosUti26UpdateDosUti2611('EMULATIO.HLP', '^hSetup terminal^n');
      repeat
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        LineTimeOpenLine(26);
        LogCArea2Text := 'CRESWAT';
        Move(CostArea8, CostArea9, LogCArea2);                        { Copy the data to the destination. }
        LastKey := DosUti26ClearDosUti26(1, 7, CostArea87, CostArea23, 1, 17, 1);
        if LastKey = 13 then
        begin
          case CostArea87 of
            1:
              begin
                CostEditUpdateSelect(FieldValue8);
                ColoSeleUpdateColoSele16(20, 1, CostArea22, StriMessClearStriMess(InfoTextGetInfoText3(FieldWord), 30));
              end;
            2:
              begin
                ColoSeleUpdateColoSele25(20, 2, FieldValue10);
              end;
            3:
              begin
                ColoSeleUpdateColoSele25(20, 3, FieldValue2);
              end;
            4:
              begin
                ColoSeleUpdateColoSele25(20, 4, FieldValue3);
              end;
            5:
              begin
                ColoSeleUpdateColoSele25(20, 5, FieldValue11);
              end;
            6:
              begin
                ColoSeleUpdateColoSele25(20, 6, FieldValue4);
              end;
            7:
              begin
                CostEditUpdateSelect2(FieldValue9);
                ColoSeleUpdateColoSele16(20, 7, CostArea22, StriMessClearStriMess(GetCostEdit(FieldValue9), 10));
              end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until LastKey = 27;
    end;
    LastKey := 0;
    ColoSeleUpdateColoSele28;
  end;

  {$F+}
  procedure CostEditUpdateTerminal2(InnerArg: Byte);
  begin
    WriteMemory(CentreCol - 26, 8, CentreCol + 26, 19, CostArea20, CostArea21, 1, 1, HostArea15, '');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(18, 1, 18, 10, CostArea5);
    ColoSeleUpdateColoSele14(18, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(18, 11, #193);
    ColoSeleUpdateColoSele14(0, 0, Chr(CostArea6));
    ColoSeleUpdateColoSele14(18, 0, Chr(SetupTabValue));
    ColoSeleUpdateColoSele14(52, 0, Chr(CostArea7));
    CostArea99 := CostArea21;
    TermKeysUpdateTermKeys16(2, 1, 'C', 'Code page');
    TermKeysUpdateTermKeys16(2, 2, 'R', 'Relaxed mode');
    TermKeysUpdateTermKeys16(2, 3, 'E', 'Erase backspace');
    TermKeysUpdateTermKeys16(2, 4, 'S', 'Scroll screen');
    TermKeysUpdateTermKeys16(2, 5, 'W', 'Wrap line');
    TermKeysUpdateTermKeys16(2, 6, 'A', 'Add linefeed');
    TermKeysUpdateTermKeys16(2, 7, 'T', 'Terminal ID');
    TermKeysUpdateTermKeys16(2, 8, 'K', 'Keyboard ID');
    TermKeysUpdateTermKeys16(2, 9, 'V', 'VT print file');
    TermKeysUpdateTermKeys16(2, 10, 'L', 'Lock keyboard');
    with CostArea24View4[InnerArg] do
    begin
      ColoSeleUpdateColoSele16(20, 1, CostArea22, InfoTextGetInfoText3(FieldWord));
      ColoSeleUpdateColoSele14(20, 2, StriMessGetStriMess28(FieldValue10));
      ColoSeleUpdateColoSele14(20, 3, StriMessGetStriMess28(FieldValue2));
      ColoSeleUpdateColoSele14(20, 4, StriMessGetStriMess28(FieldValue3));
      ColoSeleUpdateColoSele14(20, 5, StriMessGetStriMess28(FieldValue11));
      ColoSeleUpdateColoSele14(20, 6, StriMessGetStriMess28(FieldValue4));
      ColoSeleUpdateColoSele14(20, 7, GetCostEdit(FieldValue9));
      ColoSeleUpdateColoSele14(20, 8, InfoTextGetInfoText5(FieldValue12));
      ColoSeleUpdateColoSele14(20, 9, CommArea);
      ColoSeleUpdateColoSele14(20, 10, StriMessGetStriMess28(FieldValue13));
      DosUti26UpdateDosUti2611('EMULATIO.HLP', '^hSetup terminal^n');
      repeat
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        LineTimeOpenLine(27);
        LogCArea2Text := 'CRESWATKVL';
        Move(CostArea8, CostArea9, LogCArea2);                        { Copy the data to the destination. }
        LastKey := DosUti26ClearDosUti26(1, 10, CostArea88, CostArea23, 1, 17, 1);
        if LastKey = 13 then
        begin
          case CostArea88 of
            1:
              begin
                CostEditUpdateSelect(FieldValue8);
                ColoSeleUpdateColoSele16(20, 1, CostArea22, StriMessClearStriMess(InfoTextGetInfoText3(FieldWord), 30));
              end;
            2:
              begin
                ColoSeleUpdateColoSele25(20, 2, FieldValue10);
              end;
            3:
              begin
                ColoSeleUpdateColoSele25(20, 3, FieldValue2);
              end;
            4:
              begin
                ColoSeleUpdateColoSele25(20, 4, FieldValue3);
              end;
            5:
              begin
                ColoSeleUpdateColoSele25(20, 5, FieldValue11);
              end;
            6:
              begin
                ColoSeleUpdateColoSele25(20, 6, FieldValue4);
              end;
            7:
              begin
                CostEditUpdateSelect2(FieldValue9);
                ColoSeleUpdateColoSele16(20, 7, CostArea22, StriMessClearStriMess(GetCostEdit(FieldValue9), 10));
              end;
            8:
              begin
                CostEditUpdateSelect3(FieldValue12);
                ColoSeleUpdateColoSele16(20, 8, CostArea22, StriMessClearStriMess(InfoTextGetInfoText5(FieldValue12),
  30));
              end;
            9:
              begin
                if SetuArea7 = 139 then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  { Check the keyboard input. }
                  LastKey := WritReseGetWritRese2(20, 9, 30, CommArea);
                end;
              end;
            10:
              begin
                ColoSeleUpdateColoSele25(20, 10, FieldValue13);
              end;
          end;
          LastKey := 0;
        end;
      until LastKey = 27;                                             { Check the keyboard input. }
    end;
    LastKey := 0;
    ColoSeleUpdateColoSele28;
  end;

  {$F+}
  procedure CostEditUpdateTerminal3(InnerArg: Byte);
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 26, 2, CentreCol + 26, 9, CostArea20, CostArea21, 3, 1, HostArea15, ' Terminal setup '+
  StriMessGetStriMess2(InnerArg)+' ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(18, 1, 18, 6, CostArea5);
    ColoSeleUpdateColoSele14(18, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(18, 7, Chr(CostArea4));
    CostArea99 := CostArea21;
    TermKeysUpdateTermKeys16(2, 1, 'E', 'Emulation');
    TermKeysUpdateTermKeys16(2, 2, 'C', 'Comment');
    TermKeysUpdateTermKeys16(2, 3, 'K', 'Keyboard file');
    ColoSeleUpdateColoSele14(28, 3, '.KBD');
    TermKeysUpdateTermKeys16(2, 4, 'S', 'Statusline');
    TermKeysUpdateTermKeys16(2, 5, 'D', 'Default color');
    TermKeysUpdateTermKeys16(2, 6, 'O', 'Options');
    with CostArea24View5[InnerArg] do
    begin
      ColoSeleUpdateColoSele16(20, 1, CostArea22, Copy(DialogsGetTerminal(FieldValue14, 0), 1, 12));
      ColoSeleUpdateColoSele14(20, 2, FieldText);
      ColoSeleUpdateColoSele14(20, 3, FieldText2);
      ColoSeleUpdateColoSele14(20, 4, StriMessGetStriMess28(FieldValue16));
      ColoSeleUpdateColoSele16(20, 5, FieldValue17, Chr(ClosArea99));
      DosUti26UpdateDosUti2611('EMULATIO.HLP', '^hSetup terminal^n');
      repeat
        LogCArea2Text := 'ECKSDO';
        Move(CostArea8, CostArea9, LogCArea2);                        { Copy the data to the destination. }
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        LineTimeOpenLine(24);
        ModeArea4 := 1;
        ModeArea40 := 339;
        LastKey := DosUti26ClearDosUti26(1, 6, CostArea85, CostArea23, 1, 17, 1);
        if (LastKey = 13) or (CostArea85 = 3) and (LastKey = 339) then
        begin
          case CostArea85 of
            1:
              begin
                ModemEdUpdateModemEd15(FieldValue14);
                ColoSeleUpdateColoSele16(20, 1, CostArea22, Copy(DialogsGetTerminal(FieldValue14, 0), 1, 12));
              end;
            2:
              begin
                SetuArea9 := WritReseGetWritRese2(20, 2, 10, FieldData);
              end;
            3:
              begin
                if LastKey = 339 then                                 { Check the keyboard input. }
                begin
                  FieldValue15 := 0;
                end
                else
                begin
                  ModemEdUpdateModemEd3('Keyboards', PbFiArea19, 'KBD', 0, FieldValue15);
                end;
                ColoSeleUpdateColoSele16(20, 3, CostArea22, StriMessClearStriMess(FieldText2, 8));
              end;
            4:
              begin
                ColoSeleUpdateColoSele25(20, 4, FieldValue16);
              end;
            5:
              begin
                SetuArea9 := ColoSeleGetColoSele4(CentreCol + 15, 4, CostArea20, CostArea21, HostArea15, FieldValue17);
                ColoSeleUpdateColoSele16(20, 5, FieldValue17, Chr(ClosArea99));
                if (FieldValue14 in [10, 11]) and (FieldValue17 and 8 = 8) then
                begin
                  TermKeysUpdateTermKeys8('Bold is not available with this colour', 1);
                end;
              end;
            6:
              begin
                case FieldValue14 of
                  1..9, 12:
                    begin
                      UpdateScreen(InnerArg);
                    end;
                  10:
                    begin
                      CostEditUpdateTerminal(InnerArg);
                    end;
                  11:
                    begin
                      CostEditUpdateTerminal2(InnerArg);
                    end;
                else
                  TermKeysUpdateTermKeys8('No additional settings', 1);
                end;
              end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until LastKey = 27;
    end;
    LastKey := 0;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
  end;

  {$F+}
  procedure CostEditUpdateCostEdit5;
  var
    Value2: TByteArray1;
    {$F+}
    procedure CostEditUpdateTerminal4;
    var
      Value3: Byte;
      Temp: TByteArray1;
    begin
      for Value3 := 1 to 16 do
      begin
        if CostArea24View[Value3].v <> 0 then
        begin
          ColoSeleUpdateColoSele16(1, Value3, ModeArea44, Chr(ClosArea99));
        end
        else
        begin
          ColoSeleUpdateColoSele16(1, Value3, ModeArea44, ' ');
        end;
        ColoSeleUpdateColoSele16(2, Value3, CostArea21, StriMessClearStriMess(DialogsGetTerminal(ModeArea68View[Value3].v,
  0), 51)+
ModeArea69View[Value3]);
      end;
    end;

  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(ScreenCols - 66, 2, ScreenCols - 2, 19, CostArea20, CostArea21, 3, 1, HostArea15,
  ' Setup Terminal slots ');
    CostEditUpdateTerminal4;
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele14(14, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(14, 17, Chr(CostArea4));
    ColoSeleUpdateColoSele10(14, 1, 14, 16, CostArea20);
    ColoSeleUpdateColoSele16(23, 17, CostArea20, Chr(ModeArea6)+' Press SPACE to enable/disable '+Chr(ModeArea5));
    ColoSeleUpdateColoSele10(24, 17, 54, 17, HostArea15);
    repeat
      DosUti26UpdateDosUti2611('EMULATIO.HLP', '^hDefault terminal^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      ModeArea4 := 1;
      ModeArea40 := 32;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 16, CostArea84, CostArea23, 1, 13, 0);
      if LastKey = 32 then
      begin
        CostArea24View6[CostArea84].v := CostArea24View[CostArea84].v = 0;
        if CostArea24View[CostArea84].v <> 0 then
        begin
          ColoSeleUpdateColoSele16(1, CostArea84, ModeArea44, Chr(ClosArea99));
        end
        else
        begin
          ColoSeleUpdateColoSele16(1, CostArea84, ModeArea44, ' ');
        end;
      end
      else if LastKey = 13 then
      begin
        CostEditUpdateTerminal3(CostArea84);
        CostEditUpdateTerminal4;
      end;
    until LastKey = 27;                                               { Check the keyboard input. }
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
    LastKey := 0;
  end;

  {$F+}
  procedure OpenSetup;
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 26, 14, CentreCol + 26, 18, CostArea20, CostArea21, 3, 1, HostArea15, ' Doorway setup ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(18, 1, 18, 3, CostArea5);
    ColoSeleUpdateColoSele14(18, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(18, 4, Chr(CostArea4));
    CostArea99 := CostArea21;
    TermKeysUpdateTermKeys16(2, 1, 'A', 'Auto Doorway');
    TermKeysUpdateTermKeys16(2, 2, 'R', 'Remote printing');
    TermKeysUpdateTermKeys16(2, 3, 'P', 'Print file');
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(20, 1, StriMessGetStriMess28(WritArea110));
    ColoSeleUpdateColoSele14(20, 2, StriMessGetStriMess28(CostArea25));
    ColoSeleUpdateColoSele14(20, 3, CostArea26);
    DosUti26UpdateDosUti2611('EMULATIO.HLP', '^hDoorway setup^n');
    ClosArea71 := 1;
    repeat
      LogCArea2Text := 'ARP';
      Move(CostArea8, CostArea9, LogCArea2);                          { Copy the data to the destination. }
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      LineArea := 'Allow automatic Doorway start/stop commands';
      LineArea2 := 'Allow printing from remote printer on local printer';
      LineArea3 := 'Redirect remote printing on PRN,LPT1,LPT2,LPT3 to here';
      LastKey := DosUti26ClearDosUti26(1, 3, ClosArea71, CostArea23, 1, 17, 1);
      if LastKey = 13 then
      begin
        case ClosArea71 of
          1:
            begin
              ColoSeleUpdateColoSele25(20, 1, WritArea110);
            end;
          2:
            begin
              ColoSeleUpdateColoSele25(20, 2, CostArea25);
            end;
          3:
            begin
              if SetuArea7 = 139 then
              begin
                DialogsUpdateMenu;
              end
              else
              begin
                SetuArea9 := WritReseGetWritRese2(20, 3, 30, CostArea26);
              end;
            end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    LastKey := 0;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
  end;

begin
  WriteMemory(CentreCol - 7, 12, CentreCol + 17, 18, CostArea20, CostArea21, 3, 1, HostArea15, ' Emulation setup ');
  CostArea99 := CostArea21;
  TermKeysUpdateTermKeys16(2, 1, 'D', 'Default terminal');
  TermKeysUpdateTermKeys16(2, 2, 'S', 'Setup terminal');
  TermKeysUpdateTermKeys16(2, 3, 'E', 'Edit keyboard');
  TermKeysUpdateTermKeys16(2, 4, 'O', 'Doorway setup');
  TermKeysUpdateTermKeys16(2, 5, 'R', 'Reset all terminals');
  DosUti26UpdateDosUti2611('EMULATIO.HLP', '');
  repeat
    CostArea9 := 68;
    ModeArea27 := 83;
    CostArea10 := 69;
    ModeArea28 := 79;
    ModeArea29 := 82;
    LineTimeOpenLine(23);
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 5, CostArea83, CostArea23, 1, 0, 1);
    if LastKey = 13 then
    begin
      case CostArea83 of
        1:
          begin
            ModemEdUpdateTerminal(ModeArea70);
          end;
        2:
          begin
            CostEditUpdateCostEdit5;
          end;
        3:
          begin
            LogCArea2 := 0;
            ModemEdUpdateModemEd3('Keyboards', PbFiArea19, 'KBD', 0, LogCArea2);
            if LogCArea2 <> 0 then
            begin
              { Start the directory search. }
              FindFirst(PbFiArea19+LogCArea2Text+'.KBD', 32, SearchRec(ModeArea76View));
              if DosStatus <> 0 then
              begin
                if DialogsGetDialogs11('Copy from another .KBD file ?', 0, 1) <> 0 then
                begin
                  ModemEdUpdateModemEd3('Keyboards', PbFiArea19, 'KBD', 0, DownArea23);
                  ClearLoad(DownArea23Text);
                end
                else
                begin
                  FillChar(DialArea29Value, 2000, 0);                 { Initialise the work area. }
                end;
                UpdateKeybWrit(LogCArea2Text, 1, 0);
              end
              else
              begin
                UpdateKeybWrit(LogCArea2Text, 0, 1);
              end;
            end;
            LastKey := 0;
          end;
        4:
          begin
            OpenSetup;
          end;
        5:
          begin
            if (DialogsGetDialogs11('Set all your terminal settings to default and loose changes', 0, 0) <> 0) and (
  DialogsGetDialogs11(
'Are you sure', 0, 0) <> 0) then
            begin
              ClearPbServ;
            end;
          end;
      end;
    end;
  until LastKey = 27;                                                 { Check the keyboard input. }
  LastKey := 0;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure CostEditUpdateCostEdit7;
  {$F+}
  procedure CostEditUpdateUser;
  var
    Value2: Byte;
  begin
    WriteMemory(CentreCol - 25, 8, CentreCol + 25, 12, CostArea20, CostArea21, 3, 1, HostArea15, ' New user settings ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(18, 1, 18, 3, CostArea5);
    ColoSeleUpdateColoSele14(18, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(18, 4, Chr(CostArea4));
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(2, 1, 'Security');
    ColoSeleUpdateColoSele14(2, 2, 'Time per day');
    ColoSeleUpdateColoSele14(2, 3, 'Expire days');
    ColoSeleUpdateColoSele10(2, 1, 2, 3, ModeArea44);
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(20, 1, TwoObjeClearWrite(CostArea39));
    ColoSeleUpdateColoSele14(20, 2, StriMessGetStriMess2(CostArea40));
    ColoSeleUpdateColoSele14(20, 3, StriMessGetStriMess2(CostArea41));
    Value2 := 1;
    DosUti26UpdateDosUti2611('HOSTSETT.HLP', '^hNew user^n');
    repeat
      LogCArea2Text := 'STE';
      Move(CostArea8, CostArea9, LogCArea2);                          { Copy the data to the destination. }
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      LineArea := 'Which security to give new users';
      LineArea2 := 'How many minutes should new users be allowed to stay online';
      LineArea3 := 'How many days to give new users before their account expire';
      LastKey := DosUti26ClearDosUti26(1, 3, Value2, CostArea23, 1, 17, 1);
      if LastKey = 13 then
      begin
        case Value2 of
          1:
            begin
              TwoObjeUpdateTwoObje3(CostArea39);
              ColoSeleUpdateColoSele14(20, 1, StriMessClearStriMess(TwoObjeClearWrite(CostArea39), 20));
              if CostArea39 = 83 then
              begin
                TermKeysUpdateTermKeys8('WARNING, supervisor security gives full access', 1);
              end;
            end;
          2:
            begin
              { Check the keyboard input. }
              LastKey := DosUti26GetDosUti2614(20, 2, CostArea22, SetuArea17, 4, 1440, CostArea40Value);
            end;
          3:
            begin
              LastKey := DosUti26GetDosUti2614(20, 3, CostArea22, SetuArea17, 4, 3650, CostArea41Value);
            end;
        end;
        LastKey := 0;
      end;
    until LastKey = 27;
    LastKey := 0;                                                     { Check the keyboard input. }
    ColoSeleUpdateColoSele28;
  end;

  {$F+}
  function GetUser: TStr30;
  begin
    case CostArea38 of
      0:
        begin
          GetUser := 'Nothing';
        end;
      1:
        begin
          GetUser := 'Change to normal security';
        end;
      2:
        begin
          GetUser := 'Change to new user defaults';
        end;
      3:
        begin
          GetUser := 'Delete';
        end;
    end;
  end;

  {$F+}
  procedure CostEditUpdateUser2;
  var
    Value2: Byte;
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 38, 9, CentreCol + 38, 19, CostArea20, CostArea21, 3, 1, HostArea15, ' User external ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele14(15, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(15, 10, Chr(CostArea4));
    ColoSeleUpdateColoSele11(15, 1, 15, 9, CostArea5);
    ColoSeleUpdateColoSele14(15, 7, #195+ClearStriMess(InfoArea, 60)+#180);
    ColoSeleUpdateColoSele14(26, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(26, 7, #193);
    ColoSeleUpdateColoSele11(26, 1, 26, 6, CostArea5);
    for WritArea38Index := 1 to 2 do
    begin
      ColoSeleUpdateColoSele16(2, WritArea38Value, CostArea21, 'All users');
    end;
    ColoSeleUpdateColoSele16(2, 3, CostArea21, TwoObjeClearWrite(80));
    ColoSeleUpdateColoSele16(2, 4, CostArea21, TwoObjeClearWrite(67));
    for WritArea38Index := 5 to 6 do
    begin
      ColoSeleUpdateColoSele16(2, WritArea38Value, CostArea21, TwoObjeClearWrite(83));
    end;
    ColoSeleUpdateColoSele14(18, 8, '!P=COM1-8 !C=COM0-7 !0=DownPath !E=No Shell !@=listfile');
    ColoSeleUpdateColoSele14(18, 9, '!M=Swap !W=Wait  !B=Baud !L=Link !I=Irq  !A=Addr !H=Hex');
    CostArea99 := CostArea22;
    for WritArea38Index := 1 to 6 do
    begin
      ColoSeleUpdateColoSele14(17, WritArea38Value, CostArea37View2[WritArea38]);
      ColoSeleUpdateColoSele14(28, WritArea38Value, CostArea43View[WritArea38]);
    end;
    Value2 := 1;
    repeat
      DosUti26UpdateDosUti2611('HOSTSETT.HLP', '^hUser external^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      for WritArea38Index := 1 to 2 do
      begin
        ModeArea15View[WritArea38] := 'Utility that all users have access to';
      end;
      LineArea3 := 'Utility that priviledges, co-sysops and supervisors have access to';
      LineArea4 := 'Utility that co-sysops and supervisors have access to';
      for WritArea38Index := 5 to 6 do
      begin
        ModeArea15View[WritArea38] := 'Utility that ONLY supervisors have access to';
      end;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 6, Value2, CostArea23, 1, 14, 1);
      if LastKey <> 27 then
      begin
        SetuArea9 := WritReseGetWritRese2(17, Value2, 8, CostArea37View[Value2].v);
        if SetuArea9 = 13 then
        begin
          SetuArea9 := WritReseGetWritRese2(28, Value2, 44, CostArea43View2[Value2].v);
        end;
        LastKey := 0;
      end;
    until LastKey = 27;                                               { Check the keyboard input. }
    LastKey := 0;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
  end;

begin
  WriteMemory(CentreCol - 38, 2, CentreCol + 38, 21, CostArea20, CostArea21, 3, 1, HostArea15, ' Host settings ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(16, 1, 16, 18, CostArea5);
  ColoSeleUpdateColoSele14(16, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(16, 19, Chr(CostArea4));
  CostArea99 := CostArea21;
  TermKeysUpdateTermKeys16(2, 1, 'T', 'Host path');
  TermKeysUpdateTermKeys16(2, 2, 'H', 'Host init');
  TermKeysUpdateTermKeys16(2, 3, 'O', 'Open system');
  TermKeysUpdateTermKeys16(2, 4, 'S', 'Send path');
  TermKeysUpdateTermKeys16(2, 5, 'R', 'Receive path');
  TermKeysUpdateTermKeys16(2, 6, 'D', 'Shut down pwd');
  TermKeysUpdateTermKeys16(2, 7, 'A', 'Allow sound');
  TermKeysUpdateTermKeys16(2, 8, 'I', 'Ring count');
  TermKeysUpdateTermKeys16(2, 9, 'C', 'Callback wait');
  TermKeysUpdateTermKeys16(2, 10, 'F', 'Fax receive');
  TermKeysUpdateTermKeys16(2, 11, 'X', 'Fax init');
  TermKeysUpdateTermKeys16(2, 12, 'N', 'Fax answer');
  TermKeysUpdateTermKeys16(2, 13, 'L', 'Fax internal');
  TermKeysUpdateTermKeys16(2, 14, 'M', 'Fax command');
  TermKeysUpdateTermKeys16(2, 15, 'P', 'Expire');
  TermKeysUpdateTermKeys16(2, 16, 'W', 'New user');
  TermKeysUpdateTermKeys16(2, 17, 'E', 'After user');
  TermKeysUpdateTermKeys16(2, 18, 'U', 'User external');
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(18, 1, CostArea27Text);
  ColoSeleUpdateColoSele14(18, 2, CostArea28);
  ColoSeleUpdateColoSele14(18, 3, StriMessGetStriMess28(FileArea75));
  ColoSeleUpdateColoSele14(18, 4, CostArea29);
  ColoSeleUpdateColoSele14(18, 5, CostArea30);
  ColoSeleUpdateColoSele14(18, 6, TermKeysGetTermKeys14(CostArea31));
  ColoSeleUpdateColoSele14(18, 7, StriMessGetStriMess28(FileArea76));
  ColoSeleUpdateColoSele14(18, 8, StriMessGetStriMess2(CostArea32));
  ColoSeleUpdateColoSele14(18, 9, StriMessGetStriMess2(FileArea77));
  ColoSeleUpdateColoSele14(18, 10, StriMessGetStriMess28(FileArea78));
  ColoSeleUpdateColoSele14(18, 11, CostArea33);
  ColoSeleUpdateColoSele14(18, 12, CostArea34);
  ColoSeleUpdateColoSele14(18, 13, StriMessGetStriMess28(CostArea35));
  ColoSeleUpdateColoSele14(18, 14, CostArea36);
  ColoSeleUpdateColoSele14(18, 15, GetUser);
  ColoSeleUpdateColoSele14(18, 17, CostArea42);
  repeat
    LogCArea2Text := 'THOSRDAICFXNLMPWEU';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    DosUti26UpdateDosUti2611('HOSTSETT.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    LineTimeOpenLine(28);
    LastKey := DosUti26ClearDosUti26(1, 18, CostArea89, CostArea23, 1, 15, 1);
    if LastKey = 13 then
    begin
      case CostArea89 of
        1:
          begin
            repeat
              CostArea := 1;
              SetuArea9 := DosUti26GetDosUti2611(18, 1, CostArea22, SetuArea17, 45, CostArea27View,
  AllCharsView-ModemCharsView);
              CostArea := 0;
              CostArea27View := StriMessGetStriMess23(StriMessGetStriMess12(CostArea27Text, [32]));
              ColoSeleUpdateColoSele14(18, 1, StriMessClearStriMess(CostArea27Text, 47));
            until TermScrFindDirectory(CostArea27Text) <> 0;
          end;
        2:
          begin
            SetuArea9 := WritReseGetWritRese2(18, 2, 57, CostArea28);
          end;
        3:
          begin
            ColoSeleUpdateColoSele25(18, 3, FileArea75);
          end;
        4:
          begin
            repeat
              CostArea := 1;
              SetuArea9 := DosUti26GetDosUti2611(18, 4, CostArea22, SetuArea17, 45, CostArea29,
  AllCharsView-ModemCharsView);
              CostArea := 0;
              CostArea29 := StriMessGetStriMess23(StriMessGetStriMess12(CostArea29, [32]));
              ColoSeleUpdateColoSele14(18, 4, StriMessClearStriMess(CostArea29, 47));
            until TermScrFindDirectory(CostArea29) <> 0;
          end;
        5:
          begin
            repeat
              CostArea := 1;
              SetuArea9 := DosUti26GetDosUti2611(18, 5, CostArea22, SetuArea17, 45, CostArea30,
  AllCharsView-ModemCharsView);
              CostArea := 0;
              CostArea30 := StriMessGetStriMess23(StriMessGetStriMess12(CostArea30, [32]));
              ColoSeleUpdateColoSele14(18, 5, StriMessClearStriMess(CostArea30, 47));
            until TermScrFindDirectory(CostArea30) <> 0;
          end;
        6:
          begin
            SetDialogsPassword(CostArea31Value);
            CostArea31 := CostArea31;
            CostArea := 1;
            CostArea2 := 0;
            repeat
              { Check the keyboard input. }
              LastKey := DosUti26GetDosUti2611(18, 6, CostArea22, SetuArea17, 24, CostArea31, AllCharsView);
            until (LastKey = 27) or (DialogsAllocBufferPassword(CostArea31Value, 24, 1) <> 0);
            CostArea2 := 1;
            CostArea := 0;
            ColoSeleUpdateColoSele14(18, 6, TermKeysGetTermKeys14(CostArea31));
          end;
        7:
          begin
            ColoSeleUpdateColoSele25(18, 7, FileArea76);
          end;
        8:
          begin
            SetuArea9 := DosUti26GetDosUti2612(18, 8, CostArea22, SetuArea17, 3, 100, CostArea32);
          end;
        9:
          begin
            SetuArea9 := DosUti26GetDosUti2612(18, 9, CostArea22, SetuArea17, 3, 255, FileArea77);
          end;
        10:
          begin
            ColoSeleUpdateColoSele25(18, 10, FileArea78);
          end;
        11:
          begin
            if DialogsGetDialogs11('Select from list', 0, 1) <> 0 then
            begin
              UpdateInitOpen(LogCArea2Text);
              CostArea33 := Copy(LogCArea2Text, 1, 58);               { Extract the required part of the string. }
              ColoSeleUpdateColoSele14(18, 11, StriMessClearStriMess(CostArea33, 57));
            end
            else
            begin
              SetuArea9 := WritReseGetWritRese2(18, 11, 57, CostArea33);
            end;
          end;
        12:
          begin
            SetuArea9 := WritReseGetWritRese2(18, 12, 57, CostArea34);
          end;
        13:
          begin
            ColoSeleUpdateColoSele25(18, 13, CostArea35);
          end;
        14:
          begin
            SetuArea9 := WritReseGetWritRese2(18, 14, 50, CostArea36View);
          end;
        15:
          begin
            Inc(CostArea38);
            if CostArea38 > 3 then
            begin
              CostArea38 := 0;
            end;
            ColoSeleUpdateColoSele16(18, 15, CostArea22, StriMessClearStriMess(GetUser, 30));
          end;
        16:
          begin
            CostEditUpdateUser;
          end;
        17:
          begin
            SetuArea9 := WritReseGetWritRese2(18, 17, 46, CostArea42View);
          end;
        18:
          begin
            CostEditUpdateUser2;
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure CostEditUpdateCostEdit8;
  {$F+}
  procedure CostEditUpdateName;
  begin
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, 23, CostArea20, CostArea21, 3, 0, HostArea15, ' Login strings ');
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(7, 1, 'Incoming name questions             Incoming password questions');
    for WritArea38Index := 1 to 20 do
    begin
      ColoSeleUpdateColoSele14(2, WritArea38 + 1, StriMessGetStriMess(WritArea38, 2));
    end;
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(5, 1, 5, 21, CostArea5);
    ColoSeleUpdateColoSele14(5, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(5, 22, Chr(CostArea4));
    CostArea99 := CostArea22;
    for WritArea38Index := 1 to 20 do
    begin
      ColoSeleUpdateColoSele14(7, WritArea38 + 1, DosUArea42View[WritArea38]);
      ColoSeleUpdateColoSele14(43, WritArea38 + 1, DosUArea43View[WritArea38]);
    end;
    LineTimeOpenLine(31);
    repeat
      DosUti26UpdateDosUti2611('LOGINSCR.HLP', '^hLogin strings^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(2, 20, CostArea92, CostArea23, 1, 4, 1);
      if LastKey = 13 then
      begin
        CostArea := 1;
        SetuArea9 := WritReseGetWritRese2(7, CostArea92 + 1, 35, DosUArea42View[CostArea92]);
        ColoSeleUpdateColoSele14(7, CostArea92 + 1, DosUArea42View[CostArea92]);
        if SetuArea9 = 13 then
        begin
          SetuArea9 := WritReseGetWritRese2(43, CostArea92 + 1, 35, DosUArea43View[CostArea92]);
          ColoSeleUpdateColoSele14(43, CostArea92 + 1, DosUArea43View[CostArea92]);
        end;
        CostArea := 0;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    LastKey := 0;
    ColoSeleUpdateColoSele28;
  end;

  {$F+}
  procedure UpdateSend;
  begin
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, 23, CostArea20, CostArea21, 3, 0, HostArea15, ' Mini Scripts ');
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(2, 1, 'Login type                            Mini script');
    ColoSeleUpdateColoSele16(0, 18, CostArea20, Chr(CostArea6)+ClearStriMess(InfoArea, 78)+Chr(CostArea7));
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(2, 19, ('!Dx Delay x seconds      !E  Send esc'+'apes      !W   Wait for name question'));
    ColoSeleUpdateColoSele14(2, 20, '!N  Send full name       !F  Send First name   !L   Send Last name');
    ColoSeleUpdateColoSele14(2, 21, ('!P  Wait/Send password   !I  IEMSI '+'off         !num (0-255, !13=Return)'));
    CostArea99 := CostArea22;
    for WritArea38Index := 1 to 16 do
    begin
      ColoSeleUpdateColoSele14(2, WritArea38 + 1, WritArea111View[WritArea38]);
      ColoSeleUpdateColoSele14(40, WritArea38 + 1, DosUArea44View[WritArea38]);
    end;
    LineTimeOpenLine(32);
    repeat
      DosUti26UpdateDosUti2611('LOGINSCR.HLP', '^hMini scripts^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(2, 16, CostArea91, CostArea23, 2, 38, 1);
      if LastKey = 13 then
      begin
        SetuArea9 := WritReseGetWritRese2(2, CostArea91 + 1, 37, WritArea111View[CostArea91]);
        if SetuArea9 = 13 then
        begin
          SetuArea9 := WritReseGetWritRese2(40, CostArea91 + 1, 38, DosUArea44View[CostArea91]);
        end;
        LastKey := 0;
      end;
    until LastKey = 27;                                               { Check the keyboard input. }
    LastKey := 0;
    ColoSeleUpdateColoSele28;
  end;

begin
  WriteMemory(CentreCol - 10, 10, CentreCol + 32, 15, CostArea20, CostArea21, 3, 1, HostArea15,
  ' Login strings/scripts ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(17, 1, 17, 4, CostArea5);
  ColoSeleUpdateColoSele14(17, 5, Chr(CostArea4));
  CostArea99 := CostArea21;
  TermKeysUpdateTermKeys16(2, 1, 'C', 'Script delay');
  TermKeysUpdateTermKeys16(2, 2, 'L', 'Login timeout');
  TermKeysUpdateTermKeys16(2, 3, 'S', 'Strings');
  TermKeysUpdateTermKeys16(2, 4, 'M', 'Mini Scripts');
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(19, 1, StriMessGetStriMess2(CostArea44));
  ColoSeleUpdateColoSele14(19, 2, StriMessGetStriMess2(CostArea45));
  repeat
    LogCArea2Text := 'CLSM';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    LineTimeOpenLine(30);
    DosUti26UpdateDosUti2611('LOGINSCR.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    LastKey := DosUti26ClearDosUti26(1, 4, CostArea90, CostArea23, 1, 16, 1);
    if LastKey = 13 then
    begin
      case CostArea90 of
        1:
          begin
            SetuArea9 := DosUti26GetDosUti2612(19, 1, CostArea22, SetuArea17, 3, 255, CostArea44);
          end;
        2:
          begin
            SetuArea9 := DosUti26GetDosUti2612(19, 2, CostArea22, SetuArea17, 3, 255, CostArea45);
          end;
        3:
          begin
            CostEditUpdateName;
          end;
        4:
          begin
            UpdateSend;
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure CostEditUpdateCostEdit11;
  {$F+}
  procedure CostEditUpdateCostEdit10;
  var
    Value2: Byte;
    {$F+}
    procedure CostEditWriteWrite;
    var
      Value3: Byte;
      Temp2: TStr80;
      Value4: Byte absolute Temp2;
    begin
      CostArea18 := StriMessGetStriMess35(CostArea18, 83312654);
      CostArea19 := StriMessGetStriMess35(CostArea19, 85654);
      WriteMemory(CentreCol - 37, 8, CentreCol + 37, 12, CostArea20, CostArea21, 3, 1, HostArea15, ' Encrypted logfile ');
      CostArea99 := CostArea20;
      ColoSeleUpdateColoSele11(25, 1, 25, 3, CostArea5);
      ColoSeleUpdateColoSele14(25, 0, Chr(CostArea3));
      ColoSeleUpdateColoSele14(25, 4, Chr(CostArea4));
      CostArea99 := CostArea21;
      ColoSeleUpdateColoSele14(2, 1, 'Secondary logfile');
      ColoSeleUpdateColoSele14(2, 2, 'Password');
      ColoSeleUpdateColoSele14(2, 3, 'Decrypt/View logfile');
      ColoSeleUpdateColoSele10(2, 1, 2, 3, ModeArea44);
      CostArea99 := CostArea22;
      ColoSeleUpdateColoSele14(27, 1, CostArea18);
      ColoSeleUpdateColoSele14(27, 2, TermKeysGetTermKeys14(CostArea19));
      Value3 := 1;
      repeat
        CostArea9 := 83;
        ModeArea27 := 80;
        CostArea10 := 68;
        LineArea := 'Filename of extra logfile';
        LineArea2 := 'Password to use when encrypting logfile';
        LineArea3 := 'Decrypt and view encrypted logfile';
        DosUti26UpdateDosUti2611('USERSSET.HLP', '^hEncrypt logfile^n');
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        { Check the keyboard input. }
        LastKey := DosUti26ClearDosUti26(1, 3, Value3, CostArea23, 1, 24, 1);
        if LastKey = 13 then
        begin
          if SetuArea7 <> 187 then
          begin
            DialogsUpdateMenu;
          end
          else
          begin
            case Value3 of
              1:
                begin
                  WritReseGetWritRese2(27, 1, 45, CostArea18);
                  { Associate the file with its DOS name. }
                  Assign(WritArea122View2, StriMessGetStriMess38(CostArea18));
                end;
              2:
                begin
                  CostArea := 1;
                  CostArea2 := 0;
                  repeat
                    LastKey := WritReseGetWritRese2(27, 2, 16, CostArea19);
                  until (LastKey = 27) or (DialogsAllocBufferPassword(CostArea19Value, 16, 1) <> 0);
                  CostArea2 := 1;
                  CostArea := 0;
                  ColoSeleUpdateColoSele14(27, 2, TermKeysGetTermKeys14(CostArea19));
                  CostArea98 := GetPhoneUI(StriMessGetStriMess35(CostArea19, 85654));
                end;
              3:
                begin
                  LogCArea2Text := 'DECRYPT.LOG';
                  SetuArea9 := TermKeysGetTermKeys17(LogCArea2, 'Enter new filename', 39, AllCharsView);
                  if SetuArea9 = 13 then
                  begin
                    Reset(WritArea122View2, 81);                      { Open an existing file. }
                    if IOResult <> 0 then
                    begin
                      TermKeysUpdateTermKeys8('Could not open '+CostArea18, 1);
                    end
                    else
                    begin
                      Assign(LogCArea20, LogCArea2Text);
                      Rewrite(LogCArea20);
                      if IOResult <> 0 then
                      begin
                        TermKeysUpdateTermKeys8('Could not write to '+LogCArea2Text, 1);
                      end
                      else
                      begin
                        TermKeysUpdateTermKeys7('Decrypting');
                        while Byte(Eof(WritArea122View2)) = 0 do      { Check for the end of the file. }
                        begin
                          RandSeed := CostArea98;
                          Read(WritArea122View, Value4);
                          if CostArea98<>0 then
                          begin
                            for WritArea38Index := 0 to 80 do
                            begin
                              Mem[SSeg: Ofs(Value4) + WritArea38] := Mem[SSeg: Ofs(Value4) + WritArea38] xor Random(256);
                            end;
                          end;
                          { Finish the output line. }
                          WriteLn(LogCArea20, Copy(Temp2, 1, 80));
                        end;
                        Close(LogCArea20);
                        ColoSeleUpdateColoSele28;
                        if IOResult <> 0 then
                        begin
                          TermKeysUpdateTermKeys8('Write error', 1);
                        end
                        else
                        begin
                          ReportDialogsList(LogCArea2Text, 0);
                          if DialogsGetDialogs11('Erase '+LogCArea2Text, 0, 1) <> 0 then
                          begin
                            Erase(LogCArea20View);                    { Remove the file from disk. }
                          end;
                        end;
                      end;
                      Close(WritArea122View2);
                      KeysArea22 := IOResult;
                    end;
                  end;
                end;
            end;
          end;
        end;
      until LastKey = 27;                                             { Check the keyboard input. }
      ColoSeleUpdateColoSele28;
      CostArea19 := StriMessGetStriMess35(CostArea19, 85654);
      CostArea18 := StriMessGetStriMess35(CostArea18, 83312654);
      LastKey := 0;
    end;

    {$F+}
    procedure CostEditUpdateCostEdit9;
    var
      Value3: Byte;
      {$F+}
      procedure WriteMenu;
      var
        Temp3: TFileB;
        Temp4: TByteArray1;
        Value5: Byte absolute Temp3;
        Temp5: TFile absolute Temp3;
      begin
        TermKeysSetReset2(Value5);
        if ClosArea71 <> 0 then
        begin
          TermKeysUpdateTermKeys8('Lock error', 1);
        end
        else
        begin
          {$I+}Seek(Temp5, WritArea41 + 6);
          FidoArea4 := 5;
          CostArea11Value := FidoArea4;
          Write(Temp3, FidoArea4);                                    { Send the next part of the output. }
          CostArea12 := StriMessGetStriMess35(StriMessClearStriMess(CostArea12, 69), 56363);
          for WritArea38Index := 0 to 69 do
          begin
            FidoArea4 := CostArea12View[WritArea38];
            Write(Temp3, FidoArea4);
          end;
          CostArea13 := StriMessGetStriMess35(StriMessClearStriMess(CostArea13, 69), 12345);
          for WritArea38Index := 0 to 69 do
          begin
            FidoArea4 := CostArea13View[WritArea38];
            Write(Temp3, FidoArea4);                                  { Send the next part of the output. }
          end;
          CostArea14 := StriMessGetStriMess35(StriMessClearStriMess(CostArea14, 69), 3421);
          for WritArea38Index := 0 to 69 do
          begin
            FidoArea4 := CostArea14View[WritArea38];
            Write(Temp3, FidoArea4);
          end;
          Close(Temp5);
          TermKeysUpdateTermKeys8('Locked', 1);
        end;
      end;

    begin
      WriteMemory(CentreCol - 39, 8, CentreCol + 39, 13, CostArea20, CostArea21, 3, 1, HostArea15, ' Network lock ');
      CostArea99 := CostArea20;
      ColoSeleUpdateColoSele11(7, 1, 7, 4, CostArea5);
      ColoSeleUpdateColoSele14(7, 0, Chr(CostArea3));
      ColoSeleUpdateColoSele14(7, 5, Chr(CostArea4));
      CostArea99 := CostArea21;
      ColoSeleUpdateColoSele14(2, 1, 'Lock');
      ColoSeleUpdateColoSele14(2, 2, 'EXE');
      ColoSeleUpdateColoSele14(2, 3, 'KEY');
      ColoSeleUpdateColoSele14(2, 4, 'CFG');
      ColoSeleUpdateColoSele10(2, 1, 2, 4, ModeArea44);
      CostArea99 := CostArea22;
      CostArea12 := PhonArea17+'EXE';
      GetClosRe10(CostArea12);
      CostArea13 := PhonArea17+'KEY';
      GetClosRe10(CostArea13);
      CostArea14 := PhonArea17+'CFG';
      GetClosRe10(CostArea14);
      ColoSeleUpdateColoSele14(9, 2, CostArea12);
      ColoSeleUpdateColoSele14(9, 3, CostArea13);
      ColoSeleUpdateColoSele14(9, 4, CostArea14);
      Value3 := 1;
      repeat
        CostArea9 := 76;
        ModeArea27 := 69;
        CostArea10 := 75;
        ModeArea28 := 67;
        LineArea := 'Lock Terminate';
        LineArea2 := 'Path and filename to TERMINAT.EXE';
        LineArea3 := 'Path to keyfile, please rename the keyfile and make it hidden';
        LineArea4 := 'Path to the only configuration file that can be used';
        DosUti26UpdateDosUti2611('USERSSET.HLP', '^hNetwork lock^n');
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        { Check the keyboard input. }
        LastKey := DosUti26ClearDosUti26(1, 4, Value3, CostArea23, 1, 6, 1);
        if LastKey = 13 then
        begin
          case Value3 of
            1:
              begin
                if SetuArea7 <> 187 then
                begin
                  DialogsUpdateMenu;
                end
                else if CostArea11Value = 4 then
                begin
                  if DialogsGetDialogs11('Remember to keep a backup of TERMINAT.EXE, continue', 0, 0) <> 0 then
                  begin
                    WriteMenu;
                    ColoSeleUpdateColoSele28;
                    Exit;
                  end;
                end
                else
                begin
                  TermKeysUpdateTermKeys8('Already locked', 1);
                end;
              end;
            2:
              begin
                CostArea := 1;
                CostArea2 := 0;
                { Check the keyboard input. }
                LastKey := WritReseGetWritRese2(9, 2, 69, CostArea12);
                CostArea2 := 1;
                CostArea := 0;
              end;
            3:
              begin
                CostArea := 1;
                CostArea2 := 0;
                LastKey := WritReseGetWritRese2(9, 3, 69, CostArea13);
                CostArea2 := 1;
                CostArea := 0;
              end;
            4:
              begin
                CostArea := 1;
                CostArea2 := 0;
                { Check the keyboard input. }
                LastKey := WritReseGetWritRese2(9, 4, 69, CostArea14);
                CostArea2 := 1;
                CostArea := 0;
              end;
          end;
          LastKey := 0;
        end;
      until LastKey = 27;
      ColoSeleUpdateColoSele28;
      LastKey := 0;
    end;

  begin
    if TermKeysGetTermKeys2(7) <> 0 then
    begin
      ScrArea29 := @DosUti26UpdateDosUti26;
      for WritArea38Index := 1 to 8 do
      begin
        CostArea16View[WritArea38] := StriMessGetStriMess35(CostArea16View[WritArea38], 542323);
      end;
      WriteMemory(2, 4, 46, 15, CostArea20, CostArea21, 3, 1, HostArea15, ' Security ');
      CostArea99 := CostArea20;
      ColoSeleUpdateColoSele11(20, 1, 20, 10, CostArea5);
      ColoSeleUpdateColoSele14(20, 0, Chr(CostArea3));
      ColoSeleUpdateColoSele14(20, 11, Chr(CostArea4));
      CostArea99 := CostArea21;
      TermKeysUpdateTermKeys16(2, 1, 'C', 'Configuration');
      TermKeysUpdateTermKeys16(2, 2, 'P', 'Phonebook');
      TermKeysUpdateTermKeys16(2, 3, 'O', 'Point system');
      TermKeysUpdateTermKeys16(2, 4, 'F', 'File manager');
      TermKeysUpdateTermKeys16(2, 5, 'S', 'Screen blanker');
      TermKeysUpdateTermKeys16(2, 6, 'M', 'Comm Parameters');
      TermKeysUpdateTermKeys16(2, 7, 'E', 'Security menu');
      TermKeysUpdateTermKeys16(2, 8, 'A', 'Fax manager');
      TermKeysUpdateTermKeys16(2, 9, 'N', 'Encrypt logfile');
      CostArea99 := CostArea22;
      for WritArea38Index := 1 to 8 do
      begin
        ColoSeleUpdateColoSele14(22, WritArea38Value, TermKeysGetTermKeys14(CostArea16View[WritArea38]));
      end;
      Value2 := 1;
      repeat
        LogCArea2Text := 'CPOFSMEANT';
        Move(CostArea8, CostArea9, LogCArea2);                        { Copy the data to the destination. }
        CostArea99 := CostArea21;
        if CostArea11Value = 4 then
        begin
          TermKeysUpdateTermKeys16(2, 10, 'T', 'Network lock');
        end
        else
        begin
          ColoSeleUpdateColoSele14(2, 10, '-> Locked <-');
        end;
        LogCArea2Text := 'Administrator password to access ';
        LineArea := LogCArea2Text+'configuration menu (Alt-O)';
        LineArea2 := LogCArea2Text+'phonebook changes (Alt-D)';
        LineArea3 := LogCArea2Text+'point system (Alt-F7)';
        LineArea4 := LogCArea2Text+'file manager (Alt-F)';
        LineArea5 := LogCArea2Text+'screen blanker and any key is pressed';
        LineArea6 := LogCArea2Text+'Alt-P menu from terminal mode';
        LineArea7 := LogCArea2Text+'this menu';
        LineArea8 := LogCArea2Text+'fax manager (Alt-F12)';
        LineArea9 := 'Create extra secondary encrypted logfile';
        LineArea10 := 'Lock TERMINAT.EXE and keyfile to a path';
        DosUti26UpdateDosUti2611('USERSSET.HLP', '^hSecurity^n');
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        ModeArea3 := 0;
        if CostArea11Value <> 4 then
        begin
          WritArea38 := 9;
        end
        else
        begin
          WritArea38 := 10;
        end;
        { Check the keyboard input. }
        LastKey := DosUti26ClearDosUti26(1, WritArea38Value, Value2, CostArea23, 1, 19, 1);
        if LastKey = 13 then
        begin
          if Value2 = 9 then
          begin
            CostEditWriteWrite;
          end
          else if Value2 = 10 then
          begin
            CostEditUpdateCostEdit9;
          end
          else if SetuArea7 <> 187 then
          begin
            DialogsUpdateMenu;
          end
          else
          begin
            CostArea2 := 0;
            CostArea := 1;
            repeat
              { Check the keyboard input. }
              LastKey := WritReseGetWritRese2(22, Value2, 16, CostArea16View[Value2]);
            until (LastKey = 27) or (DialogsAllocBufferPassword(CostArea16View2[Value2].v, 16, 1) <> 0);
            ColoSeleUpdateColoSele14(22, Value2, StriMessClearStriMess(TermKeysGetTermKeys14(CostArea16View[Value2]),
  16));
            CostArea2 := 1;
            CostArea := 0;
          end;
        end;
      until LastKey = 27;
      ColoSeleUpdateColoSele28;
      if (CostArea17Value <> 0) and (DialogsGetDialogs11('WARNING, configuration now protected are you sure ?', 0, 1) =
  0) then
      begin
        CostArea17Value := 0;
      end;
      for WritArea38Index := 1 to 8 do
      begin
        CostArea16View[WritArea38] := StriMessGetStriMess35(CostArea16View[WritArea38], 542323);
      end;
      ScrArea29 := @WritReseUpdateWritRese23;
    end;
  end;

  {$F+}
  procedure ReadDateCostEdit;
  var
    Num: Word;
    Num2: Word;
    Num3: Word;
    Num4: Word;
    Num5: Word;
    Num6: Word;
    Num7: Word;
    Value6: Byte absolute Num3;
  begin
    UpdateDosUti31(CostArea53Word, Value6);
    if Num3 <= 10 then
    begin
      Inc(Num3, 2000);
    end
    else
    begin
      Inc(Num3, 1900);
    end;
    GetDate(Num5, Num4, Num6, Num7);                                  { Read the system date. }
    Dec(Num5, Num3);
    if (Num2 > Num4) or (Num2 = Num4) and (Num > Num6) then
    begin
      Dec(Num5);
    end;
    ColoSeleUpdateColoSele16(15, 19, CostArea22, StriMessGetStriMess3(Num, 2)+DialArea25Text+MonthAbbrevView[Num2]+
  DialArea25Text+StriMessGetStriMess2(Num3)+'  '+
StriMessGetStriMess(Num5, 4)+' years old ('+StriMessGetStriMess2(ReadDateDosUti31 - CostArea53Word)+' days)    ');
  end;

  {$F+}
  procedure CostEditUpdateUser3(InnerArg: Byte);
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 27, 1, CentreCol + 40, 23, CostArea20, CostArea21, 3, 0, HostArea15, ' User profile '+
  StriMessGetStriMess2(InnerArg)+' ');
    CostArea99 := CostArea20;
    if FileArea45 = 0 then
    begin
      ColoSeleUpdateColoSele14(0, 0, Chr(CostArea3));
      ColoSeleUpdateColoSele14(0, 22, Chr(CostArea4));
    end;
    ColoSeleUpdateColoSele11(14, 1, 14, 21, CostArea5);
    ColoSeleUpdateColoSele14(14, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(0, 7, Chr(CostArea6)+ClearStriMess(InfoArea, 66)+Chr(CostArea7));
    ColoSeleUpdateColoSele14(14, 7, #193);
    ColoSeleUpdateColoSele14(0, 9, Chr(CostArea6)+ClearStriMess(InfoArea, 66)+Chr(CostArea7));
    ColoSeleUpdateColoSele14(14, 9, #194);
    ColoSeleUpdateColoSele14(14, 22, Chr(CostArea4));
    CostArea99 := CostArea21;
    TermKeysUpdateTermKeys16(2, 1, 'U', 'Username');
    TermKeysUpdateTermKeys16(2, 2, 'P', 'Password');
    TermKeysUpdateTermKeys16(2, 3, 'R', 'Program Pwd');
    TermKeysUpdateTermKeys16(2, 4, 'A', 'Address');
    TermKeysUpdateTermKeys16(2, 5, 'C', 'Comment');
    ColoSeleUpdateColoSele14(2, 8, 'IEMSI Profile (Interactive Elec. Mail Standard Id.)');
    TermKeysUpdateTermKeys16(2, 10, 'H', 'Handle');
    TermKeysUpdateTermKeys16(2, 11, 'Z', 'Zmodem 8k');
    TermKeysUpdateTermKeys16(2, 12, 'O', 'Hot-keys');
    TermKeysUpdateTermKeys16(2, 13, 'Q', 'Quiet');
    TermKeysUpdateTermKeys16(2, 14, 'G', 'Pausing');
    TermKeysUpdateTermKeys16(2, 15, 'E', 'Editor');
    TermKeysUpdateTermKeys16(2, 16, 'N', 'News');
    TermKeysUpdateTermKeys16(2, 17, 'M', 'New mail');
    TermKeysUpdateTermKeys16(2, 18, 'F', 'New files');
    TermKeysUpdateTermKeys16(2, 19, 'L', 'Screen Clr');
    TermKeysUpdateTermKeys16(2, 20, 'T', 'Auto chat');
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(16, 1, CostArea46View[CostArea93]);
    ColoSeleUpdateColoSele14(16, 2, TermKeysGetTermKeys14(CostArea48View[CostArea93]));
    ColoSeleUpdateColoSele14(16, 3, TermKeysGetTermKeys14(CostArea49View[CostArea93]));
    ColoSeleUpdateColoSele14(16, 4, TermKeysGetTermKeys9(ModeArea71View[CostArea93].v));
    ColoSeleUpdateColoSele14(16, 5, CostArea51View[CostArea93]);
    ColoSeleUpdateColoSele14(16, 10, CostArea47View[CostArea93]);
    ColoSeleUpdateColoSele14(16, 11, StriMessGetStriMess28(CostArea53View[CostArea93].v));
    ColoSeleUpdateColoSele14(16, 12, StriMessGetStriMess28(CostArea54View[CostArea93].v));
    ColoSeleUpdateColoSele14(16, 13, StriMessGetStriMess28(PbSeArea349View[CostArea93].v));
    ColoSeleUpdateColoSele14(16, 14, StriMessGetStriMess28(CostArea55View[CostArea93].v));
    ColoSeleUpdateColoSele14(16, 15, StriMessGetStriMess28(CostArea56View[CostArea93].v));
    ColoSeleUpdateColoSele14(16, 16, StriMessGetStriMess28(CostArea57View[CostArea93].v));
    ColoSeleUpdateColoSele14(16, 17, StriMessGetStriMess28(PbSeArea350View[CostArea93].v));
    ColoSeleUpdateColoSele14(16, 18, StriMessGetStriMess28(CostArea58View[CostArea93].v));
    ColoSeleUpdateColoSele14(16, 19, StriMessGetStriMess28(CostArea59View[CostArea93].v));
    ColoSeleUpdateColoSele14(16, 20, StriMessGetStriMess28(DownArea50View[CostArea93].v));
    repeat
      LogCArea2Text := 'UPRAC'#0#0#0#0'HZOQGENMFLT';
      Move(CostArea8, CostArea9, LogCArea2);                          { Copy the data to the destination. }
      LineArea := 'Name to use at autologon or IEMSI connections';
      LineArea2 := ('Default password for user, if no passwo'+'rd in phonebook, then this will be used');
      LineArea3 := 'Password to ask when starting Terminate up for this user';
      LineArea4 := ('Zone:Net/Node[.point],DAN BBS: 2:236/11'+'1.0,Used for nodesearch and pointsystem');
      LineArea5 := 'Any kind of comment you would like to remember about this profile';
      LineArea10 := 'Alias for IEMSI package';
      LineArea11 := 'Use 8k zmodem if other system supports the ZAP in capabilities';
      LineArea12 := 'Do you want to enable hotkeys, when you call a BBS';
      LineArea13 := 'Yes=Disable online messages, No=Enable online messages';
      LineArea14 := 'Enable/Disable More (Yes/No) prompts';
      LineArea15 := 'Use fullscreen editor';
      LineArea16 := 'See the news file at login';
      LineArea17 := 'Look for new mail when logging in';
      LineArea18 := 'Look for new files when logging in';
      LineArea19 := 'Enable/Disable screen clearing codes to be send to you';
      LineArea20 := 'Use the auto Fullscreen Chatter';
      ModeArea3 := 0;
      ProtArea5 := 0;
      ModeArea21 := 0;
      ModeArea22 := 0;
      ProtArea6 := 0;
      DosUti26UpdateDosUti2611('USERSSET.HLP', '^hEdit user profiles^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      SetuArea9 := DosUti26ClearDosUti26(1, 20, CostArea94, CostArea23, 1, 13, 1);
      if SetuArea9 = 13 then
      begin
        case CostArea94 of
          1:
            begin
              with CostArea46View5[CostArea93] do
              begin
                { Check the keyboard input. }
                LastKey := DosUti26GetDosUti2611(16, 1, CostArea22, SetuArea17, 50, CostArea46View4[CostArea93].v,
  AllCharsView);
                if CostArea46View2[CostArea93].v <> 0 then
                begin
                  while Pos(' ', FieldText3) = 1 do
                  begin
                    Delete(FieldText3, 1, 1);
                  end;
                  FieldData2 := StriMessGetStriMess17(FieldText3);
                  if DialogsGetDialogs11('Select name style ?', 0, 1) <> 0 then
                  begin
                    FieldData2 := StriMessGetStriMess16(StriMessGetStriMess17(FieldText3));
                    LogCArea2Text := FieldText3;
                    TermKeysUpdateSelect(FieldValue18);
                    if FieldValue18 = 0 then
                    begin
                      FieldData2 := LogCArea2Text;
                    end;
                    FieldData2 := StriMessGetStriMess17(StriMessGetStriMess29(FieldText3, 1)+' '+StriMessGetStriMess29(
  FieldText3, 2)+' '+StriMessGetStriMess29(
FieldText3, 3)+' '+StriMessGetStriMess29(FieldText3, 4)+' '+StriMessGetStriMess29(FieldText3, 5)+' '+
  StriMessGetStriMess29(FieldText3, 6));
                  end;
                  ColoSeleUpdateColoSele16(16, 1, CostArea22, StriMessClearStriMess(FieldText3, 50));
                end;
              end;
            end;
          2:
            begin
              SetDialogsPassword(CostArea48View2[CostArea93].v);
              CostArea2 := 0;
              repeat
                { Check the keyboard input. }
                LastKey := DosUti26GetDosUti2611(16, 2, CostArea22, SetuArea17, 24, CostArea48View3[CostArea93].v,
  AllCharsView);
              until (LastKey = 27) or (DialogsAllocBufferPassword(CostArea48View2[CostArea93].v, 24, 1) <> 0);
              CostArea2 := 1;
              ColoSeleUpdateColoSele14(16, 2, TermKeysGetTermKeys14(CostArea48View[CostArea93]));
            end;
          3:
            begin
              SetDialogsPassword(CostArea49View2[CostArea93].v);
              CostArea2 := 0;
              repeat
                { Check the keyboard input. }
                LastKey := WritReseGetWritRese2(16, 3, 24, CostArea49View3[CostArea93].v);
              until (LastKey = 27) or (DialogsAllocBufferPassword(CostArea49View2[CostArea93].v, 24, 1) <> 0);
              CostArea2 := 1;
              ColoSeleUpdateColoSele14(16, 3, TermKeysGetTermKeys14(CostArea49View[CostArea93]));
            end;
          4:
            begin
              LogCArea2Text := TermKeysGetTermKeys9(ModeArea71View[CostArea93].v);
              LastKey := DosUti26GetDosUti2611(16, 4, CostArea22, SetuArea17, 20, LogCArea2Text, ConfigCharsView+[46, 47,
  58]);
              if LastKey = 13 then
              begin
                ClearTermKeys(LogCArea2Text, ModeArea71View2[CostArea93].v);
                ColoSeleUpdateColoSele16(16, 4, CostArea22, StriMessClearStriMess(TermKeysGetTermKeys9(
  ModeArea71View[CostArea93].v), 20));
              end;
            end;
          5:
            begin
              { Check the keyboard input. }
              LastKey := WritReseGetWritRese2(16, 5, 50, CostArea51View2[CostArea93].v);
            end;
          10:
            begin
              LastKey := DosUti26GetDosUti2611(16, 10, CostArea22, SetuArea17, 30, CostArea47View2[CostArea93].v,
  AllCharsView);
            end;
          11:
            begin
              ColoSeleUpdateColoSele25(16, 11, CostArea53View[CostArea93].v);
            end;
          12:
            begin
              ColoSeleUpdateColoSele25(16, 12, CostArea54View[CostArea93].v);
            end;
          13:
            begin
              ColoSeleUpdateColoSele25(16, 13, PbSeArea349View[CostArea93].v);
            end;
          14:
            begin
              ColoSeleUpdateColoSele25(16, 14, CostArea55View[CostArea93].v);
            end;
          15:
            begin
              ColoSeleUpdateColoSele25(16, 15, CostArea56View[CostArea93].v);
            end;
          16:
            begin
              ColoSeleUpdateColoSele25(16, 16, CostArea57View[CostArea93].v);
            end;
          17:
            begin
              ColoSeleUpdateColoSele25(16, 17, PbSeArea350View[CostArea93].v);
            end;
          18:
            begin
              ColoSeleUpdateColoSele25(16, 18, CostArea58View[CostArea93].v);
            end;
          19:
            begin
              ColoSeleUpdateColoSele25(16, 19, CostArea59View[CostArea93].v);
            end;
          20:
            begin
              ColoSeleUpdateColoSele25(16, 20, DownArea50View[CostArea93].v);
            end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until SetuArea9 = 27;
    SetuArea9 := 0;
    LastKey := 0;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
    ColoSeleUpdateColoSele16(15, CostArea93, CostArea22, StriMessClearStriMess(CostArea46View[CostArea93], 50));
    if CostArea46View2[CostArea93].v <> 0 then
    begin
      DosUArea45 := CostArea93;
    end;
  end;

begin
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 23, CostArea20, CostArea21, 3, 0, HostArea15, ' Users/IEMSI ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(12, 1, 12, 21, CostArea5);
  ColoSeleUpdateColoSele14(12, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(12, 22, Chr(CostArea4));
  CostArea99 := CostArea21;
  TermKeysUpdateTermKeys16(2, 14, 'M', 'IEMSI');
  TermKeysUpdateTermKeys16(2, 15, 'I', 'Info time');
  TermKeysUpdateTermKeys16(2, 16, 'L', 'Location');
  TermKeysUpdateTermKeys16(2, 17, 'P', 'Phone #');
  TermKeysUpdateTermKeys16(2, 18, 'R', 'Prg. Pwd');
  TermKeysUpdateTermKeys16(2, 19, 'B', 'Birthday');
  TermKeysUpdateTermKeys16(2, 20, 'S', 'Security');
  ColoSeleUpdateColoSele14(15, 21, Chr(ClosArea99)+' Active user');
  for WritArea38Index := 1 to 12 do
  begin
    ColoSeleUpdateColoSele16(2, WritArea38Value, CostArea21, 'User '+StriMessGetStriMess(WritArea38, 2));
    ColoSeleUpdateColoSele16(15, WritArea38Value, CostArea22, CostArea46View[WritArea38]);
  end;
  ColoSeleUpdateColoSele10(8, 1, 8, 10, ModeArea44);
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(15, 14, StriMessGetStriMess27(DownArea49));
  ColoSeleUpdateColoSele14(15, 15, StriMessGetStriMess2(CostArea52));
  ColoSeleUpdateColoSele14(15, 16, PbSeArea348);
  ColoSeleUpdateColoSele14(15, 17, CostArea50);
  ColoSeleUpdateColoSele14(15, 18, StriMessGetStriMess27(CostArea15));
  ReadDateCostEdit;
  repeat
    LogCArea2Text := '1234567890'#0#0#0'MILPRBS';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    for WritArea38Index := 1 to 12 do
    begin
      ModeArea15View[WritArea38] := 'ENTER to change user-profile to modify, SPACE to select active user';
    end;
    LineArea14 := 'Enable/Disable IEMSI connections';
    LineArea15 := ('How long to show IEMSI server info at'+' logon in 1/10 sec, 0=Disable (Alt-F4)');
    LineArea16 := 'Location that will be sent in IEMSI/EMSI package';
    LineArea17 := 'Phone number that will be sent in IEMSI/EMSI package';
    LineArea18 := 'Ask password at startup, All Prg.Pwd in users can be used';
    LineArea19 := 'Your birthday, will be used in future IEMSI logins';
    LineArea20 := 'Protect certain parts of Terminate with password';
    for WritArea38Index := 1 to 12 do
    begin
      if DosUArea45 = WritArea38 then
      begin
        ColoSeleUpdateColoSele16(13, WritArea38Value, ModeArea44, Chr(ClosArea99));
      end
      else
      begin
        ColoSeleUpdateColoSele16(13, WritArea38Value, CostArea21, ' ');
      end;
    end;
    ModeArea3 := 0;
    KeybArea := 0;
    ModeArea4 := 1;
    ModeArea40 := 32;
    DosUti26UpdateDosUti2611('USERSSET.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 20, CostArea93, CostArea23, 1, 11, 1);
    if (LastKey = 32) and (CostArea93 <= 12) then
    begin
      if CostArea46View2[CostArea93].v <> 0 then
      begin
        DosUArea45 := CostArea93;
      end;
    end
    else if LastKey = 13 then
    begin
      case CostArea93 of
        1..12:
          begin
            CostEditUpdateUser3(CostArea93);
          end;
        14:
          begin
            if DownArea6Value <> 0 then
            begin
              DialogsUpdateMenu;
            end
            else
            begin
              CostArea99 := CostArea22;
              ColoSeleUpdateColoSele24(15, 14, DownArea49);
              DownArea25 := DownArea49;
            end;
          end;
        15:
          begin
            SetuArea9 := DosUti26GetDosUti2612(15, 15, CostArea22, SetuArea17, 3, 100, CostArea52);
          end;
        16:
          begin
            SetuArea9 := DosUti26GetDosUti2611(15, 16, CostArea22, SetuArea17, 40, PbSeArea348View, AllCharsView);
          end;
        17:
          begin
            SetuArea9 := DosUti26GetDosUti2611(15, 17, CostArea22, SetuArea17, 40, CostArea50View, [32, 33, 35, 40..43,
  45, 46, 48..57, 65..90, 97..122]);
          end;
        18:
          begin
            CostArea99 := CostArea22;
            ColoSeleUpdateColoSele24(15, 18, CostArea15);
          end;
        19:
          begin
            UpdateDigits(CostArea53, ' Birthday (when were you born) ');
            ReadDateCostEdit;
          end;
        20:
          begin
            CostEditUpdateCostEdit10;
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure CostEditUpdateCostEdit13;
  {$F+}
  procedure CostEditUpdateSetup(InnerArg: Byte);
  var
    Value2: Byte;
  begin
    WriteMemory(CentreCol - 28, 9, CentreCol + 22, 18, CostArea20, CostArea21, 3, 1, HostArea15, ' Boss setup '+
  StriMessGetStriMess2(InnerArg)+' ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(16, 1, 16, 8, CostArea5);
    ColoSeleUpdateColoSele14(16, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(16, 9, Chr(CostArea4));
    CostArea99 := CostArea21;
    TermKeysUpdateTermKeys16(2, 1, 'B', 'Boss comment');
    TermKeysUpdateTermKeys16(2, 2, 'O', 'Boss phone');
    TermKeysUpdateTermKeys16(2, 3, 'S', 'Boss device');
    TermKeysUpdateTermKeys16(2, 4, 'P', 'Boss prefix');
    TermKeysUpdateTermKeys16(2, 5, 'A', 'Boss password');
    TermKeysUpdateTermKeys16(2, 6, 'Y', 'Boss synch');
    TermKeysUpdateTermKeys16(2, 7, 'U', 'Boss autodial');
    TermKeysUpdateTermKeys16(2, 8, 'D', 'Boss baudrate');
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(18, 1, CostArea60View2[InnerArg]);
    ColoSeleUpdateColoSele14(18, 2, PbSeArea370View[InnerArg]);
    ColoSeleUpdateColoSele14(18, 3, GetError(CostArea61View[InnerArg].v));
    ColoSeleUpdateColoSele14(18, 4, ModeArea52View[HostArea38View[InnerArg].v]);
    ColoSeleUpdateColoSele14(18, 5, TermKeysGetTermKeys14(CostArea62View[InnerArg]));
    ColoSeleUpdateColoSele14(18, 6, StriMessGetStriMess28(CostArea63View[InnerArg].v));
    ColoSeleUpdateColoSele14(18, 7, StriMessGetStriMess28(HostArea41View[InnerArg].v));
    ColoSeleUpdateColoSele14(18, 8, StriMessGetStriMess2(PbSeArea371View[InnerArg].v));
    Value2 := 1;
    repeat
      LogCArea2Text := 'BOSPAYUD';
      Move(CostArea8, CostArea9, LogCArea2);                          { Copy the data to the destination. }
      DosUti26UpdateDosUti2611('POINTSYS.HLP', '^hBoss setup^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      LineArea := 'Small comment to describe the system';
      LineArea2 := 'The data number for this Boss';
      LineArea3 := 'Which device to use when dialing this Boss';
      LineArea4 := 'What dial prefix to use when calling this Boss';
      LineArea5 := 'The mail session password used when calling this Boss';
      LineArea6 := 'Force your DOS system time to synchronise with Boss''s clock';
      LineArea7 := 'Include this Boss in the autodial function';
      LineArea8 := 'Minimum baudrate to use when logging on to your Boss';
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 8, Value2, CostArea23, 1, 15, 1);
      if LastKey = 13 then
      begin
        case Value2 of
          1:
            begin
              SetuArea9 := WritReseGetWritRese2(18, 1, 16, CostArea60View3[InnerArg].v);
            end;
          2:
            begin
              SetuArea9 := WritReseGetWritRese2(18, 2, 25, PbSeArea370View2[InnerArg].v);
            end;
          3:
            begin
              ShowDialogsDevice(50, CostArea61View[InnerArg].v);
              ColoSeleUpdateColoSele14(18, 3, GetError(CostArea61View[InnerArg].v));
            end;
          4:
            begin
              ModemEdUpdateDial(HostArea38View[InnerArg].v);
              ColoSeleUpdateColoSele14(18, 4, StriMessClearStriMess(ModeArea52View[HostArea38View[InnerArg].v], 30));
            end;
          5:
            begin
              CostArea2 := 0;
              repeat
                SetuArea9 := WritReseGetWritRese2(18, 5, 8, CostArea62View2[InnerArg].v);
              until (SetuArea9 = 27) or (DialogsAllocBufferPassword(CostArea62View3[InnerArg].v, 8, 1) <> 0);
              CostArea2 := 1;
              ColoSeleUpdateColoSele14(18, 5, TermKeysGetTermKeys14(CostArea62View[InnerArg]));
            end;
          6:
            begin
              ColoSeleUpdateColoSele25(18, 6, CostArea63View[InnerArg].v);
            end;
          7:
            begin
              ColoSeleUpdateColoSele25(18, 7, HostArea41View[InnerArg].v);
            end;
          8:
            begin
              UpdateWritTime(20, PbSeArea371View2[InnerArg].v);
              ColoSeleUpdateColoSele14(18, 8, StriMessGetStriMess2(PbSeArea371View[InnerArg].v)+'     ');
            end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    LastKey := 0;
    ColoSeleUpdateColoSele28;
  end;

  {$F+}
  procedure CostEditUpdateCostEdit12;
    {$F+}
    function GetDial(Value7: Byte): TStr20;
    begin
      if Value7 <> 0 then
      begin
        GetDial := 'Dial every Boss   ';
      end
      else
      begin
        GetDial := 'Dial until connect';
      end;
    end;

  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 30, 6, CentreCol + 20, 16, CostArea20, CostArea21, 3, 1, HostArea15, ' Choose Boss ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(9, 1, 9, 9, CostArea5);
    ColoSeleUpdateColoSele14(9, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(9, 10, Chr(CostArea4));
    for WritArea38Index := 1 to 8 do
    begin
      TermKeysUpdateTermKeys16(2, WritArea38Value, Chr(WritArea38 + 48), 'Boss '+StriMessGetStriMess2(WritArea38));
      ColoSeleUpdateColoSele16(11, WritArea38Value, CostArea22, CostArea60View2[WritArea38]);
    end;
    TermKeysUpdateTermKeys16(2, 9, 'D', 'Dial');
    ColoSeleUpdateColoSele16(11, 9, CostArea22, GetDial(CostArea64));
    ProtArea3 := 1;
    repeat
      LogCArea2Text := '12345678D';
      Move(CostArea8, CostArea9, LogCArea2);                          { Copy the data to the destination. }
      DosUti26UpdateDosUti2611('POINTSYS.HLP', '^hBoss setup^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      LineArea := 'Primary Boss';
      for WritArea38Index := 2 to 8 do
      begin
        ModeArea15View[WritArea38] := 'Alternate Boss setup';
      end;
      LineArea9 := 'Default dial type when using command line';
      LastKey := DosUti26ClearDosUti26(1, 9, ProtArea3, CostArea23, 1, 8, 1);
      if LastKey = 13 then                                            { Check the keyboard input. }
      begin
        if ProtArea3 = 9 then
        begin
          CostArea64Flag := CostArea64 = 0;
          ColoSeleUpdateColoSele16(11, 9, CostArea22, GetDial(CostArea64));
        end
        else
        begin
          CostEditUpdateSetup(ProtArea3);
          ColoSeleUpdateColoSele16(11, ProtArea3, CostArea22, StriMessClearStriMess(CostArea60View2[ProtArea3], 16));
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
  end;

  {$F+}
  function CostEditGetCostEdit(InnerArg: Byte): TStr20;
  begin
    case InnerArg of
      0:
        begin
          CostEditGetCostEdit := 'Auto           ';
        end;
      1:
        begin
          CostEditGetCostEdit := 'Only EMSI      ';
        end;
      2:
        begin
          CostEditGetCostEdit := 'Only Yoohoo/2U2';
        end;
    end;
  end;

  {$F+}
  procedure CostEditUpdateMail;
  begin
    LineArea := 'Name of your system to be presented on the sysops screen';
    LineArea2 := 'Which primary nodenumber and username to use in mail transfer';
    LineArea3 := 'Configure up to 8 Boss''s systems to call';
    LineArea4 := ('Nodelist setup, a nodelist is a list of '+'email-address''s, names and phone-numbers');
    LineArea5 := ('Strip country-prefix In nodelist, a'+'dd your access code and local prefix');
    LineArea6 := 'Use nodelist flags to determine device and dial prefix';
    LineArea7 := ('How many times to try calling. 0 wi'+'ll keep on dialing until connection');
    LineArea8 := 'Force YooHoo/2U2 or EMSI. Auto will allow use of both stanards';
    LineArea9 := 'ZedZap is zmodem with 8192 blocks; only for good connections';
    LineArea10 := ('Ask which device to use before dialin'+'g from outbound, nodelist or manually');
    LineArea11 := 'Tell Boss system to receive files on hold or keep them for later';
    LineArea12 := ('If this is YES then the Zone must matc'+'h, if NO zone is ignored when comparing');
    LineArea13 := 'Send all your email address or only the main address';
    LineArea14 := 'Look for FILES.BBS when sending files and append description file';
    LineArea15 := 'Where files received will be stored';
    LineArea16 := 'Directory where all outgoing mail packages files is saved';
    LineArea17 := ('Scan this list and use password when '+'calling a system other than your Boss');
    LineArea18 := 'Command to start up a mail editor inside the point system';
    LineArea19 := 'Command to import new mail to point system';
    LineArea20 := 'Command to export mail from point system';
    LineArea21 := ('When you get incoming mail/files this '+'program will be started, Swap out = !M');
  end;

begin
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 23, CostArea20, CostArea21, 3, 0, HostArea15, ' Point system ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(17, 1, 17, 21, CostArea5);
  ColoSeleUpdateColoSele14(17, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(17, 22, Chr(CostArea4));
  CostArea99 := CostArea21;
  TermKeysUpdateTermKeys16(2, 1, 'Y', 'System name');
  TermKeysUpdateTermKeys16(2, 2, 'M', 'Main address');
  TermKeysUpdateTermKeys16(2, 3, 'B', 'Boss setup');
  TermKeysUpdateTermKeys16(2, 4, 'N', 'Nodelists');
  TermKeysUpdateTermKeys16(2, 5, 'E', 'Phone convert');
  TermKeysUpdateTermKeys16(2, 6, 'V', 'Device control');
  TermKeysUpdateTermKeys16(2, 7, 'R', 'Redial tries');
  TermKeysUpdateTermKeys16(2, 8, 'H', 'Handshake');
  TermKeysUpdateTermKeys16(2, 9, 'A', 'Allow ZedZap');
  TermKeysUpdateTermKeys16(2, 10, 'S', 'Ask device');
  TermKeysUpdateTermKeys16(2, 11, 'I', 'Pick up mail');
  TermKeysUpdateTermKeys16(2, 12, 'Z', 'Zone match');
  TermKeysUpdateTermKeys16(2, 13, 'K', 'Send AKA''s');
  TermKeysUpdateTermKeys16(2, 14, 'D', 'Descriptions');
  TermKeysUpdateTermKeys16(2, 15, 'U', 'Inbound');
  TermKeysUpdateTermKeys16(2, 16, 'O', 'Outbound');
  TermKeysUpdateTermKeys16(2, 17, 'W', 'Password file');
  TermKeysUpdateTermKeys16(2, 18, 'L', 'Mail editor');
  TermKeysUpdateTermKeys16(2, 19, 'T', 'Import');
  TermKeysUpdateTermKeys16(2, 20, 'X', 'Export');
  TermKeysUpdateTermKeys16(2, 21, 'F', 'After mail');
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(19, 1, CostArea69);
  ColoSeleUpdateColoSele14(19, 2, TermKeysGetTermKeys9(ModeArea71View[ClosArea113].v));
  ColoSeleUpdateColoSele14(19, 7, StriMessGetStriMess2(ClosArea116));
  ColoSeleUpdateColoSele14(19, 8, CostEditGetCostEdit(CostArea82Value));
  ColoSeleUpdateColoSele14(19, 9, StriMessGetStriMess28(CostArea66));
  ColoSeleUpdateColoSele14(19, 10, StriMessGetStriMess28(CostArea67));
  ColoSeleUpdateColoSele14(19, 11, StriMessGetStriMess28(CostArea80));
  ColoSeleUpdateColoSele14(19, 12, StriMessGetStriMess28(CostArea65));
  ColoSeleUpdateColoSele14(19, 13, StriMessGetStriMess28(CostArea81));
  ColoSeleUpdateColoSele14(19, 14, StriMessGetStriMess28(CostArea75));
  ColoSeleUpdateColoSele14(19, 15, CostArea68);
  ColoSeleUpdateColoSele14(19, 16, ClosArea114);
  ColoSeleUpdateColoSele14(19, 17, CostArea72);
  ColoSeleUpdateColoSele14(19, 18, CostArea76);
  ColoSeleUpdateColoSele14(19, 19, CostArea77);
  ColoSeleUpdateColoSele14(19, 20, CostArea78);
  ColoSeleUpdateColoSele14(19, 21, CostArea79);
  repeat
    LogCArea2Text := 'YMBNEVRHASIZKDUOWLTXF';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    DosUti26UpdateDosUti2611('POINTSYS.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    CostEditUpdateMail;
    LastKey := DosUti26ClearDosUti26(1, 21, CostArea95, CostArea23, 1, 16, 1);
    if LastKey = 13 then
    begin
      case CostArea95 of
        1:
          begin
            if SetuArea7 <> 187 then
            begin
              DialogsUpdateMenu;
            end
            else
            begin
              SetuArea9 := DosUti26GetDosUti2611(19, 1, CostArea22, SetuArea17, 30, CostArea69View, AllCharsView);
            end;
          end;
        2:
          begin
            ModemEdUpdateSelect3(ClosArea113);
            ColoSeleUpdateColoSele14(19, 2, StriMessClearStriMess(TermKeysGetTermKeys9(ModeArea71View[ClosArea113].v),
  20));
          end;
        3:
          begin
            CostEditUpdateCostEdit12;
          end;
        4:
          begin
            FindSetup;
          end;
        5:
          begin
            ColoSeleUpdateColoSele30;
            WriteMemory(7, 6, 74, 19, CostArea20, CostArea21, 1, 2, HostArea15, ' Phone convert ');
            SetuArea9 := 0;
            ColoSeleUpdateColoSele16(5, 1, CostArea21, 'Strip        Access code/PIN           Add before');
            for WritArea38Index := 1 to 10 do
            begin
              ColoSeleUpdateColoSele16(2, WritArea38 + 1, ModeArea44, StriMessGetStriMess(WritArea38, 2));
              ColoSeleUpdateColoSele16(5, WritArea38 + 1, CostArea22, CostArea70View[WritArea38]);
              ColoSeleUpdateColoSele14(18, WritArea38 + 1, CostArea71View[WritArea38]);
              ColoSeleUpdateColoSele14(44, WritArea38 + 1, CostArea72View[WritArea38]);
            end;
            ColoSeleUpdateColoSele9(2, 11, CostArea21);
            ColoSeleUpdateColoSele16(3, 12, ModeArea44, '*');
            ColoSeleUpdateColoSele16(18, 12, CostArea22, CostArea73);
            repeat
              LogCArea2Text := '1234567890*';
              Move(CostArea8, CostArea9, LogCArea2);                  { Copy the data to the destination. }
              DosUti26UpdateDosUti2611('POINTSYS.HLP', '^hPhone convert^n');
              SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
              for WritArea38Index := 1 to 10 do
              begin
                ModeArea15View[WritArea38] := 'Strip first this if first in number, then add a string';
              end;
              LineArea11 := 'Which access code to use on international calls';
              LastKey := DosUti26ClearDosUti26(2, 11, CostArea96, CostArea23, 2, 3, 1);
              if LastKey = 13 then
              begin
                if CostArea96 = 11 then
                begin
                  SetuArea9 := WritReseGetWritRese2(18, 12, 25, CostArea73View);
                end
                else
                begin
                  SetuArea9 := WritReseGetWritRese2(5, CostArea96 + 1, 12, CostArea70View2[CostArea96].v);
                  if SetuArea9 = 13 then
                  begin
                    SetuArea9 := WritReseGetWritRese2(18, CostArea96 + 1, 25, CostArea71View2[CostArea96].v);
                  end;
                  if SetuArea9 = 13 then
                  begin
                    SetuArea9 := WritReseGetWritRese2(44, CostArea96 + 1, 12, CostArea72View2[CostArea96].v);
                  end;
                end;
                LastKey := 0;                                         { Check the keyboard input. }
              end;
            until LastKey = 27;
            ColoSeleUpdateColoSele28;
            ColoSeleUpdateColoSele31;
            LastKey := 0;
            CostEditUpdateMail;
          end;
        6:
          begin
            ColoSeleUpdateColoSele30;
            WriteMemory(1, 3, 80, 21, CostArea20, CostArea21, 1, 0, HostArea15, ' Device control ');
            SetuArea9 := 0;
            ColoSeleUpdateColoSele16(2, 1, CostArea21, 'Flag    Device                Dial prefix');
            CostArea99 := CostArea22;
            for WritArea38Index := 1 to 16 do
            begin
              ColoSeleUpdateColoSele14(2, WritArea38 + 1, CostArea74View2[WritArea38]);
              ColoSeleUpdateColoSele14(10, WritArea38 + 1, GetError(PbSeArea379View[WritArea38].v));
              ColoSeleUpdateColoSele14(32, WritArea38 + 1, StriMessGetStriMess22(StriMessClearStriMess(
ModeArea51View[PbSeArea380View[WritArea38].v], 17)+'('+TermKeysGetTermKeys15(
ModeArea52View[PbSeArea380View[WritArea38].v])+')', 46));
            end;
            repeat
              for WritArea38Index := 1 to 15 do
              begin
                ModeArea15View[WritArea38] := 'Select device and dial prefix for nodelist flag';
              end;
              LineArea16 := 'Device and dial prefix to use is no match is found';
              DosUti26UpdateDosUti2611('POINTSYS.HLP', '^hDevice control^n');
              SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
              { Check the keyboard input. }
              LastKey := DosUti26ClearDosUti26(2, 16, CostArea97, CostArea23, 2, 7, 1);
              if LastKey = 13 then
              begin
                if CostArea97 <> 16 then
                begin
                  LastKey := WritReseGetWritRese2(2, CostArea97 + 1, 5, CostArea74View[CostArea97].v);
                end;
                if LastKey = 13 then
                begin
                  ShowDialogsDevice(50, PbSeArea379View[CostArea97].v);
                  ColoSeleUpdateColoSele14(10, CostArea97 + 1, StriMessClearStriMess(GetError(
  PbSeArea379View[CostArea97].v), 20));
                end;
                if LastKey <> 27 then                                 { Check the keyboard input. }
                begin
                  ModemEdUpdateDial(PbSeArea380View[CostArea97].v);
                  ColoSeleUpdateColoSele14(32, CostArea97 + 1, StriMessClearStriMess(StriMessGetStriMess22(
  StriMessClearStriMess(
ModeArea51View[PbSeArea380View[CostArea97].v], 17)+'('+TermKeysGetTermKeys15(
ModeArea52View[PbSeArea380View[CostArea97].v])+')', 46), 46));
                end;
                LastKey := 0;
              end;
            until LastKey = 27;
            ColoSeleUpdateColoSele28;
            ColoSeleUpdateColoSele31;
            LastKey := 0;                                             { Check the keyboard input. }
            CostEditUpdateMail;
          end;
        7:
          begin
            SetuArea9 := DosUti26GetDosUti2612(19, 7, CostArea22, SetuArea17, 3, 255, ClosArea116);
          end;
        8:
          begin
            Inc(CostArea82Value);
            if CostArea82Value > 2 then
            begin
              CostArea82Value := 0;
            end;
            ColoSeleUpdateColoSele14(19, 8, CostEditGetCostEdit(CostArea82Value));
          end;
        9:
          begin
            ColoSeleUpdateColoSele25(19, 9, CostArea66);
          end;
        10:
          begin
            ColoSeleUpdateColoSele25(19, 10, CostArea67);
          end;
        11:
          begin
            ColoSeleUpdateColoSele25(19, 11, CostArea80);
          end;
        12:
          begin
            ColoSeleUpdateColoSele25(19, 12, CostArea65);
          end;
        13:
          begin
            ColoSeleUpdateColoSele25(19, 13, CostArea81);
          end;
        14:
          begin
            ColoSeleUpdateColoSele25(19, 14, CostArea75);
          end;
        15:
          begin
            repeat
              CostArea := 1;
              SetuArea9 := DosUti26GetDosUti2611(19, 15, CostArea22, SetuArea17, 45, CostArea68,
  AllCharsView-ModemCharsView);
              CostArea := 0;
              CostArea68 := StriMessGetStriMess23(StriMessGetStriMess12(CostArea68, [32]));
              ColoSeleUpdateColoSele14(19, 15, StriMessClearStriMess(CostArea68, 47));
            until TermScrFindDirectory(CostArea68) <> 0;
          end;
        16:
          begin
            repeat
              CostArea := 1;
              SetuArea9 := DosUti26GetDosUti2611(19, 16, CostArea22, SetuArea17, 45, ClosArea114View,
  AllCharsView-ModemCharsView);
              CostArea := 0;
              ClosArea114View := StriMessGetStriMess23(StriMessGetStriMess12(ClosArea114, [32]));
              ColoSeleUpdateColoSele14(19, 16, StriMessClearStriMess(ClosArea114, 47));
            until TermScrFindDirectory(ClosArea114) <> 0;
          end;
        17:
          begin
            CostArea := 1;
            SetuArea9 := WritReseGetWritRese2(19, 17, 12, CostArea72);
            CostArea := 0;
          end;
        18:
          begin
            SetuArea9 := WritReseGetWritRese2(19, 18, 46, CostArea76);
          end;
        19:
          begin
            SetuArea9 := WritReseGetWritRese2(19, 19, 46, CostArea77);
          end;
        20:
          begin
            SetuArea9 := WritReseGetWritRese2(19, 20, 46, CostArea78);
          end;
        21:
          begin
            SetuArea9 := WritReseGetWritRese2(19, 21, 46, CostArea79View);
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  LastKey := 0;
  ColoSeleUpdateColoSele28;
end;

end.
