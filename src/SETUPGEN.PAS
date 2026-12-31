{ Setup: general toggles. }
{$G+,A+}
unit SetupGen;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, TermScr, PbServ, ProtoCfg, ModemCfg, TermCfg, CounCode,
  HostCfg, CostEdit, TermKeys, InfoText, FidoMail, PathPrin, LineTime, ClosRe10, DosUti26, ColoSele, DosUti28, WritRese,
  MousAsse, StriMess, OpCrt;
type
  TItems = array[0..983] of TStr65;
  TItems2 = array[0..64999] of Byte;
  TItem = record v: TStr4; x: array[1..61] of Byte end;
  TItems3 = array[0..983] of TItem;
  TItem2 = record v: TStr60; x: array[1..5] of Byte end;
  TItems4 = array[0..983] of TItem2;
  TItems5 = array[0..1381] of TStr46;
  TItems6 = array[0..1082] of TStr59;
  TItem3 = record v: TStr12; x: array[1..47] of Byte end;
  TItems7 = array[0..1082] of TItem3;
  TItem4 = record v: TStr46; x: array[1..13] of Byte end;
  TItems8 = array[0..1082] of TItem4;
  TItems9 = array[0..46] of Byte;
  TItems10 = array[1..1382] of TItems9;
  TItem5 = record v: Byte; x: array[1..46] of Byte end;
  TItems11 = array[1..1382] of TItem5;
  TView = record case Byte of 0: (FieldData: TItems10);
    1: (FieldData2: TItems11);
    2: (Filler: array[1..1269] of Byte; FieldValue: Byte);
    3: (Filler2: array[1..1270] of Byte; FieldValue2: Byte);
    4: (Filler3: array[1..1271] of Byte; FieldValue3: Byte) end;
  PFields = ^TView;
  TView2 = record case Byte of 0: (FieldData3: TStr46);
    1: (Filler4: array[1..47] of Byte; FieldData4: TStr46);
    2: (Filler: array[1..94] of Byte; FieldData5: TStr46);
    3: (Filler2: array[1..141] of Byte; FieldData6: TStr46);
    4: (Filler3: array[1..188] of Byte; FieldData7: TStr46);
    5: (Filler5: array[1..235] of Byte; FieldData8: TStr46);
    6: (Filler6: array[1..282] of Byte; FieldData9: TStr46);
    7: (Filler7: array[1..329] of Byte; FieldData10: TStr46);
    8: (Filler8: array[1..376] of Byte; FieldData11: TStr46);
    9: (Filler9: array[1..423] of Byte; FieldData12: TStr46);
    10: (Filler10: array[1..470] of Byte; FieldData13: TStr46);
    11: (Filler11: array[1..517] of Byte; FieldData14: TStr46);
    12: (Filler12: array[1..564] of Byte; FieldData15: TStr46);
    13: (Filler13: array[1..611] of Byte; FieldData16: TStr46);
    14: (Filler14: array[1..658] of Byte; FieldData17: TStr46);
    15: (Filler15: array[1..705] of Byte; FieldData18: TStr46);
    16: (Filler16: array[1..752] of Byte; FieldData19: TStr46);
    17: (Filler17: array[1..799] of Byte; FieldData20: TStr46);
    18: (Filler18: array[1..846] of Byte; FieldData21: TStr46);
    19: (Filler19: array[1..893] of Byte; FieldData22: TStr46);
    20: (Filler20: array[1..940] of Byte; FieldData23: TStr46);
    21: (Filler21: array[1..987] of Byte; FieldData24: TStr46);
    22: (Filler22: array[1..1034] of Byte; FieldData25: TStr46);
    23: (Filler23: array[1..1081] of Byte; FieldData26: TStr46);
    24: (Filler24: array[1..1128] of Byte; FieldData27: TStr46);
    25: (Filler25: array[1..1175] of Byte; FieldData28: TStr46);
    26: (Filler26: array[1..1222] of Byte; FieldData29: TStr46);
    27: (Filler27: array[1..1269] of Byte; FieldValue: Byte);
    28: (Filler28: array[1..1270] of Byte; FieldValue2: Byte);
    29: (Filler29: array[1..1271] of Byte; FieldValue3: Byte) end;
  PFields2 = ^TView2;
  TView3 = record case Byte of 0: (FieldData3: TStr46);
    1: (Filler4: array[1..47] of Byte; FieldData4: TStr46);
    2: (Filler: array[1..94] of Byte; FieldData5: TStr46);
    3: (Filler2: array[1..141] of Byte; FieldData6: TStr46);
    4: (Filler3: array[1..188] of Byte; FieldData7: TStr46);
    5: (Filler5: array[1..1269] of Byte; FieldValue: Byte);
    6: (Filler6: array[1..1270] of Byte; FieldValue2: Byte);
    7: (Filler7: array[1..1271] of Byte; FieldValue3: Byte) end;
  PFields3 = ^TView3;
var
  WritArea38Index: Integer absolute WritArea38;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  MainArea8Word: Word absolute MainArea8;
  PbSeArea54Text: String absolute PbSeArea54;
  ScrArea33Text: String absolute ScrArea33;
  DialArea25Text: String absolute DialArea25;
  WritArea103Text: String absolute WritArea103;
  LogCArea2Text: String absolute LogCArea2;
  WritArea38Value: Byte absolute WritArea38;
  EntrArea16Value: Byte absolute EntrArea16;
  DownArea21Word: Word absolute DownArea21;
  DownArea21Value: Byte absolute DownArea21;
  SetuArea10Count: Longint absolute SetuArea10;
  SetuArea10Ptr: Pointer absolute SetuArea10;
  BaudRatesCount: Longint absolute BaudRates;
  BaudRatesPtr: Pointer absolute BaudRates;
  PbSeArea53Value: Byte absolute PbSeArea53;
  SetuArea21View: TStr20 absolute SetuArea21;
  WritArea100Value: Byte absolute WritArea100;
  SetuArea23Value: Byte absolute SetuArea23;
  WritArea102Value: Byte absolute WritArea102;
  DownArea6Value: Byte absolute DownArea6;
  ConfigCharsView: TSet32 absolute ConfigChars;
  SetuArea24Value: Byte absolute SetuArea24;
  SetuArea25Value: Byte absolute SetuArea25;
  StriArea3View: TStr1 absolute StriArea3;
  ScrArea34Value: Byte absolute ScrArea34;
  PbSeArea55Value: Byte absolute PbSeArea55;
  TimeArea2Value: Byte absolute TimeArea2;
  OpCrArea6Flag: Boolean absolute OpCrArea6;
  ModeArea40Count: Longint absolute ModeArea40;
  ModeArea42Word: Word absolute ModeArea42;
  SetuArea14Value: Byte absolute SetuArea14;
  FileArea42Value: Byte absolute FileArea42;
  AllCharsView: TSet32 absolute AllChars;
  ModemCharsView: TSet32 absolute ModemChars;
  SetupTabValue: Byte absolute SetupTab;
  PhonArea18Text: String absolute PhonArea18;
  ClosArea105Value: Byte absolute ClosArea105;
  SetuArea83Text: String absolute SetuArea83;
  KeysArea30Text: String absolute KeysArea30;
  SetuArea87Text: String absolute SetuArea87;
  SetuArea83View: TStr46 absolute SetuArea83;
  SetuArea99Value: Byte absolute SetuArea99;
  InfoArea5View: TStr12 absolute InfoArea5;
  PbSeArea128View: TStr20 absolute PbSeArea128;
  KeysArea30View: TStr46 absolute KeysArea30;
  SetuArea87View: TStr46 absolute SetuArea87;
  SetuArea93Value: Byte absolute SetuArea93;
  OpCrArea14Word: Word absolute OpCrArea14;
  OpCrArea16Word: Word absolute OpCrArea16;
  WritArea99View2: TItems absolute WritArea99;
  DownArea38View: TItems absolute DownArea38;
  ModeArea26View: TItems2 absolute ModeArea26;
  WritArea99View3: TItems3 absolute WritArea99;
  DownArea38View3: TItems4 absolute DownArea38;
  DownArea40View: TItems5 absolute DownArea40;
  SetuArea80View: TItems6 absolute SetuArea80;
  SetuArea81View2: TItems6 absolute SetuArea81;
  SetuArea80View2: TItems7 absolute SetuArea80;
  SetuArea81View: TItems8 absolute SetuArea81;
procedure SetupGenUpdateSetupGen11;
procedure SetupGenUpdateSetupGen12;
procedure SetupGenUpdateHelp;
procedure SetupGenUpdateSetupGen13;
procedure SetupGenUpdateSetupGen15;
procedure SetupGenUpdateSetupGen17;
function SetupGenWriteWrite(Arg: Word; Arg2: Word; Arg3: Word; Arg4: Word): Byte;
procedure SetupGenUpdateSetupGen19;
procedure LinkSetupGen;
implementation
{$F-} procedure SetupGenUpdateSetupGen18; forward;
{$F-} procedure SetupGenUpdateTerminal(var Arg5); forward;

{$F+}
procedure SetupGenUpdateSetupGen11;
  {$F+}
  function GetDisk(InnerArg: Byte): String;
  begin
    case InnerArg of
      0:
        begin
          GetDisk := 'XMS/EMS/Disk';
        end;
      1:
        begin
          GetDisk := 'EMS/XMS/Disk';
        end;
      2:
        begin
          GetDisk := 'XMS/Disk';
        end;
      3:
        begin
          GetDisk := 'EMS/Disk';
        end;
      4:
        begin
          GetDisk := 'Disk';
        end;
      5:
        begin
          GetDisk := 'None';
        end;
    end;
  end;

  {$F+}
  procedure SetupGenFreeBufferTime(var InnerArg);
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol + 5, 1, CentreCol + 16, 26, CostArea20, CostArea21, 3, 0, HostArea15, ' Drives ');
    CostArea99 := CostArea21;
    for WritArea38Index := 3 to 26 do
    begin
      ColoSeleUpdateColoSele14(3, WritArea38 - 2, Chr(WritArea38 + 64)+':');
    end;
    ClosArea71 := 1;
    repeat
      CostArea99 := CostArea21;
      for WritArea41 := 3 to 26 do
      begin
        WritArea42 := Longint(1) shl WritArea41;
        if Longint(InnerArg) and WritArea42=0 then
        begin
          ColoSeleUpdateColoSele14(8, Word(WritArea41 - 2), ' ');
        end
        else
        begin
          ColoSeleUpdateColoSele14(8, Word(WritArea41 - 2), #254);
        end;
      end;
      ModeArea4 := 1;
      ModeArea40 := 32;
      DosUti26UpdateDosUti2611('GENERALM.HLP', '^hFilefinder drives');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 24, ClosArea71, CostArea23, 2, 5, 0);
      WritArea41 := ClosArea71;
      WritArea42 := Longint(1) shl (WritArea41 + 2);
      if (LastKey = 13) or (LastKey = 32) then
      begin
        Longint(InnerArg) := Longint(InnerArg) xor WritArea42;
      end;
    until LastKey = 27;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
    LineTimeOpenLine(8);
  end;

begin
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 24, CostArea20, CostArea21, 3, 0, HostArea15, ' General options 1 ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(23, 1, 23, 22, CostArea5);
  ColoSeleUpdateColoSele14(23, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(23, 23, Chr(CostArea4));
  CostArea99 := CostArea21;
  TermKeysUpdateTermKeys16(2, 1, 'H', 'Swap method');
  TermKeysUpdateTermKeys16(2, 2, 'W', 'Swap when shelling');
  TermKeysUpdateTermKeys16(2, 3, 'A', 'Warning days');
  TermKeysUpdateTermKeys16(2, 4, 'C', 'ScrollBack buffer kb');
  TermKeysUpdateTermKeys16(2, 5, 'I', 'Time format');
  TermKeysUpdateTermKeys16(2, 6, 'O', 'Country code');
  TermKeysUpdateTermKeys16(2, 7, 'P', 'Pause time / char');
  TermKeysUpdateTermKeys16(2, 8, 'M', 'Minimum diskspace');
  TermKeysUpdateTermKeys16(2, 9, 'T', 'Tag char');
  TermKeysUpdateTermKeys16(2, 10, 'E', 'Edit background');
  TermKeysUpdateTermKeys16(2, 11, 'L', 'Online warn minutes');
  TermKeysUpdateTermKeys16(2, 12, 'F', 'Information time');
  TermKeysUpdateTermKeys16(2, 13, 'X', 'Max log size kb');
  TermKeysUpdateTermKeys16(2, 14, 'N', 'Inactivity seconds');
  TermKeysUpdateTermKeys16(2, 15, 'U', 'Audio control');
  TermKeysUpdateTermKeys16(2, 16, 'D', 'Auto password');
  TermKeysUpdateTermKeys16(2, 17, 'R', 'Separators');
  ColoSeleUpdateColoSele14(25, 17, 'Thousand    Decimal    Date    Time    Lines');
  TermKeysUpdateTermKeys16(2, 18, 'V', 'Filefinder drives');
  TermKeysUpdateTermKeys16(2, 19, 'S', 'Scan drives');
  TermKeysUpdateTermKeys16(2, 20, 'B', 'Release buffer');
  TermKeysUpdateTermKeys16(2, 21, 'G', 'Menu background');
  TermKeysUpdateTermKeys16(2, 22, '2', 'OS/2 timeslices');
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(25, 1, GetDisk(SetuArea18));
  ColoSeleUpdateColoSele14(25, 2, StriMessGetStriMess27(SwapMode));
  ColoSeleUpdateColoSele14(25, 3, StriMessGetStriMess2(EntrArea16));
  ColoSeleUpdateColoSele14(25, 4, StriMessGetStriMess2(MainArea8Word div 500));
  if SetuArea19 <> 0 then
  begin
    ColoSeleUpdateColoSele14(25, 5, '24-hour');
  end
  else
  begin
    ColoSeleUpdateColoSele14(25, 5, '12-hour');
  end;
  ColoSeleUpdateColoSele14(25, 6, StriMessGetStriMess2(PbSeArea53));
  ColoSeleUpdateColoSele14(30, 6, StriMessClearStriMess(CounCodeGetCounCode4(PbSeArea53), 40));
  ColoSeleUpdateColoSele14(25, 7, StriMessGetStriMess2(SetuArea20));
  ColoSeleUpdateColoSele14(30, 7, SetuArea21);
  ColoSeleUpdateColoSele14(25, 8, StriMessGetStriMess2(WritArea100));
  ColoSeleUpdateColoSele14(25, 9, Chr(ClosArea99));
  ColoSeleUpdateColoSele14(25, 10, Chr(SetuArea22));
  ColoSeleUpdateColoSele14(25, 11, StriMessGetStriMess2(WritArea101));
  ColoSeleUpdateColoSele14(25, 12, StriMessGetStriMess2(PbSeArea52));
  ColoSeleUpdateColoSele14(25, 13, StriMessGetStriMess2(SetuArea23));
  ColoSeleUpdateColoSele14(25, 14, StriMessGetStriMess2(WritArea102));
  ColoSeleUpdateColoSele14(25, 15, StriMessGetStriMess3(SetuArea24 div 60, 2)+':'+StriMessGetStriMess3(SetuArea24 mod 60,
  2)+' - '+StriMessGetStriMess3(SetuArea25 div 60, 2)+':'+
StriMessGetStriMess3(SetuArea25 mod 60, 2));
  ColoSeleUpdateColoSele14(25, 16, StriMessGetStriMess2(DialArea24));
  ColoSeleUpdateColoSele14(34, 17, PbSeArea54Text);
  ColoSeleUpdateColoSele14(45, 17, ScrArea33Text);
  ColoSeleUpdateColoSele14(53, 17, DialArea25Text);
  ColoSeleUpdateColoSele14(61, 17, WritArea103Text);
  ColoSeleUpdateColoSele14(70, 17, Chr(WritArea104));
  ColoSeleUpdateColoSele14(25, 20, StriMessGetStriMess28(MainArea9));
  ColoSeleUpdateColoSele14(25, 21, Chr(InfoArea18));
  ColoSeleUpdateColoSele14(25, 22, StriMessGetStriMess2(SetuArea34));
  LineTimeOpenLine(8);
  repeat
    LogCArea2Text := 'HWACIOPMTELFXNUDRVSBG2';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    DosUti26UpdateDosUti2611('GENERALM.HLP', '^hGeneral options 1^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    LastKey := DosUti26ClearDosUti26(1, 22, SetuArea103, CostArea23, 1, 22, 1);
    if LastKey = 13 then
    begin
      case SetuArea103 of
        1:
          begin
            WriteMemory(CentreCol - 13, 7, CentreCol + 11, 14, CostArea20, CostArea21, 1, 2, HostArea15,
  ' Select swap method ');
            CostArea99 := CostArea21;
            for WritArea38Index := 0 to 5 do
            begin
              ColoSeleUpdateColoSele14(2, WritArea38 + 1, GetDisk(WritArea38Value));
            end;
            LineTimeOpenLine(9);
            repeat
              ClosArea71 := SetuArea18 + 1;
              DosUti26UpdateDosUti2611('GENERALM.HLP', '^hSwap method^n');
              SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
              { Check the keyboard input. }
              LastKey := DosUti26ClearDosUti26(1, 6, ClosArea71, CostArea23, 1, 0, 1);
              if (LastKey = 13) or (LastKey = 32) then
              begin
                SetuArea18 := ClosArea71 - 1;
              end;
            until (LastKey = 27) or (LastKey = 13) or (LastKey = 32);
            ColoSeleUpdateColoSele28;
            ColoSeleUpdateColoSele16(25, 1, CostArea22, StriMessClearStriMess(GetDisk(SetuArea18), 12));
            LineTimeOpenLine(8);
            LastKey := 0;
          end;
        2:
          begin
            ColoSeleUpdateColoSele24(25, 2, SwapMode);
          end;
        3:
          begin
            SetuArea9 := DosUti26GetDosUti2614(25, 3, CostArea22, SetuArea17, 4, 1095, EntrArea16Value);
          end;
        4:
          begin
            DownArea21Word := MainArea8Word div 500;
            SetuArea9 := DosUti26GetDosUti2614(25, 4, CostArea22, SetuArea17, 3, 128, DownArea21Value);
            if DownArea21Word < 10 then
            begin
              DownArea21Word := 10;
            end
            else if DownArea21Word > 128 then
            begin
              DownArea21Word := 128;
            end;
            if DownArea21Word * 500 <> MainArea8Word then
            begin
              { Check the largest free heap block. }
              if (DownArea21Word * 500 > MainArea8Word) and (DownArea21Word * 500 - MainArea8Word>MaxAvail + 10000) then
              begin
                TermKeysUpdateTermKeys8('Not enough memory', 1);
              end
              else
              begin
                if SetuArea10Count<>0 then
                begin
                  FreeMem(SetuArea10Ptr, MainArea8Word);
                end;
                if BaudRatesCount<>0 then
                begin
                  FreeMem(BaudRatesPtr, MainArea8Word);              { Return the work area to the heap. }
                end;
                MainArea8Word := DownArea21Word * 500;
                ModemEdUpdateMemory;
              end;
            end;
            LineTimeOpenLine(8);
            ColoSeleUpdateColoSele16(25, 4, CostArea22, StriMessGetStriMess2(MainArea8Word div 500)+' ');
          end;
        5:
          begin
            ColoSeleUpdateColoSele24(25, 5, SetuArea19);
            if SetuArea19 <> 0 then
            begin
              ColoSeleUpdateColoSele14(25, 5, '24-hour');
            end
            else
            begin
              ColoSeleUpdateColoSele14(25, 5, '12-hour');
            end;
            DosUArea24 := SetuArea19;
          end;
        6:
          begin
            DownArea21Word := PbSeArea53;
            ModemEdUpdateModemEd8(PbSeArea53Value);
            ColoSeleUpdateColoSele16(25, 6, CostArea22, StriMessClearStriMess(StriMessGetStriMess2(PbSeArea53), 3));
            ColoSeleUpdateColoSele14(30, 6, StriMessClearStriMess(CounCodeGetCounCode4(PbSeArea53), 40));
            if (DownArea21Word <> PbSeArea53) and (DialogsGetDialogs11('Install international prefix and phoneconvert', 0,
  1) <> 0) then
            begin
              PbServUpdatePbServ;
              PbServUpdatePbServ2;
              ModeArea55 := CounCodeGetCounCode5(PbSeArea53);
            end;
            LineTimeOpenLine(8);
            LastKey := 0;                                             { Check the keyboard input. }
          end;
        7:
          begin
            DownArea21Word := SetuArea20;
            SetuArea9 := DosUti26GetDosUti2612(25, 7, CostArea22, SetuArea17, 3, 255, SetuArea20);
            if SetuArea20 < 5 then
            begin
              SetuArea20 := 5;
            end;
            ColoSeleUpdateColoSele16(25, 7, CostArea22, StriMessGetStriMess2(SetuArea20));
            if SetuArea9 <> 27 then
            begin
              SetuArea9 := WritReseGetWritRese2(30, 7, 20, SetuArea21View);
            end;
          end;
        8:
          begin
            SetuArea9 := DosUti26GetDosUti2616(25, 8, CostArea22, SetuArea17, 10, 1000000000, WritArea100Value);
          end;
        9:
          begin
            SetuArea9 := GetAscii(40, 2, CostArea23, CostArea20, CostArea21, HostArea15, ClosArea99, 0);
            ColoSeleUpdateColoSele16(25, 9, CostArea22, Chr(ClosArea99));
          end;
        10:
          begin
            SetuArea9 := GetAscii(40, 2, CostArea23, CostArea20, CostArea21, HostArea15, SetuArea22, 0);
            ColoSeleUpdateColoSele16(25, 10, CostArea22, Chr(SetuArea22));
            DosUArea9 := SetuArea22;
          end;
        11:
          begin
            SetuArea9 := DosUti26GetDosUti2612(25, 11, CostArea22, SetuArea17, 3, 255, WritArea101);
          end;
        12:
          begin
            SetuArea9 := DosUti26GetDosUti2612(25, 12, CostArea22, SetuArea17, 3, 100, PbSeArea52);
          end;
        13:
          begin
            SetuArea9 := DosUti26GetDosUti2614(25, 13, CostArea22, SetuArea17, 4, 1024, SetuArea23Value);
          end;
        14:
          begin
            SetuArea9 := DosUti26GetDosUti2614(25, 14, CostArea22, SetuArea17, 5, 65535, WritArea102Value);
          end;
        15:
          begin
            if DownArea6Value <> 0 then
            begin
              DialogsUpdateMenu;
            end
            else
            begin
              LogCArea2Text := StriMessGetStriMess3(SetuArea24 div 60, 2)+':'+StriMessGetStriMess3(SetuArea24 mod 60, 2);
              SetuArea9 := DosUti26GetDosUti2611(25, 15, CostArea22, SetuArea17, 5, LogCArea2Text, ConfigCharsView+[58]);
              WritReseUpdateWritRese19(LogCArea2Text, SetuArea24Value);
              ColoSeleUpdateColoSele16(25, 15, CostArea22, StriMessGetStriMess3(SetuArea24 div 60, 2)+':'+
  StriMessGetStriMess3(SetuArea24 mod 60, 2));
              LogCArea2Text := StriMessGetStriMess3(SetuArea25 div 60, 2)+':'+StriMessGetStriMess3(SetuArea25 mod 60, 2);
              SetuArea9 := DosUti26GetDosUti2611(33, 15, CostArea22, SetuArea17, 5, LogCArea2Text, ConfigCharsView+[58]);
              WritReseUpdateWritRese19(LogCArea2Text, SetuArea25Value);
              ColoSeleUpdateColoSele16(33, 15, CostArea22, StriMessGetStriMess3(SetuArea25 div 60, 2)+':'+
  StriMessGetStriMess3(SetuArea25 mod 60, 2));
            end;
          end;
        16:
          begin
            SetuArea9 := DosUti26GetDosUti2612(25, 16, CostArea22, SetuArea17, 2, 24, DialArea24);
          end;
        17:
          begin
            SetuArea9 := DosUti26GetDosUti2613(34, 17, CostArea22, SetuArea17, SetuArea29);
            StriArea2 := PbSeArea54Text;
            if SetuArea9 = 13 then
            begin
              SetuArea9 := DosUti26GetDosUti2613(45, 17, CostArea22, SetuArea17, SetuArea28);
            end;
            StriArea3View := ScrArea33Text;
            if SetuArea9 = 13 then
            begin
              SetuArea9 := DosUti26GetDosUti2613(53, 17, CostArea22, SetuArea17, SetuArea26);
            end;
            ClosArea63 := DialArea25Text;
            if SetuArea9 = 13 then
            begin
              SetuArea9 := DosUti26GetDosUti2613(61, 17, CostArea22, SetuArea17, SetuArea27);
            end;
            DosUArea26 := WritArea103Text;
            if SetuArea9 = 13 then
            begin
              SetuArea9 := GetAscii(40, 2, CostArea23, CostArea20, CostArea21, HostArea15, WritArea104, 0);
            end;
            ColoSeleUpdateColoSele16(70, 17, CostArea22, Chr(WritArea104));
            LineTimeOpenLine(8);
          end;
        18:
          begin
            SetupGenFreeBufferTime(ScrArea34Value);
          end;
        19:
          begin
            SetupGenFreeBufferTime(PbSeArea55Value);
          end;
        20:
          begin
            ColoSeleUpdateColoSele25(25, 20, MainArea9);
          end;
        21:
          begin
            SetuArea9 := GetAscii(40, 2, CostArea23, CostArea20, CostArea21, HostArea15, InfoArea18, 0);
            ColoSeleUpdateColoSele16(25, 21, CostArea22, Chr(InfoArea18));
          end;
        22:
          begin
            Inc(SetuArea34);
            if SetuArea34 > 4 then
            begin
              SetuArea34 := 1;
            end;
            TimeArea2Value := SetuArea34;
            ColoSeleUpdateColoSele16(25, 22, CostArea22, StriMessGetStriMess2(SetuArea34));
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure SetupGenUpdateSetupGen12;
  {$F+}
  function GetSetupGenHelp(InnerArg: Byte): TStr20;
  begin
    case InnerArg of
      1:
        begin
          GetSetupGenHelp := 'Alt-Z for Help';
        end;
      2:
        begin
          GetSetupGenHelp := 'dsrdtr cd sdrd ctsrtsri';
        end;
      3:
        begin
          GetSetupGenHelp := 'System name';
        end;
      4:
        begin
          GetSetupGenHelp := 'Async Modem COM2 8N1';
        end;
    end;
  end;

  {$F+}
  function ShowSetupGenStatus2(InnerArg: Byte): TStr35;
  begin
    case InnerArg of
      1:
        begin
          ShowSetupGenStatus2 := 'Time 11:59:59';
        end;
      2:
        begin
          ShowSetupGenStatus2 := 'Online 15:59 (min/sec)';
        end;
      3:
        begin
          ShowSetupGenStatus2 := StriMessClearStriMess(WritArea112, 5)+StriMessGetStriMess43(375);
        end;
      4:
        begin
          ShowSetupGenStatus2 := 'Online 00:15 (hour/min)';
        end;
      5:
        begin
          ShowSetupGenStatus2 := StriMessClearStriMess(HostArea34, 5)+StriMessGetStriMess43(HostArea35 * 375 div 1000);
        end;
      6:
        begin
          ShowSetupGenStatus2 := ' x=  80  y=  24';
        end;
    end;
  end;

begin
  WriteMemory(CentreCol - 37, 10, CentreCol + 37, 15, CostArea20, CostArea21, 3, 1, HostArea15, ' General options 2 ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(23, 1, 23, 4, CostArea5);
  ColoSeleUpdateColoSele14(23, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(23, 5, Chr(CostArea4));
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Status start offline');
  ColoSeleUpdateColoSele14(2, 2, 'Status start online');
  ColoSeleUpdateColoSele14(2, 3, 'Status end offline');
  ColoSeleUpdateColoSele14(2, 4, 'Status end online');
  ColoSeleUpdateColoSele9(2, 1, ModeArea44);
  ColoSeleUpdateColoSele9(3, 2, ModeArea44);
  ColoSeleUpdateColoSele9(4, 3, ModeArea44);
  ColoSeleUpdateColoSele9(6, 4, ModeArea44);
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(25, 1, GetSetupGenHelp(SetuArea30));
  ColoSeleUpdateColoSele14(25, 2, GetSetupGenHelp(SetuArea31));
  ColoSeleUpdateColoSele14(25, 3, ShowSetupGenStatus2(SetuArea32));
  ColoSeleUpdateColoSele14(25, 4, ShowSetupGenStatus2(SetuArea33));
  LineTimeOpenLine(10);
  repeat
    CostArea9 := 83;
    ModeArea27 := 84;
    CostArea10 := 65;
    ModeArea28 := 85;
    DosUti26UpdateDosUti2611('GENERALM.HLP', '^hGeneral options 2');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 4, SetuArea104, CostArea23, 1, 22, 1);
    if LastKey = 13 then
    begin
      case SetuArea104 of
        1:
          begin
            Inc(SetuArea30);
            if SetuArea30 > 4 then
            begin
              SetuArea30 := 1;
            end;
            ColoSeleUpdateColoSele14(25, 1, StriMessClearStriMess(GetSetupGenHelp(SetuArea30), 25));
          end;
        2:
          begin
            Inc(SetuArea31);
            if SetuArea31 > 4 then
            begin
              SetuArea31 := 1;
            end;
            ColoSeleUpdateColoSele14(25, 2, StriMessClearStriMess(GetSetupGenHelp(SetuArea31), 25));
          end;
        3:
          begin
            Inc(SetuArea32);
            if SetuArea32 > 6 then
            begin
              SetuArea32 := 1;
            end;
            ColoSeleUpdateColoSele14(25, 3, StriMessClearStriMess(ShowSetupGenStatus2(SetuArea32), 35));
          end;
        4:
          begin
            Inc(SetuArea33);
            if SetuArea33 > 6 then
            begin
              SetuArea33 := 1;
            end;
            ColoSeleUpdateColoSele14(25, 4, StriMessClearStriMess(ShowSetupGenStatus2(SetuArea33), 35));
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure SetupGenUpdateHelp;
begin
  WriteMemory(CentreCol - 38, 2, CentreCol + 38, 22, CostArea20, CostArea21, 3, 1, HostArea15, ' External support ');
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(3, 15, '!P=COM1-8 !C=COM0-7 !0=DownPath !E=No Shell !@=listfile');
  ColoSeleUpdateColoSele14(3, 16, '!M=Swap !W=Wait  !B=Baud !L=Link !I=Irq  !A=Addr !H=Hex');
  ColoSeleUpdateColoSele14(3, 17, '!Q=Ask  !F=FileName  !CD=Cd first !25,!30,!43,!50=Lines');
  ColoSeleUpdateColoSele14(3, 18, '@HELP for online help');
  for WritArea38Index := 1 to 12 do
  begin
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(3, WritArea38 + 1, 'F'+StriMessGetStriMess2(WritArea38));
    if WritArea38 < 10 then
    begin
      ColoSeleUpdateColoSele9(4, WritArea38 + 1, ModeArea44);
    end;
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(9, WritArea38 + 1, WritArea99View2[WritArea38]);
    ColoSeleUpdateColoSele14(15, WritArea38 + 1, DownArea38View[WritArea38]);
  end;
  ColoSeleUpdateColoSele9(5, 11, ModeArea44);
  LineTimeOpenLine(11);
  repeat
    ModeArea33 := 48;
    for WritArea38Index := 1 to 9 do
    begin
      ModeArea26View[WritArea38] := WritArea38 + 48;
    end;
    DosUti26UpdateDosUti2611('GENERALM.HLP', '^hExternal support^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(2, 12, SetuArea105, CostArea23, 2, 6, 1);
    if LastKey = 13 then
    begin
      SetuArea9 := 13;
      if SetuArea105 <= 10 then
      begin
        SetuArea9 := WritReseGetWritRese2(9, SetuArea105 + 1, 4, WritArea99View3[SetuArea105].v);
      end;
      if SetuArea9 = 13 then
      begin
        SetuArea9 := WritReseGetWritRese2(15, SetuArea105 + 1, 60, DownArea38View3[SetuArea105].v);
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  LastKey := 0;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure SetupGenUpdateSetupGen13;
begin
  WriteMemory(CentreCol, 10, CentreCol + 22, 14, CostArea20, CostArea21, 3, 1, HostArea15, ' General options ');
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Options 1');
  ColoSeleUpdateColoSele14(2, 2, 'Options 2');
  ColoSeleUpdateColoSele14(2, 3, 'External support');
  ColoSeleUpdateColoSele10(10, 1, 10, 2, ModeArea44);
  ColoSeleUpdateColoSele9(2, 3, ModeArea44);
  repeat
    LineTimeOpenLine(7);
    DosUti26UpdateDosUti2611('GENERALM.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    CostArea9 := 49;
    ModeArea27 := 50;
    CostArea10 := 69;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 3, SetuArea102, CostArea23, 1, 0, 1);
    if LastKey = 13 then
    begin
      case SetuArea102 of
        1:
          begin
            SetupGenUpdateSetupGen11;
          end;
        2:
          begin
            SetupGenUpdateSetupGen12;
          end;
        3:
          begin
            SetupGenUpdateHelp;
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure SetupGenUpdateSetupGen15;
var
  Value: Byte;
  {$F+}
  procedure SetupGenUpdateSetupGen14;
  begin
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(23, 1, StriMessGetStriMess27(SetuArea35));
    ColoSeleUpdateColoSele14(23, 2, StriMessGetStriMess27(SetuArea36));
    ColoSeleUpdateColoSele14(23, 3, StriMessGetStriMess27(FileArea73));
    ColoSeleUpdateColoSele14(23, 4, StriMessGetStriMess27(WritArea105));
    ColoSeleUpdateColoSele14(23, 5, StriMessGetStriMess27(SetuArea37));
    ColoSeleUpdateColoSele14(23, 6, StriMessGetStriMess27(SetuArea38));
    ColoSeleUpdateColoSele14(23, 7, StriMessGetStriMess27(SetuArea39));
    ColoSeleUpdateColoSele14(23, 8, StriMessGetStriMess27(SetuArea40));
    ColoSeleUpdateColoSele14(23, 9, StriMessGetStriMess27(SetuArea41));
    ColoSeleUpdateColoSele14(23, 10, StriMessGetStriMess27(PhonArea36));
    ColoSeleUpdateColoSele14(23, 11, StriMessGetStriMess27(SetuArea42));
    ColoSeleUpdateColoSele14(23, 12, StriMessGetStriMess27(SetuArea43));
    ColoSeleUpdateColoSele14(23, 13, StriMessGetStriMess27(SetuArea44));
    ColoSeleUpdateColoSele14(23, 14, StriMessGetStriMess27(SetuArea45));
    ColoSeleUpdateColoSele14(23, 15, StriMessGetStriMess27(SetuArea46));
    ColoSeleUpdateColoSele14(23, 16, StriMessGetStriMess27(ConnArea22));
    ColoSeleUpdateColoSele14(23, 17, StriMessGetStriMess27(SetuArea47));
    ColoSeleUpdateColoSele14(23, 18, StriMessGetStriMess27(SetuArea48));
    ColoSeleUpdateColoSele14(23, 19, StriMessGetStriMess27(ConnArea23));
    ColoSeleUpdateColoSele14(23, 20, StriMessGetStriMess27(SetuArea49));
    ColoSeleUpdateColoSele14(23, 21, StriMessGetStriMess27(DownArea39));
    ColoSeleUpdateColoSele14(23, 22, StriMessGetStriMess27(SetuArea50));
    ColoSeleUpdateColoSele14(49, 1, StriMessGetStriMess27(SetuArea51));
    ColoSeleUpdateColoSele14(49, 2, StriMessGetStriMess27(PhonArea37));
    ColoSeleUpdateColoSele14(49, 3, StriMessGetStriMess27(SetuArea52));
    ColoSeleUpdateColoSele14(49, 4, StriMessGetStriMess27(SetuArea53));
    ColoSeleUpdateColoSele14(49, 5, StriMessGetStriMess27(SetuArea54));
    ColoSeleUpdateColoSele14(49, 6, StriMessGetStriMess27(SetuArea55));
    ColoSeleUpdateColoSele14(49, 7, StriMessGetStriMess27(MainArea10));
    ColoSeleUpdateColoSele14(49, 8, StriMessGetStriMess27(SetuArea56));
    ColoSeleUpdateColoSele14(49, 9, StriMessGetStriMess27(SetuArea57));
    ColoSeleUpdateColoSele14(49, 11, StriMessGetStriMess27(SetuArea58));
    ColoSeleUpdateColoSele14(49, 12, StriMessGetStriMess27(SetuArea59));
    ColoSeleUpdateColoSele14(49, 13, StriMessGetStriMess27(SetuArea60));
    ColoSeleUpdateColoSele14(49, 14, StriMessGetStriMess27(WritArea106));
    ColoSeleUpdateColoSele14(49, 15, StriMessGetStriMess27(SetuArea61));
    ColoSeleUpdateColoSele14(49, 16, StriMessGetStriMess27(SetuArea62));
    ColoSeleUpdateColoSele14(49, 18, StriMessGetStriMess27(PbSeArea78));
    ColoSeleUpdateColoSele14(49, 19, StriMessGetStriMess27(SetuArea63));
    ColoSeleUpdateColoSele14(49, 20, StriMessGetStriMess27(SetuArea64));
    ColoSeleUpdateColoSele14(49, 21, StriMessGetStriMess27(SetuArea65));
    ColoSeleUpdateColoSele14(49, 22, StriMessGetStriMess27(SetuArea66));
    ColoSeleUpdateColoSele14(75, 1, StriMessGetStriMess27(SetuArea67));
    ColoSeleUpdateColoSele14(75, 2, StriMessGetStriMess27(SetuArea68));
    ColoSeleUpdateColoSele14(75, 3, StriMessGetStriMess27(SetuArea69));
    ColoSeleUpdateColoSele14(75, 4, StriMessGetStriMess27(SetuArea70));
    ColoSeleUpdateColoSele14(75, 6, StriMessGetStriMess27(SetuArea71));
    ColoSeleUpdateColoSele14(75, 7, StriMessGetStriMess27(SetuArea72));
    ColoSeleUpdateColoSele14(75, 9, StriMessGetStriMess27(SetuArea73));
    ColoSeleUpdateColoSele14(75, 10, StriMessGetStriMess27(SetuArea74));
    ColoSeleUpdateColoSele14(75, 11, StriMessGetStriMess27(ClosArea100));
    ColoSeleUpdateColoSele14(75, 12, StriMessGetStriMess27(SetuArea75));
    ColoSeleUpdateColoSele14(75, 13, StriMessGetStriMess27(SetuArea76));
    ColoSeleUpdateColoSele14(75, 14, StriMessGetStriMess27(MainArea11));
    ColoSeleUpdateColoSele14(75, 15, StriMessGetStriMess27(ClosArea101));
    ColoSeleUpdateColoSele14(75, 16, StriMessGetStriMess27(PbSeArea79));
    ColoSeleUpdateColoSele14(75, 17, StriMessGetStriMess27(SetuArea77));
    ColoSeleUpdateColoSele14(75, 18, StriMessGetStriMess27(WritArea107));
    ColoSeleUpdateColoSele14(75, 19, StriMessGetStriMess27(SetuArea78));
    ColoSeleUpdateColoSele14(75, 20, StriMessGetStriMess27(SetuArea79));
  end;

  {$F+}
  procedure ShowSetupGenCapture;
  begin
    if WritArea105 <> 0 then
    begin
      PhonArea5 := PhonArea5 or 1;
    end
    else
    begin
      PhonArea5 := PhonArea5 and 254;
    end;
    ConnArea := SetuArea71;
    if SetuArea71 <> 0 then
    begin
      UpdateMousAsse;
    end
    else
    begin
      MousAsseUpdateMousAsse;
    end;
    WritArea58 := SetuArea57;
    OpCrArea6Flag := (ExtendedKeyboard <> 0) and (SetuArea72 <> 0);
    WritArea55 := SetuArea67;
    WritArea56 := SetuArea68;
    WritArea57 := SetuArea69;
    DownArea24 := SetuArea58;
    DosUArea23 := SetuArea39;
    PbSeArea5 := SetuArea35;
    FileArea45 := SetuArea35;
    if FileArea45 <> 0 then
    begin
      ColoSeleUpdateColoSele21;
    end
    else
    begin
      ColoSeleUpdateColoSele22;
    end;
  end;

begin
  Value := FileArea45;
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 24, CostArea20, CostArea21, 3, 0, HostArea15, '');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(21, 1, 21, 22, CostArea5);
  ColoSeleUpdateColoSele11(27, 1, 27, 22, CostArea5);
  ColoSeleUpdateColoSele11(47, 1, 47, 22, CostArea5);
  ColoSeleUpdateColoSele11(53, 1, 53, 22, CostArea5);
  ColoSeleUpdateColoSele11(73, 1, 73, 22, CostArea5);
  ColoSeleUpdateColoSele14(21, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(21, 23, Chr(CostArea4));
  ColoSeleUpdateColoSele14(27, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(27, 23, Chr(CostArea4));
  ColoSeleUpdateColoSele14(47, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(47, 23, Chr(CostArea4));
  ColoSeleUpdateColoSele14(53, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(53, 23, Chr(CostArea4));
  ColoSeleUpdateColoSele14(73, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(73, 23, Chr(CostArea4));
  ColoSeleUpdateColoSele14(61, 0, Chr(ModeArea6)+' Toggles '+Chr(ModeArea5));
  ColoSeleUpdateColoSele10(62, 0, 70, 0, HostArea15);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Blind support');
  ColoSeleUpdateColoSele14(2, 2, 'Deaf support');
  ColoSeleUpdateColoSele14(2, 3, 'Blind transfer');
  ColoSeleUpdateColoSele14(2, 4, 'Sound');
  ColoSeleUpdateColoSele14(2, 5, 'Connect alarm');
  ColoSeleUpdateColoSele14(2, 6, 'Transfer then beep');
  ColoSeleUpdateColoSele14(2, 7, 'Key click');
  ColoSeleUpdateColoSele14(2, 8, 'Show ScrollText');
  ColoSeleUpdateColoSele14(2, 9, 'Opening screen');
  ColoSeleUpdateColoSele14(2, 10, 'Closing screen');
  ColoSeleUpdateColoSele14(2, 11, 'Ask start device');
  ColoSeleUpdateColoSele14(2, 12, 'Start in phone');
  ColoSeleUpdateColoSele14(2, 13, 'Start in top');
  ColoSeleUpdateColoSele14(2, 14, 'Ask phone');
  ColoSeleUpdateColoSele14(2, 15, 'Phonebook after');
  ColoSeleUpdateColoSele14(2, 16, 'Jump back to phone');
  ColoSeleUpdateColoSele14(2, 17, 'Dialer auto untag');
  ColoSeleUpdateColoSele14(2, 18, 'Quick dialing bar');
  ColoSeleUpdateColoSele14(2, 19, 'Return aborts');
  ColoSeleUpdateColoSele14(2, 20, 'Show big CONNECT');
  ColoSeleUpdateColoSele14(2, 21, 'Flash numlock');
  ColoSeleUpdateColoSele14(2, 22, 'Private dialing');
  ColoSeleUpdateColoSele14(29, 1, 'Auto save config');
  ColoSeleUpdateColoSele14(29, 2, 'Auto save history');
  ColoSeleUpdateColoSele14(29, 3, 'Auto update baud');
  ColoSeleUpdateColoSele14(29, 4, 'Backup cfg/phone');
  ColoSeleUpdateColoSele14(29, 5, 'Second backup');
  ColoSeleUpdateColoSele14(29, 6, 'Save before dial');
  ColoSeleUpdateColoSele14(29, 7, 'Save scrollback');
  ColoSeleUpdateColoSele14(29, 8, 'Save tagfile');
  ColoSeleUpdateColoSele14(29, 9, 'Open logfile');
  ColoSeleUpdateColoSele14(29, 11, 'Auto-open capture');
  ColoSeleUpdateColoSele14(29, 12, 'Overwrite capture');
  ColoSeleUpdateColoSele14(29, 13, 'Append capture');
  ColoSeleUpdateColoSele14(29, 14, 'Ctrl in capture');
  ColoSeleUpdateColoSele14(29, 15, 'Capture keystroke');
  ColoSeleUpdateColoSele14(29, 16, 'Special capture');
  ColoSeleUpdateColoSele14(29, 18, 'Hide passwords');
  ColoSeleUpdateColoSele14(29, 19, 'Password checking');
  ColoSeleUpdateColoSele14(29, 20, 'Crypt cfg/fon');
  ColoSeleUpdateColoSele14(29, 21, 'Ask at Alt-X');
  ColoSeleUpdateColoSele14(29, 22, 'Ask at Alt-H');
  ColoSeleUpdateColoSele14(55, 1, 'Show when Ctrl');
  ColoSeleUpdateColoSele14(55, 2, 'Show when Alt');
  ColoSeleUpdateColoSele14(55, 3, 'Show when Ctrl+Sh');
  ColoSeleUpdateColoSele14(55, 4, 'Baud in status');
  ColoSeleUpdateColoSele14(55, 6, 'Mouse');
  ColoSeleUpdateColoSele14(55, 7, 'Enhanced keyboard');
  ColoSeleUpdateColoSele14(55, 9, 'Auto ANSI');
  ColoSeleUpdateColoSele14(55, 10, 'Flush Cache');
  ColoSeleUpdateColoSele14(55, 11, 'Import descript.');
  ColoSeleUpdateColoSele14(55, 12, 'RegInfo bright');
  ColoSeleUpdateColoSele14(55, 13, 'Select Sort');
  ColoSeleUpdateColoSele14(55, 14, 'Shell information');
  ColoSeleUpdateColoSele14(55, 15, 'Tag advance');
  ColoSeleUpdateColoSele14(55, 16, 'Transfer info');
  ColoSeleUpdateColoSele14(55, 17, 'Transfer slice');
  ColoSeleUpdateColoSele14(55, 18, 'Wrap word in chat');
  ColoSeleUpdateColoSele14(55, 19, 'EMSI debug info');
  ColoSeleUpdateColoSele14(55, 20, 'Alt-K infoscreen');
  ColoSeleUpdateColoSele14(55, 22, 'Reset toggles');
  SetupGenUpdateSetupGen14;
  repeat
    if SetuArea106 = 1 then
    begin
      LineTimeOpenLine(12);
      repeat
        ModeArea4 := 1;
        ModeArea40Count := 21823819;
        SetuArea15 := 17760265;
        ModeArea42Word := 32;
        DosUti26UpdateDosUti2611('TOGGLESM.HLP', '');
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        ModeArea3 := 0;
        { Check the keyboard input. }
        LastKey := DosUti26ClearDosUti26(1, 22, SetuArea107, CostArea23, 1, 20, 1);
        if (SetuArea71 <> 0) and (SetuArea5 <> 0) then
        begin
          if SetuArea16 >= 49 then
          begin
            LastKey := 271;
          end
          else if SetuArea16 >= 27 then
          begin
            LastKey := 9;
          end
          else
          begin
            LastKey := 13;                                            { Check the keyboard input. }
          end;
        end;
        if (LastKey = 32) or (LastKey = 13) then
        begin
          case SetuArea107 of
            1:
              begin
                ColoSeleUpdateColoSele24(23, 1, SetuArea35);
                ShowSetupGenCapture;
              end;
            2:
              begin
                ColoSeleUpdateColoSele24(23, 2, SetuArea36);
              end;
            3:
              begin
                ColoSeleUpdateColoSele24(23, 3, FileArea73);
              end;
            4:
              begin
                if DownArea6Value <> 0 then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  ColoSeleUpdateColoSele24(23, 4, WritArea105);
                  ShowSetupGenCapture;
                end;
              end;
            5:
              begin
                if DownArea6Value <> 0 then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  ColoSeleUpdateColoSele24(23, 5, SetuArea37);
                end;
              end;
            6:
              begin
                ColoSeleUpdateColoSele24(23, 6, SetuArea38);
              end;
            7:
              begin
                ColoSeleUpdateColoSele24(23, 7, SetuArea39);
                ShowSetupGenCapture;
              end;
            8:
              begin
                if SetuArea7 = 139 then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  ColoSeleUpdateColoSele24(23, 8, SetuArea40);
                end;
              end;
            9:
              begin
                if SetuArea7 = 139 then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  ColoSeleUpdateColoSele24(23, 9, SetuArea41);
                end;
              end;
            10:
              begin
                if SetuArea7 = 139 then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  ColoSeleUpdateColoSele24(23, 10, PhonArea36);
                end;
              end;
            11:
              begin
                if SetuArea7 = 139 then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  ColoSeleUpdateColoSele24(23, 11, SetuArea42);
                end;
              end;
            12:
              begin
                ColoSeleUpdateColoSele24(23, 12, SetuArea43);
              end;
            13:
              begin
                ColoSeleUpdateColoSele24(23, 13, SetuArea44);
              end;
            14:
              begin
                ColoSeleUpdateColoSele24(23, 14, SetuArea45);
              end;
            15:
              begin
                ColoSeleUpdateColoSele24(23, 15, SetuArea46);
              end;
            16:
              begin
                ColoSeleUpdateColoSele24(23, 16, ConnArea22);
              end;
            17:
              begin
                ColoSeleUpdateColoSele24(23, 17, SetuArea47);
              end;
            18:
              begin
                ColoSeleUpdateColoSele24(23, 18, SetuArea48);
              end;
            19:
              begin
                ColoSeleUpdateColoSele24(23, 19, ConnArea23);
              end;
            20:
              begin
                ColoSeleUpdateColoSele24(23, 20, SetuArea49);
              end;
            21:
              begin
                ColoSeleUpdateColoSele24(23, 21, DownArea39);
              end;
            22:
              begin
                ColoSeleUpdateColoSele24(23, 22, SetuArea50);
              end;
          end;
        end;
      { Check the keyboard input. }
      until (LastKey = 27) or (LastKey = 9) or (LastKey = 271) or (LastKey = 331) or (LastKey = 333);
    end
    else if SetuArea106 = 2 then
    begin
      if SetuArea107 > 22 then
      begin
        SetuArea107 := 22;
      end;
      LineTimeOpenLine(13);
      repeat
        ModeArea4 := 1;
        ModeArea40Count := 21823819;
        SetuArea15 := 17760265;
        ModeArea42Word := 32;
        DosUti26UpdateDosUti2611('TOGGLESM.HLP', '');
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        ModeArea3 := 0;
        ModeArea23 := 0;
        ModeArea25 := 0;
        { Check the keyboard input. }
        LastKey := DosUti26ClearDosUti26(1, 22, SetuArea107, CostArea23, 28, 46, 1);
        if (SetuArea71 <> 0) and (SetuArea5 <> 0) then
        begin
          if SetuArea16 <= 26 then
          begin
            LastKey := 271;
          end
          else if SetuArea16 >= 49 then
          begin
            LastKey := 9;
          end
          else
          begin
            LastKey := 13;                                            { Check the keyboard input. }
          end;
        end;
        if (LastKey = 32) or (LastKey = 13) then
        begin
          case SetuArea107 of
            1:
              begin
                ColoSeleUpdateColoSele24(49, 1, SetuArea51);
                TermKeysSetWrite(0);
              end;
            2:
              begin
                ColoSeleUpdateColoSele24(49, 2, PhonArea37);
              end;
            3:
              begin
                ColoSeleUpdateColoSele24(49, 3, SetuArea52);
              end;
            4:
              begin
                ColoSeleUpdateColoSele24(49, 4, SetuArea53);
              end;
            5:
              begin
                ColoSeleUpdateColoSele24(49, 5, SetuArea54);
              end;
            6:
              begin
                ColoSeleUpdateColoSele24(49, 6, SetuArea55);
              end;
            7:
              begin
                ColoSeleUpdateColoSele24(49, 7, MainArea10);
              end;
            8:
              begin
                ColoSeleUpdateColoSele24(49, 8, SetuArea56);
              end;
            9:
              begin
                ColoSeleUpdateColoSele24(49, 9, SetuArea57);
                ShowSetupGenCapture;
              end;
            11:
              begin
                ColoSeleUpdateColoSele24(49, 11, SetuArea58);
                ShowSetupGenCapture;
              end;
            12:
              begin
                ColoSeleUpdateColoSele24(49, 12, SetuArea59);
                SetuArea60 := 0;
                ColoSeleUpdateColoSele16(49, 13, CostArea22, StriMessGetStriMess27(SetuArea60));
              end;
            13:
              begin
                ColoSeleUpdateColoSele24(49, 13, SetuArea60);
                SetuArea59 := 0;
                ColoSeleUpdateColoSele16(49, 12, CostArea22, StriMessGetStriMess27(SetuArea59));
              end;
            14:
              begin
                ColoSeleUpdateColoSele24(49, 14, WritArea106);
              end;
            15:
              begin
                if SetuArea7 = 139 then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  ColoSeleUpdateColoSele24(49, 15, SetuArea61);
                end;
              end;
            16:
              begin
                if SetuArea7 = 139 then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  ColoSeleUpdateColoSele24(49, 16, SetuArea62);
                end;
              end;
            18:
              begin
                if DownArea6Value <> 0 then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  ColoSeleUpdateColoSele24(49, 18, PbSeArea78);
                end;
              end;
            19:
              begin
                ColoSeleUpdateColoSele24(49, 19, SetuArea63);
              end;
            20:
              begin
                if DownArea6Value <> 0 then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  ColoSeleUpdateColoSele24(49, 20, SetuArea64);
                end;
              end;
            21:
              begin
                ColoSeleUpdateColoSele24(49, 21, SetuArea65);
              end;
            22:
              begin
                ColoSeleUpdateColoSele24(49, 22, SetuArea66);
              end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until (LastKey = 27) or (LastKey = 9) or (LastKey = 271) or (LastKey = 331) or (LastKey = 333);
    end
    else if SetuArea106 = 3 then
    begin
      if SetuArea107 > 22 then
      begin
        SetuArea107 := 22;
      end;
      LineTimeOpenLine(14);
      repeat
        ModeArea4 := 1;
        ModeArea40Count := 21823819;
        SetuArea15 := 17760265;
        ModeArea42Word := 32;
        DosUti26UpdateDosUti2611('TOGGLESM.HLP', '');
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        ModeArea3 := 0;
        ProtArea4 := 0;
        ModeArea22 := 0;
        SetuArea14Value := 0;
        { Check the keyboard input. }
        LastKey := DosUti26ClearDosUti26(1, 22, SetuArea107, CostArea23, 54, 72, 1);
        if (SetuArea71 <> 0) and (SetuArea5 <> 0) then
        begin
          if SetuArea16 <= 26 then
          begin
            LastKey := 9;
          end
          else if SetuArea16 <= 48 then
          begin
            LastKey := 271;
          end
          else
          begin
            LastKey := 13;                                            { Check the keyboard input. }
          end;
        end;
        if (LastKey = 32) or (LastKey = 13) then
        begin
          case SetuArea107 of
            1:
              begin
                ColoSeleUpdateColoSele24(75, 1, SetuArea67);
                ShowSetupGenCapture;
              end;
            2:
              begin
                ColoSeleUpdateColoSele24(75, 2, SetuArea68);
                ShowSetupGenCapture;
              end;
            3:
              begin
                ColoSeleUpdateColoSele24(75, 3, SetuArea69);
                ShowSetupGenCapture;
              end;
            4:
              begin
                ColoSeleUpdateColoSele24(75, 4, SetuArea70);
              end;
            6:
              begin
                ColoSeleUpdateColoSele24(75, 6, SetuArea71);
                ShowSetupGenCapture;
              end;
            7:
              begin
                ColoSeleUpdateColoSele24(75, 7, SetuArea72);
                ShowSetupGenCapture;
              end;
            9:
              begin
                ColoSeleUpdateColoSele24(75, 9, SetuArea73);
              end;
            10:
              begin
                ColoSeleUpdateColoSele24(75, 10, SetuArea74);
              end;
            11:
              begin
                ColoSeleUpdateColoSele24(75, 11, ClosArea100);
              end;
            12:
              begin
                if SetuArea7 = 139 then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  ColoSeleUpdateColoSele24(75, 12, SetuArea75);
                end;
              end;
            13:
              begin
                ColoSeleUpdateColoSele24(75, 13, SetuArea76);
              end;
            14:
              begin
                ColoSeleUpdateColoSele24(75, 14, MainArea11);
              end;
            15:
              begin
                ColoSeleUpdateColoSele24(75, 15, ClosArea101);
              end;
            16:
              begin
                ColoSeleUpdateColoSele24(75, 16, PbSeArea79);
              end;
            17:
              begin
                ColoSeleUpdateColoSele24(75, 17, SetuArea77);
              end;
            18:
              begin
                ColoSeleUpdateColoSele24(75, 18, WritArea107);
              end;
            19:
              begin
                if SetuArea7 = 139 then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  ColoSeleUpdateColoSele24(75, 19, SetuArea78);
                end;
              end;
            20:
              begin
                ColoSeleUpdateColoSele24(75, 20, SetuArea79);
              end;
            22:
              begin
                if DialogsGetDialogs11('Are you sure ?', 0, 0) <> 0 then
                begin
                  PbServUpdatePbServ3;
                  ShowSetupGenCapture;
                  SetupGenUpdateSetupGen14;
                end;
                LineTimeOpenLine(14);
              end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until (LastKey = 27) or (LastKey = 9) or (LastKey = 271) or (LastKey = 331) or (LastKey = 333);
    end;
    if (LastKey = 9) or (LastKey = 333) then
    begin
      Inc(SetuArea106);
    end
    else if (LastKey = 271) or (LastKey = 331) then
    begin
      Dec(SetuArea106);
    end;
    if SetuArea106 < 1 then
    begin
      SetuArea106 := 3;
    end
    else if SetuArea106 > 3 then
    begin
      SetuArea106 := 1;
    end;
  until LastKey = 27;                                                 { Check the keyboard input. }
  ColoSeleUpdateColoSele28;
  if FileArea45 <> 0 then
  begin
    FileArea42Value := 0;
    PbSeArea79 := 0;
  end;
  if (Value <> 0) and (FileArea45 = 0) then
  begin
    ColoSeleUpdateColoSele28;
  end
  else if (FileArea45 <> 0) and (Value = 0) then
  begin
    ColoSeleUpdateColoSele30;
  end;
end;

{$F+}
procedure SetupGenUpdateSetupGen17;
  {$F+}
  procedure SetupGenUpdateSetupGen16;
    {$F+}
    procedure SetupGenUpdateDownload;
    begin
      ColoSeleUpdateColoSele30;
      WriteMemory(2, 5, 60, 14, CostArea20, CostArea21, 3, 1, HostArea15, ' Download paths ');
      CostArea99 := CostArea20;
      ColoSeleUpdateColoSele14(5, 0, Chr(CostArea3));
      ColoSeleUpdateColoSele14(5, 9, Chr(CostArea4));
      ColoSeleUpdateColoSele11(5, 1, 5, 8, CostArea5);
      CostArea99 := CostArea21;
      for WritArea38Index := 1 to 8 do
      begin
        ColoSeleUpdateColoSele16(3, WritArea38Value, ModeArea44, StriMessGetStriMess2(WritArea38));
        ColoSeleUpdateColoSele16(7, WritArea38Value, CostArea22, DownArea40View[WritArea38]);
      end;
      repeat
        if SetuArea82 > 0 then
        begin
          ColoSeleUpdateColoSele16(1, SetuArea82, ModeArea44, Chr(ClosArea99));
        end;
        for WritArea38Index := 1 to 8 do
        begin
          ModeArea26View[WritArea38] := WritArea38 + 48;
          LineArea2 := 'Download directories, that can be selected for each phone entry';
        end;
        DosUti26UpdateDosUti2611('FILEPATH.HLP', '^hDownload manager^n');
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        { Check the keyboard input. }
        LastKey := DosUti26ClearDosUti26(1, 8, ClosArea71, CostArea23, 1, 4, 0);
        if LastKey = 13 then
        begin
          repeat
            CostArea := 1;
            SetuArea9 := DosUti26GetDosUti2611(7, ClosArea71, CostArea22, SetuArea17, 45, DownArea40View[ClosArea71],
  AllCharsView-ModemCharsView);
            CostArea := 0;
            DownArea40View[ClosArea71] := StriMessGetStriMess23(StriMessGetStriMess12(DownArea40View[ClosArea71], [32]));
            ColoSeleUpdateColoSele16(7, ClosArea71, CostArea22, DownArea40View[ClosArea71]);
          until TermScrFindDirectory(DownArea40View[ClosArea71]) <> 0;
        end;
      until LastKey = 27;                                             { Check the keyboard input. }
      LastKey := 0;
      ColoSeleUpdateColoSele28;
      ColoSeleUpdateColoSele31;
    end;

    {$F+}
    procedure ShowSetupGenDirectory;
    begin
      CostArea99 := CostArea22;
      ColoSeleUpdateColoSele14(23, 1, ModemEdGetModemEd2(SetuArea82));
      for WritArea38Index := 1 to 19 do
      begin
        ColoSeleUpdateColoSele14(2, WritArea38 + 3, StriMessClearStriMess(SetuArea80View[WritArea38], 12));
        ColoSeleUpdateColoSele14(23, WritArea38 + 3, StriMessClearStriMess(SetuArea81View2[WritArea38], 46));
      end;
    end;

  begin
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, 24, CostArea20, CostArea21, 3, 0, HostArea15, ' Download manager ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(21, 1, 21, 22, CostArea5);
    ColoSeleUpdateColoSele14(21, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(21, 23, Chr(CostArea4));
    ColoSeleUpdateColoSele16(0, 3, CostArea20, Chr(CostArea6)+ClearStriMess(InfoArea, 78)+Chr(CostArea7));
    ColoSeleUpdateColoSele14(21, 3, Chr(SetupTabValue));
    CostArea99 := CostArea21;
    TermKeysUpdateTermKeys16(2, 1, 'D', 'Default download');
    TermKeysUpdateTermKeys16(2, 2, 'O', 'Download paths');
    ShowSetupGenDirectory;
    repeat
      LogCArea2Text := 'DO';
      Move(CostArea8, CostArea9, LogCArea2);                          { Copy the data to the destination. }
      DosUti26UpdateDosUti2611('FILEPATH.HLP', '^hDownload manager^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      LineTimeOpenLine(16);
      ModeArea3 := 0;
      ModeArea19 := 0;
      LastKey := DosUti26ClearDosUti26(1, 22, SetuArea109, CostArea23, 1, 20, 1);
      CostArea := 1;
      if LastKey = 13 then
      begin
        case SetuArea109 of
          1:
            begin
              ColoSeleUpdateColoSele16(1, SetuArea82 + 1, CostArea21, ' ');
              ModemEdUpdateDownload(SetuArea82);
              FileArea51 := SetuArea82;
              ColoSeleUpdateColoSele16(23, 1, CostArea22, StriMessClearStriMess(ModemEdGetModemEd2(SetuArea82), 45));
            end;
          2:
            begin
              SetupGenUpdateDownload;
            end;
          4..22:
            begin
              SetuArea9 := WritReseGetWritRese2(2, SetuArea109, 12, SetuArea80View2[SetuArea109 - 3].v);
              if SetuArea9 = 13 then
              begin
                repeat
                  SetuArea9 := DosUti26GetDosUti2611(23, SetuArea109, CostArea22, SetuArea17, 45,
  SetuArea81View[SetuArea109 - 3].v,
AllCharsView-ModemCharsView);
                  SetuArea81View[SetuArea109 - 3].v := StriMessGetStriMess23(StriMessGetStriMess12(
  SetuArea81View2[SetuArea109 -
3], [32]));
                  ColoSeleUpdateColoSele14(23, SetuArea109, StriMessClearStriMess(SetuArea81View2[SetuArea109 - 3], 47));
                until TermScrFindDirectory(SetuArea81View2[SetuArea109 - 3]) <> 0;
              end;
              if (SetuArea109 = 4) and (DialogsGetDialogs11('Change all wildcard paths to same', 0, 0) <> 0) then
              begin
                for WritArea38Index := 2 to 19 do
                begin
                  SetuArea81View[WritArea38].v := PbSeArea116;
                end;
                ShowSetupGenDirectory;
              end;
            end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    CostArea := 0;
    LastKey := 0;
    ColoSeleUpdateColoSele28;
  end;

  {$F+}
  procedure SetupGenUpdateDirectory;
  var
    Value2: Byte;
  begin
    CostArea := 0;
    WriteMemory(CentreCol - 37, 18, CentreCol + 37, 22, CostArea20, CostArea21, 3, 1, HostArea15, ' Filelist manager ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(22, 1, 22, 3, CostArea5);
    ColoSeleUpdateColoSele14(22, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(22, 4, Chr(CostArea4));
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(2, 1, 'Filelists directory');
    ColoSeleUpdateColoSele14(2, 2, 'Pack command');
    ColoSeleUpdateColoSele14(2, 3, 'Unpack command');
    ColoSeleUpdateColoSele10(2, 1, 2, 3, ModeArea44);
    ColoSeleUpdateColoSele16(24, 1, CostArea22, ClosArea105);
    ColoSeleUpdateColoSele14(24, 2, SetuArea100);
    ColoSeleUpdateColoSele14(24, 3, SetuArea101);
    Value2 := 1;
    repeat
      LogCArea2Text := 'FPU';
      Move(CostArea8, CostArea9, LogCArea2);                          { Copy the data to the destination. }
      DosUti26UpdateDosUti2611('FILEPATH.HLP', '^hFilelist manager^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      LineArea := 'Location of your filelists, !WARNING! must be seperate directory';
      LineArea2 := 'Command to pack your filelist directory';
      LineArea3 := 'Command to unpack your filelist directory';
      LastKey := DosUti26ClearDosUti26(1, 3, Value2, CostArea23, 1, 21, 1);
      if LastKey = 13 then
      begin
        case Value2 of
          1:
            begin
              repeat
                repeat
                  repeat
                    CostArea := 1;
                    SetuArea9 := DosUti26GetDosUti2611(24, 1, CostArea22, SetuArea17, 45, ClosArea105,
  AllCharsView-ModemCharsView);
                    ClosArea105 := StriMessGetStriMess23(StriMessGetStriMess12(ClosArea105, [32]));
                    ColoSeleUpdateColoSele14(24, 1, StriMessClearStriMess(ClosArea105, 47));
                    CostArea := 0;
                  until TermScrFindDirectory(ClosArea105) <> 0;
                until FExpand(ClosArea105)<>FExpand(PhonArea18Text);
              until ClosArea105Value > 3;
            end;
          2:
            begin
              SetuArea9 := WritReseGetWritRese2(24, 2, 29, SetuArea100);
            end;
          3:
            begin
              SetuArea9 := WritReseGetWritRese2(24, 3, 29, SetuArea101);
            end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    LastKey := 0;
    ColoSeleUpdateColoSele28;
    CostArea := 1;
  end;

begin
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 24, CostArea20, CostArea21, 3, 0, HostArea15, ' Filenames and paths ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(26, 1, 26, 22, CostArea5);
  ColoSeleUpdateColoSele14(26, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(26, 23, Chr(CostArea4));
  CostArea99 := CostArea21;
  TermKeysUpdateTermKeys16(2, 1, 'D', 'Download manager');
  TermKeysUpdateTermKeys16(2, 2, 'U', 'Upload directory');
  TermKeysUpdateTermKeys16(2, 3, 'S', 'Script directory');
  TermKeysUpdateTermKeys16(2, 4, 'T', 'Translation file');
  TermKeysUpdateTermKeys16(2, 5, 'P', 'Phonebook directory');
  TermKeysUpdateTermKeys16(2, 6, 'C', 'Capture directory');
  TermKeysUpdateTermKeys16(2, 7, 'F', 'Capture file');
  TermKeysUpdateTermKeys16(2, 8, 'L', 'Log file');
  TermKeysUpdateTermKeys16(2, 9, 'E', 'Editor filename');
  TermKeysUpdateTermKeys16(2, 10, 'I', 'Line command');
  TermKeysUpdateTermKeys16(2, 11, 'V', 'Viewer filename');
  TermKeysUpdateTermKeys16(2, 12, 'R', 'Protocol directory');
  TermKeysUpdateTermKeys16(2, 13, 'H', 'Shell directory');
  TermKeysUpdateTermKeys16(2, 14, 'W', 'Swap file');
  TermKeysUpdateTermKeys16(2, 15, 'Y', 'Utility directory');
  TermKeysUpdateTermKeys16(2, 16, 'M', 'Manual directory');
  TermKeysUpdateTermKeys16(2, 17, 'N', 'Run after download');
  TermKeysUpdateTermKeys16(2, 18, 'O', 'Run after upload');
  TermKeysUpdateTermKeys16(2, 19, 'Q', 'QWK reply files');
  TermKeysUpdateTermKeys16(2, 20, 'A', 'Semaphore directory');
  TermKeysUpdateTermKeys16(2, 21, 'X', 'Exit file');
  TermKeysUpdateTermKeys16(2, 22, 'G', 'Filelist manager');
  ColoSeleUpdateColoSele14(36, 4, '.XLT');
  ColoSeleUpdateColoSele14(36, 7, '.CAP');
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(28, 2, SetuArea83Text);
  ColoSeleUpdateColoSele14(28, 3, SeleArea2);
  ColoSeleUpdateColoSele14(28, 4, SetuArea99);
  ColoSeleUpdateColoSele14(28, 5, PbFiArea19);
  ColoSeleUpdateColoSele14(28, 6, SetuArea84);
  ColoSeleUpdateColoSele14(28, 7, SetuArea98);
  ColoSeleUpdateColoSele14(28, 8, WritArea108);
  ColoSeleUpdateColoSele14(28, 9, PbSeArea127);
  ColoSeleUpdateColoSele14(28, 10, PbSeArea128);
  ColoSeleUpdateColoSele14(28, 11, DialArea27);
  ColoSeleUpdateColoSele14(28, 12, DownArea42);
  ColoSeleUpdateColoSele14(28, 13, SetuArea85);
  ColoSeleUpdateColoSele14(28, 14, SetuArea86);
  ColoSeleUpdateColoSele14(28, 15, KeysArea30Text);
  ColoSeleUpdateColoSele14(28, 16, SetuArea87Text);
  ColoSeleUpdateColoSele14(28, 17, SetuArea90);
  ColoSeleUpdateColoSele14(28, 18, SetuArea91);
  ColoSeleUpdateColoSele14(28, 19, SetuArea94);
  ColoSeleUpdateColoSele14(41, 19, SetuArea95);
  ColoSeleUpdateColoSele14(54, 19, SetuArea96);
  ColoSeleUpdateColoSele14(67, 19, SetuArea97);
  ColoSeleUpdateColoSele14(28, 20, SetuArea92);
  ColoSeleUpdateColoSele14(28, 21, SetuArea93);
  repeat
    LogCArea2Text := 'DUSTPCFLEIVRHWYMNOQAXG';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    DosUti26UpdateDosUti2611('FILEPATH.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    LineTimeOpenLine(15);
    ModeArea4 := 1;
    ModeArea40 := 339;
    LastKey := DosUti26ClearDosUti26(1, 22, SetuArea108, CostArea23, 1, 25, 1);
    CostArea := 1;
    if (LastKey = 13) and (LastKey <> 339) or (LastKey = 339) and (SetuArea108 = 4) then
    begin
      case SetuArea108 of
        1:
          begin
            SetupGenUpdateSetupGen16;
          end;
        2:
          begin
            repeat
              SetuArea9 := DosUti26GetDosUti2611(28, 2, CostArea22, SetuArea17, 45, SetuArea83View,
  AllCharsView-ModemCharsView);
              SetuArea83View := StriMessGetStriMess23(StriMessGetStriMess12(SetuArea83Text, [32]));
              ColoSeleUpdateColoSele14(28, 2, StriMessClearStriMess(SetuArea83Text, 47));
            until TermScrFindDirectory(SetuArea83Text) <> 0;
          end;
        3:
          begin
            repeat
              SetuArea9 := DosUti26GetDosUti2611(28, 3, CostArea22, SetuArea17, 45, SeleArea2,
  AllCharsView-ModemCharsView);
              SeleArea2 := StriMessGetStriMess23(StriMessGetStriMess12(SeleArea2, [32]));
              ColoSeleUpdateColoSele14(28, 3, StriMessClearStriMess(SeleArea2, 47));
            until TermScrFindDirectory(SeleArea2) <> 0;
          end;
        4:
          begin
            if LastKey = 339 then                                     { Check the keyboard input. }
            begin
              SetuArea99Value := 0;
            end
            else
            begin
              TermScrWriteClose(SetuArea99Value);
            end;
            InfoArea5View := SetuArea99;
            CostArea99 := CostArea22;
            ColoSeleUpdateColoSele14(28, 4, StriMessClearStriMess(SetuArea99, 8));
          end;
        5:
          begin
            if TermKeysGetTermKeys2(2) <> 0 then
            begin
              repeat
                SetuArea9 := DosUti26GetDosUti2611(28, 5, CostArea22, SetuArea17, 45, PbFiArea19,
  AllCharsView-ModemCharsView);
                PbFiArea19 := StriMessGetStriMess23(StriMessGetStriMess12(PbFiArea19, [32]));
                ColoSeleUpdateColoSele14(28, 5, StriMessClearStriMess(PbFiArea19, 47));
              until TermScrFindDirectory(PbFiArea19) <> 0;
            end;
          end;
        6:
          begin
            repeat
              SetuArea9 := DosUti26GetDosUti2611(28, 6, CostArea22, SetuArea17, 45, SetuArea84,
  AllCharsView-ModemCharsView);
              SetuArea84 := StriMessGetStriMess23(StriMessGetStriMess12(SetuArea84, [32]));
              ColoSeleUpdateColoSele14(28, 6, StriMessClearStriMess(SetuArea84, 47));
            until TermScrFindDirectory(SetuArea84) <> 0;
          end;
        7:
          begin
            SetuArea9 := WritReseGetWritRese2(28, 7, 8, SetuArea98);
          end;
        8:
          begin
            SetuArea9 := WritReseGetWritRese2(28, 8, 45, WritArea108);
          end;
        9:
          begin
            if DialogsGetDialogs11('Select predefined editor', 0, 1) <> 0 then
            begin
              UpdatePbServ;
              ColoSeleUpdateColoSele16(28, 9, CostArea22, StriMessClearStriMess(PbSeArea127, 46));
            end
            else
            begin
              CostArea := 0;
              SetuArea9 := WritReseGetWritRese2(28, 9, 46, PbSeArea127);
              CostArea := 1;
              LogCArea2Text := StriMessGetStriMess29(PbSeArea127, 1);
              if StriMessGetStriMess15([58, 92], LogCArea2Text) = 0 then
              begin
                LogCArea2Text := FSearch(ClosRe10GetClosRe10(LogCArea2Text), GetEnv('PATH'));
                if LogCArea2 = 0 then
                begin
                  TermKeysUpdateTermKeys8('Not in PATH', 1);
                end;
              end;
            end;
          end;
        10:
          begin
            CostArea := 0;
            SetuArea9 := WritReseGetWritRese2(28, 10, 20, PbSeArea128View);
            CostArea := 1;
          end;
        11:
          begin
            CostArea := 0;
            SetuArea9 := WritReseGetWritRese2(28, 11, 46, DialArea27);
            CostArea := 1;
          end;
        12:
          begin
            repeat
              SetuArea9 := DosUti26GetDosUti2611(28, 12, CostArea22, SetuArea17, 45, DownArea42,
  AllCharsView-ModemCharsView);
              DownArea42 := StriMessGetStriMess23(StriMessGetStriMess12(DownArea42, [32]));
              ColoSeleUpdateColoSele14(28, 12, StriMessClearStriMess(DownArea42, 47));
            until TermScrFindDirectory(DownArea42) <> 0;
          end;
        13:
          begin
            repeat
              SetuArea9 := DosUti26GetDosUti2611(28, 13, CostArea22, SetuArea17, 45, SetuArea85,
  AllCharsView-ModemCharsView);
              SetuArea85 := StriMessGetStriMess23(StriMessGetStriMess12(SetuArea85, [32]));
              ColoSeleUpdateColoSele14(28, 13, StriMessClearStriMess(SetuArea85, 47));
            until TermScrFindDirectory(SetuArea85) <> 0;
          end;
        14:
          begin
            SetuArea9 := DosUti26GetDosUti2611(28, 14, CostArea22, SetuArea17, 45, SetuArea86,
  AllCharsView-ModemCharsView);
          end;
        15:
          begin
            repeat
              SetuArea9 := DosUti26GetDosUti2611(28, 15, CostArea22, SetuArea17, 45, KeysArea30View,
  AllCharsView-ModemCharsView);
              KeysArea30View := StriMessGetStriMess23(StriMessGetStriMess12(KeysArea30Text, [32]));
              ColoSeleUpdateColoSele14(28, 15, StriMessClearStriMess(KeysArea30Text, 47));
            until TermScrFindDirectory(KeysArea30Text) <> 0;
          end;
        16:
          begin
            WritArea38 := DialogsGetDialogs12('Change manual directory          ', 'Search TLAN_???\ paths and select',
'Enter manual path manually', 0, 1);
            if WritArea38 = 1 then
            begin
              ClearSelect;
              ColoSeleUpdateColoSele16(28, 16, CostArea22, StriMessClearStriMess(SetuArea87Text, 46));
            end
            else
            begin
              repeat
                SetuArea9 := DosUti26GetDosUti2611(28, 16, CostArea22, SetuArea17, 45, SetuArea87View,
  AllCharsView-ModemCharsView);
                SetuArea87View := StriMessGetStriMess23(StriMessGetStriMess12(SetuArea87Text, [32]));
                ColoSeleUpdateColoSele14(28, 16, StriMessClearStriMess(SetuArea87Text, 47));
              until TermScrFindDirectory(SetuArea87Text) <> 0;
            end;
          end;
        17:
          begin
            CostArea := 0;
            SetuArea9 := WritReseGetWritRese2(28, 17, 46, SetuArea90);
            CostArea := 1;
          end;
        18:
          begin
            CostArea := 0;
            SetuArea9 := WritReseGetWritRese2(28, 18, 46, SetuArea91);
            CostArea := 1;
          end;
        19:
          begin
            SetuArea9 := WritReseGetWritRese2(28, 19, 12, SetuArea94);
            if SetuArea9 = 13 then
            begin
              SetuArea9 := WritReseGetWritRese2(41, 19, 12, SetuArea95);
            end;
            if SetuArea9 = 13 then
            begin
              SetuArea9 := WritReseGetWritRese2(54, 19, 12, SetuArea96);
            end;
            if SetuArea9 = 13 then
            begin
              SetuArea9 := WritReseGetWritRese2(67, 19, 12, SetuArea97);
            end;
          end;
        20:
          begin
            repeat
              SetuArea9 := DosUti26GetDosUti2611(28, 20, CostArea22, SetuArea17, 45, SetuArea92,
  AllCharsView-ModemCharsView);
              SetuArea92 := StriMessGetStriMess23(StriMessGetStriMess12(SetuArea92, [32]));
              ColoSeleUpdateColoSele14(28, 20, StriMessClearStriMess(SetuArea92, 47));
            until TermScrFindDirectory(SetuArea92) <> 0;
          end;
        21:
          begin
            if SetuArea93Value = 0 then
            begin
              SetuArea93 := 'TER-EXIT.NOW';
            end;
            SetuArea9 := WritReseGetWritRese2(28, 21, 12, SetuArea93);
          end;
        22:
          begin
            SetupGenUpdateDirectory;
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  CostArea := 0;
  ColoSeleUpdateColoSele28;
end;

{$F+}
function SetupGenWriteWrite(Arg: Word; Arg2: Word; Arg3: Word; Arg4: Word): Byte;
var
  Num: Byte;
  Value3: Byte;
  Temp: TByteArray3;
  Num2: Word;
  Num3: Word absolute Temp;
begin
  SetupGenWriteWrite := 0;
  if DosUti28GetDosUti282(7)<8 then
  begin
    Exit;
  end;
  DosUti28ReadTimeDosUti28(7);
  with PFields(SetuArea11)^ do
  begin
    Num3 := OpCrArea14Word;
    Num2 := OpCrArea16Word;
    Num := CursorCol;
    Value3 := OpCrtGetOpCrt10;
    if SetuArea7 = 139 then
    begin
      SetWindow(ScreenCols - 22, 7, ScreenCols - 1, 14);
    end
    else
    begin
      SetWindow(ScreenCols - 47, 14, ScreenCols - 1, 15);
    end;
    ColoArea12 := 0;
    Inc(FieldValue2);
    CostArea99 := 112;
    if SetuArea7 = 139 then
    begin
      MoveCursor(FieldValue2, 8);                                     { Position the cursor in the window. }
    end
    else
    begin
      MoveCursor(FieldValue2, 2);
    end;
    Write(Chr(FieldData[FieldValue][FieldValue2]));
    if FieldData2[FieldValue].v <= FieldValue2 then
    begin
      FieldValue2 := 0;
      WriteLn;
      Inc(FieldValue);
      if FieldValue > FieldValue3 then
      begin
        FieldValue := 1;
      end;
    end;
  end;
  ColoArea12 := 1;
  OpCrArea14Word := Num3;
  OpCrArea16Word := Num2;
  MoveCursor(Num, Value3);                                            { Position the cursor in the window. }
end;

{$F-}
procedure SetupGenUpdateSetupGen18;
var
  Dispatch12: TStr51;
  Temp2: TStr50 absolute Dispatch12;
begin
  ColoArea12 := 0;
  if SetuArea7 = 139 then
  begin
    ColoSeleUpdateColoSele12(ScreenCols - 23, 7, ScreenCols - 1, 14, 112, 32);
    Temp2 := ClearStriMess(InfoArea, 21);
    ColoSeleUpdateColoSele14(ScreenCols - 23, 6, ' '+Dispatch12+' ');
    ColoSeleUpdateColoSele14(ScreenCols - 23, 15, ' '+Dispatch12+' ');
  end
  else
  begin
    ColoSeleUpdateColoSele12(ScreenCols - 48, 14, ScreenCols - 1, 15, 112, 32);
    Temp2 := ClearStriMess(InfoArea, 48);
    ColoSeleUpdateColoSele14(ScreenCols - 48, 13, Dispatch12);
    ColoSeleUpdateColoSele14(ScreenCols - 48, 16, Dispatch12);
  end;
  ColoArea12 := 1;
end;

{$F-}
procedure SetupGenUpdateTerminal(var Arg5);
var
  Num: Word;
  Value3: Byte;
  Value4: Byte;
  Temp3: Boolean absolute Value3;
  Value5: Byte absolute Num;
begin
  { Check the largest free heap block. }
  Temp3 := (FileArea45 = 0) and (MaxAvail>5368) and ((SetuArea40 <> 0) or (SetuArea40 = 0) and (SetuArea7 <> 187));
  if Value3 <> 0 then
  begin
    GetMem(SetuArea11, 1272);
    if SetuArea7 = 139 then
    begin
      with PFields2(SetuArea11)^ do
      begin
        FieldValue := 1;
        FieldValue2 := 0;
        if PbSeArea53 = 49 then
        begin
          FieldData3 := ' Vielen Dank f'#129'r die';
          FieldData4 := '   Verwendung von';
          FieldData5 := ' ';
          FieldData6 := '      TERMINATE';
          FieldData7 := ' The Final Terminal';
          FieldData8 := ' ';
          FieldData9 := 'Wir hoffen, da'#225' Sie';
          FieldData10 := 'dieses Program n'#129'tz-';
          FieldData11 := 'lich finden und es';
          FieldData12 := 'auch zuk'#129'nftig';
          FieldData13 := 'verwenden werden...';
          FieldData14 := ' ';
          FieldData15 := 'Bitte upgraden Sie';
          FieldData16 := 'zur PROFESSIONAL';
          FieldData17 := 'Version von Terminate';
          FieldData18 := 'mit vielen zus'#132'tzli-';
          FieldData19 := 'chen Funktionen...';
          FieldData20 := ' ';
          FieldData21 := 'Dr'#129'cken Sie R in';
          FieldData22 := 'diesem Menu f'#129'r';
          FieldData23 := 'Informationen zum';
          FieldData24 := 'leichten Upgrade';
          FieldData25 := ' ';
          FieldData26 := '     Bo Bendtsen';
          FieldData27 := '     SerWiz Comm ';
          FieldData28 := ' ';
          FieldData29 := ' ';
          FieldValue3 := 27;
        end
        else
        begin
          FieldData3 := ' Thank you for using';
          FieldData4 := ' ';
          FieldData5 := '      TERMINATE';
          FieldData6 := ' The Final Terminal';
          FieldData7 := ' ';
          FieldData8 := 'We hope you will find';
          FieldData9 := 'the system useful and';
          FieldData10 := 'continue to use it in';
          FieldData11 := 'the future...';
          FieldData12 := ' ';
          FieldData13 := 'Please upgrade to the';
          FieldData14 := 'PROFESSIONAL version';
          FieldData15 := 'of Terminate and';
          FieldData16 := 'enable the many extra';
          FieldData17 := 'features...';
          FieldData18 := ' ';
          FieldData19 := 'Press R in this menu';
          FieldData20 := 'to get information on';
          FieldData21 := 'how to upgrade easily';
          FieldData22 := ' ';
          FieldData23 := '     Bo Bendtsen';
          FieldData24 := '     SerWiz Comm ';
          FieldData25 := ' ';
          FieldData26 := ' ';
          FieldValue3 := 24;
        end;
      end;
    end
    else
    begin
      with PFields3(SetuArea11)^ do
      begin
        if PbSeArea53 = 49 then
        begin
          FieldData3 := 'Vielen Dank f'#129'r das Upgrade von';
        end
        else if PbSeArea53 = 45 then
        begin
          FieldData3 := 'Tak fordi du upgraderede til';
        end
        else
        begin
          FieldData3 := 'Thank you for upgrading to';
        end;
        FieldData4 := 'TERMINATE PROFESSIONAL';
        FieldData5 := 'The Final Terminal';
        FieldData6 := 'Bo Bendtsen';
        FieldData7 := 'SerWiz Comm ';
        FieldValue := 1;
        FieldValue2 := 0;
        FieldValue3 := 5;
      end;
    end;
  end;
  UpdateColoSele;
  InfoTextUpdateInfoText8(1);
  if SetuArea7 = 187 then
  begin
    WritArea38 := 15;
  end
  else
  begin
    WritArea38 := CentreCol;
  end;
  WriteMemory(WritArea38 - 13, 6, WritArea38 + 14, 22, CostArea20, CostArea21, 3, 1, HostArea15,
  ' Change configuration ');
  CostArea99 := CostArea21;
  TermKeysUpdateTermKeys16(2, 1, 'S', 'Screen and colors');
  TermKeysUpdateTermKeys16(2, 2, 'C', 'Communications setup');
  TermKeysUpdateTermKeys16(2, 3, 'G', 'General options');
  TermKeysUpdateTermKeys16(2, 4, 'T', 'Toggles');
  TermKeysUpdateTermKeys16(2, 5, 'M', 'Modem and dialing');
  TermKeysUpdateTermKeys16(2, 6, 'F', 'Filenames and paths');
  TermKeysUpdateTermKeys16(2, 7, 'P', 'Protocol options');
  TermKeysUpdateTermKeys16(2, 8, 'E', 'Emulation/keyboard setup');
  TermKeysUpdateTermKeys16(2, 9, 'H', 'Host settings');
  TermKeysUpdateTermKeys16(2, 10, 'L', 'Login strings/scripts');
  TermKeysUpdateTermKeys16(2, 11, 'U', 'Users/IEMSI/Security');
  TermKeysUpdateTermKeys16(2, 12, 'N', 'Point system');
  TermKeysUpdateTermKeys16(2, 13, 'A', 'Cost management');
  TermKeysUpdateTermKeys16(2, 14, 'X', 'Fax configuration');
  TermKeysUpdateTermKeys16(2, 15, 'R', 'Registration info');
  if Value3 <> 0 then
  begin
    SetupGenUpdateSetupGen18;
  end;
  Num := 0;
  repeat
    DosUti26UpdateDosUti2611('MAINCONF.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    LineTimeOpenLine(0);
    LogCArea2Text := 'SCGTMFPEHLUNAXR';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    ModeArea4 := 1;
    ModeArea40 := 79;
    if Value3 <> 0 then
    begin
      SetuArea12 := @SetupGenWriteWrite;
    end;
    Num := DosUti26ClearDosUti26(1, 15, PbSeArea402, CostArea23, 1, 0, 1);
    SetuArea12 := @GetDosUti26;
    if Num = 79 then
    begin
      ColoSeleUpdateColoSele30;
      Value4 := 1;
      SetupGenUpdateSetupGen15;
      ColoSeleUpdateColoSele31;
    end
    else if Num = 13 then
    begin
      ColoSeleUpdateColoSele30;
      Value4 := 1;
      case PbSeArea402 of
        1:
          begin
            HostCfgUpdateHostCfg(Value5, Byte(Arg5));
          end;
        2:
          begin
            TermCfgUpdateTermCfg2;
          end;
        3:
          begin
            SetupGenUpdateSetupGen13;
          end;
        4:
          begin
            SetupGenUpdateSetupGen15;
          end;
        5:
          begin
            ModemCfgUpdateModemCfg;
          end;
        6:
          begin
            SetupGenUpdateSetupGen17;
          end;
        7:
          begin
            ProtoCfgUpdateProtoCfg7;
          end;
        8:
          begin
            CostEditUpdateCostEdit6;
          end;
        9:
          begin
            CostEditUpdateCostEdit7;
          end;
        10:
          begin
            CostEditUpdateCostEdit8;
          end;
        11:
          begin
            CostEditUpdateCostEdit11;
          end;
        12:
          begin
            CostEditUpdateCostEdit13;
          end;
        13:
          begin
            HostCfgUpdateHostCfg2;
          end;
        14:
          begin
            PathPrinUpdatePathPrin2;
          end;
        15:
          begin
            FidoMailUpdateFidoMail11;
          end;
      end;
      ColoSeleUpdateColoSele31;
    end;
  until (Num = 27) or (FileArea47 <> 0);
  if (SetuArea51 <> 0) and (Value4 <> 0) then
  begin
    TermKeysSetWrite(0);
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele21;
  ColoSeleUpdateColoSele;
  if Value3 <> 0 then
  begin
    FreeMem(SetuArea11, 1272);                                        { Return the work area to the heap. }
  end;
end;

{$F+}
procedure SetupGenUpdateSetupGen19;
var
  Value: Byte;
begin
  if TermKeysGetTermKeys2(1) = 0 then
  begin
    Exit;
  end;
  LineTimeOpenLine(0);
  Value := 0;
  DosUArea16 := 1;
  while Value = 0 do
  begin
    WriteMemory(1, 1, ScreenCols, ScreenRows, 0, 0, 0, 0, 0, '');
    Value := 1;
    SetupGenUpdateTerminal(Value);
    ColoSeleUpdateColoSele28;
    if Value = 0 then
    begin
      TermKeysUpdateTermKeys12;
    end;
  end;
  DosUti28ReadTimeDosUti28(6);
end;

procedure LinkSetupGen; begin
ErrorAddr := @SetupGenUpdateSetupGen18;                               { Keep the procedure addresses together. }
ErrorAddr := @SetupGenUpdateTerminal;
end;
end.
