{ Log options. }
{$G+,A+}
unit LogCfg;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, TermScr, DosUti31, TermKeys, DosUti26, ColoSele,
  WritRese, DosUti27, StriMess, StriHelp, OpCrt;
type
  TFields = record x: array[1..57] of Byte; v: Longint end;
  TFields2 = record x: array[1..75] of Byte; v: Byte end;
  TFields3 = record x: array[1..74] of Byte; v: Byte end;
  TFields4 = record x: array[1..73] of Byte; v: Byte end;
  TFields5 = record x: array[1..105] of Byte; v: Byte end;
  TFields6 = record x: array[1..220] of Byte; v: Byte end;
  TFields7 = record x: array[1..188] of Byte; v: Byte end;
  TFields8 = record x: array[1..189] of Byte; v: Byte end;
  TFields9 = record x: array[1..219] of Byte; v: Byte end;
  TFields10 = record x: array[1..101] of Byte; v: Word end;
  TFields11 = record x: array[1..103] of Byte; v: Word end;
  TItems = array[0..16249] of Pointer;
  PWord = ^Word;
  TFields12 = record x: array[1..2] of Byte; v: Byte end;
  PFields = ^TFields12;
  TFields13 = record x: array[1..2] of Byte; v: TStr30 end;
  PFields2 = ^TFields13;
  TFields14 = record x: array[1..33] of Byte; v: TStr24 end;
  PFields3 = ^TFields14;
  TFields15 = record x: array[1..78] of Byte; v: TStr24 end;
  PFields4 = ^TFields15;
  TFields16 = record x: array[1..77] of Byte; v: Byte end;
  PFields5 = ^TFields16;
  TFields17 = record x: array[1..223] of Byte; v: Word end;
  PFields6 = ^TFields17;
  TFields18 = record x: array[1..227] of Byte; v: Word end;
  PFields7 = ^TFields18;
  TFields19 = record x: array[1..59] of Byte; v: Longint end;
  PFields8 = ^TFields19;
  TFields20 = record x: array[1..2] of Byte; v: String end;
  PFields9 = ^TFields20;
  TFields21 = record x: array[1..33] of Byte; v: String end;
  PFields10 = ^TFields21;
  TFields22 = record x: array[1..78] of Byte; v: String end;
  PFields11 = ^TFields22;
  TFields23 = record x: array[1..108] of Byte; v: TStr40 end;
  PFields12 = ^TFields23;
  TFields24 = record x: array[1..149] of Byte; v: TStr40 end;
  PFields13 = ^TFields24;
  TItem = record v: Byte; x: array[1..220] of Byte end;
  TItems2 = array[0..293] of TItem;
  TItem2 = record v: TStr50; x: array[1..170] of Byte end;
  TItems3 = array[0..293] of TItem2;
  TItem3 = record v: TStr24; x: array[1..196] of Byte end;
  TItems4 = array[0..293] of TItem3;
  TItem4 = record v: Boolean; x: array[1..220] of Byte end;
  TItems5 = array[0..293] of TItem4;
  TFields25 = record x: array[1..210] of Byte; v: TStr8 end;
  PFields14 = ^TFields25;
  TView = record case Byte of 0: (FieldData: TStr30);
    1: (Filler: array[1..31] of Byte; FieldData2: TStr24);
    2: (Filler2: array[1..57] of Byte; FieldCount: Longint);
    3: (Filler3: array[1..74] of Byte; FieldValue: Byte);
    4: (Filler4: array[1..75] of Byte; FieldValue2: Byte);
    5: (Filler5: array[1..76] of Byte; FieldData3: TStr24);
    6: (Filler6: array[1..105] of Byte; FieldValue3: Byte) end;
  TFields26 = record x: array[1..2] of Byte; v: TView end;
  PFields15 = ^TFields26;
  TView2 = record case Byte of 0: (FieldData: TStr30);
    1: (Filler: array[1..31] of Byte; FieldData2: TStr24);
    2: (Filler2: array[1..57] of Byte; FieldCount: Longint);
    3: (Filler3: array[1..76] of Byte; FieldData3: TStr24) end;
  TFields27 = record x: array[1..2] of Byte; v: TView2 end;
  PFields16 = ^TFields27;
  TItem5 = record v: Byte; x: array[1..1] of Byte end;
  TItems6 = array[0..32499] of TItem5;
  TItem6 = record v: Byte; x: array[1..51] of Byte end;
  TItems7 = array[0..1249] of TItem6;
  TItems8 = array[0..1249] of TStr51;
  TView3 = record case Byte of 0: (FieldData: TStr30);
    1: (Filler: array[1..31] of Byte; FieldData2: TStr24);
    2: (Filler2: array[1..57] of Byte; FieldValue4: Byte);
    3: (Filler3: array[1..57] of Byte; FieldCount: Longint);
    4: (Filler4: array[1..75] of Byte; FieldValue2: Byte);
    5: (Filler5: array[1..106] of Byte; FieldData4: TStr40);
    6: (Filler6: array[1..147] of Byte; FieldData5: TStr40) end;
  TFields28 = record x: array[1..2] of Byte; v: TView3 end;
  PFields17 = ^TFields28;
  TItem7 = record v: Word; x: array[1..219] of Byte end;
  TItems9 = array[0..293] of TItem7;
  TItems10 = array[0..293] of TStr220;
  TItem8 = record v: TByteArray8; x: array[1..213] of Byte end;
  TItems11 = array[0..293] of TItem8;
  TItems12 = array[0..16249] of Longint;
  TFields29 = record x: array[1..108] of Byte; v: String end;
  PFields18 = ^TFields29;
  TFields30 = record x: array[1..149] of Byte; v: String end;
  PFields19 = ^TFields30;
  TItems13 = array[0..64999] of Byte;
  TFields31 = record x: array[1..31] of Byte; v: String end;
  TFields32 = record x: array[1..21] of Byte; v: Longint end;
var
  LogCArea2Text: String absolute LogCArea2;
  LogCArea3Index: Integer absolute LogCArea3;
  WritArea128View: TByteArray6 absolute WritArea128;
  DownArea21Word: Word absolute DownArea21;
  WritArea38Index: Integer absolute WritArea38;
  SetuArea9Index: Integer absolute SetuArea9;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  SetuArea110Value: Byte absolute SetuArea110;
  LogCArea4View: TStr46 absolute LogCArea4;
  LogCArea4Value: Byte absolute LogCArea4;
  DownArea23Text: String absolute DownArea23;
  KeysArea15View: TStr8 absolute KeysArea15;
  ClosArea67View: TStr8 absolute ClosArea67;
  ClosArea68View: TStr8 absolute ClosArea68;
  LogCAreaValue: Byte absolute LogCArea;
  WritArea41Ptr: Pointer absolute WritArea41;
  ConfigCharsView: TSet32 absolute ConfigChars;
  WritArea38Value: Byte absolute WritArea38;
  WritArea96Word: Word absolute WritArea96;
  PbFiArea8View: TItems absolute PbFiArea8;
  CostArea46View2: TItems2 absolute CostArea46;
  CostArea46View4: TItems3 absolute CostArea46;
  CostArea47View2: TItems3 absolute CostArea47;
  CostArea48View3: TItems4 absolute CostArea48;
  CostArea54View2: TItems5 absolute CostArea54;
  PbSeArea349View2: TItems5 absolute PbSeArea349;
  CostArea55View2: TItems5 absolute CostArea55;
  CostArea56View2: TItems5 absolute CostArea56;
  CostArea57View2: TItems5 absolute CostArea57;
  PbSeArea350View2: TItems5 absolute PbSeArea350;
  CostArea58View2: TItems5 absolute CostArea58;
  CostArea59View2: TItems5 absolute CostArea59;
  LogCArea5View: TItems6 absolute LogCArea5;
  LogCArea6View: TItems6 absolute LogCArea6;
  CostArea70View3: TItems7 absolute CostArea70;
  CostArea72View: TItems8 absolute CostArea72;
  ModeArea71View3: TItems9 absolute ModeArea71;
  CostArea46View: TItems10 absolute CostArea46;
  CostArea48View: TItems10 absolute CostArea48;
  CostArea49View: TItems10 absolute CostArea49;
  ModeArea71View: TItems11 absolute ModeArea71;
  CostArea51View: TItems10 absolute CostArea51;
  BaudRatesView: TItems12 absolute BaudRates;
procedure ClearLogCfg(var Arg);
procedure LogCfgUpdateLogCfg;
implementation

{$F+}
procedure ClearLogCfg(var Arg);
begin
  FillChar(Byte(Arg), 247, 0);                                        { Initialise the work area. }
  TFields(Arg).v := ModeArea8;
  TFields2(Arg).v := 1;
  TFields3(Arg).v := 1;
  TFields4(Arg).v := 1;
  TFields5(Arg).v := DosUArea45;
  TFields6(Arg).v := InfoArea12;
  TFields7(Arg).v := 1;
  TFields8(Arg).v := 1;
  TFields9(Arg).v := 1;
  TFields10(Arg).v := 0;
  TFields11(Arg).v := 1440;
  TFields8(Arg).v := SetuArea82;
end;

{$F+}
procedure LogCfgUpdateLogCfg;
var
  Temp: TByteArray38;
  Value: Byte;
  Dispatch9: Byte;
  Dispatch37: TByteArray112;
  Value2: Byte;
  Temp2: TByteArray47;
  Value3: Byte;
  Value4: Byte;
  Value5: Byte;
  Temp3: TByteArray3;
  Temp4: TByteArray16;
  Value6: Byte;
  Value7: Byte;
  Value8: Byte;
  Value9: Byte;
  Value10: Byte;
  Value11: Byte;
  Value12: Byte;
  Temp5: TByteArray5;
  Value13: Byte;
  Temp6: TByteArray7;
  Value14: Byte;
  Value15: Byte;
  Temp7: TByteArray2;
  Temp8: TByteArray2;
  Value16: Byte;
  Value17: Byte;
  Value18: Byte;
  Value19: Byte;
  Value20: Byte;
  Value21: Byte;
  Value22: Byte;
  Value23: Byte;
  Temp9: TByteArray10;
  Value24: Byte;
  Value25: Byte;
  Temp10: TByteArray2;
  Value26: Byte;
  Value27: Byte;
  Value28: Byte;
  Value29: Byte;
  Temp11: TByteArray8;
  Value30: Byte;
  Value31: Byte;
  Temp12: TByteArray2;
  Temp13: TByteArray20;
  Value32: Byte;
  Value33: Byte;
  Temp14: TByteArray6;
  Num: Word;
  Value34: Byte absolute Temp14;
  Temp15: TItems13 absolute Temp14;
  vEAb: Byte absolute Temp5;
  Value35: Byte absolute Temp12;
  Value36: Byte absolute Temp9;
  vDEb: Byte absolute Temp4;
  Value37: Byte absolute Temp7;
  vCEb: Byte absolute Temp3;
  Value38: Byte absolute Temp8;
  {$F+}
  procedure ReadPhone;
  var
    Temp16: TByteArray1;
  begin
    LogCArea2Text := 'TELIX.FON';
    if (TermKeysGetTermKeys18(LogCArea2, ' Enter Telix phone directory filename ', 0) <> 0) and (TermScrGetTermScr(
  LogCArea2, 80, 1, 1) <> 0) then
    begin
      Assign(ImpoArea17, LogCArea2Text);                              { Associate the file with its DOS name. }
      Reset(ImpoArea17, 1);
      if IOResult = 0 then
      begin
        BlockRead(ImpoArea17, Value34, 64);
        Num := Value32 shl 8 + Value33;
        if Longint(Num)>500 - LogCArea3Index then
        begin
          Num := 500 - LogCArea3;
          TermKeysUpdateTermKeys8('Phonebook is full, not all will be imported', 1);
        end;
        for SetuArea9 := 1 to Num do
        begin
          Inc(LogCArea3);
          GetMem(PbFiArea8View[LogCArea3], 249);                      { Allocate the work area. }
          PWord(PbFiArea8View[LogCArea3])^ := 0;
          ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
          BlockRead(ImpoArea17, Value34, 86);
          if IOResult = 0 then
          begin
            WritArea38 := 0;
            LogCArea2 := 0;
            while (Temp15[WritArea38] <> 0) and (WritArea38 < 25) do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
              Inc(WritArea38);
            end;
            PFields2(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
            WritArea38 := 25;
            LogCArea2 := 0;
            while (Temp15[WritArea38] <> 0) and (WritArea38 < 42) do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
              Inc(WritArea38);
            end;
            PFields3(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
            WritArea38 := 72;
            LogCArea2 := 0;
            while (WritArea38 < 86) and (Temp15[WritArea38] <> 0) do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
              Inc(WritArea38);
            end;
            PFields4(PbFiArea8View[LogCArea3])^.v := StriMessGetStriMess17(LogCArea2Text);
            PFields5(PbFiArea8View[LogCArea3])^.v := Value14;
            if Value23 in [48..57] then
            begin
              ClosArea71 := Word(StriMessGetStriMess5(Chr(Value23)+Chr(Value22)));
              DownArea22 := Word(StriMessGetStriMess5(Chr(Value21)+Chr(Value20)));
              LogCArea22 := DownArea22;
              LogCArea21 := ClosArea71;
              WritArea128 := Word(StriMessGetStriMess5(Chr(Value19)+Chr(Value18)));
              if ClosArea71 > 90 then
              begin
                LogCArea22 := WritArea128;
                WritArea128 := Word(StriMessGetStriMess5(Chr(Value23)+Chr(Value22)));
                LogCArea21 := DownArea22;
              end
              else if ClosArea71 > 12 then
              begin
                LogCArea22 := ClosArea71;
                LogCArea21 := DownArea22;
              end
              else if DownArea22 > 12 then
              begin
                LogCArea22 := DownArea22;
                LogCArea21 := ClosArea71;
              end;
              PFields6(PbFiArea8View[LogCArea3])^.v := DosUti31GetDosUti314(WritArea128View);
              if PFields6(PbFiArea8View[LogCArea3])^.v >= KeysArea20 then
              begin
                PFields6(PbFiArea8View[LogCArea3])^.v := 0;
              end;
            end;
            PFields7(PbFiArea8View[LogCArea3])^.v := Value17 + Value16 shl 8;
            case Value27 of
              0:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 300;
                end;
              1:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 1200;
                end;
              2:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 2400;
                end;
              3:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 4800;
                end;
              4:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 9600;
                end;
              5:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 19200;
                end;
              6:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 38400;
                end;
              7:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 57600;
                end;
              8:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 115200;
                end;
            end;
          end;
        end;
        Close(ImpoArea17);                                            { Release the file handle. }
        KeysArea22 := IOResult;
        TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(Num)+' entries', 1);
        TermKeysUpdateTermKeys9('Remember Telix has a bug with the date-format', 40, 1);
      end
      else
      begin
        TermKeysUpdateTermKeys8('File not found', 1);
      end;
    end;
  end;

  {$F+}
  procedure SetPhone;
  var
    Temp16: TByteArray1;
  begin
    LogCArea2Text := 'QMODEM.FON';
    if (TermKeysGetTermKeys18(LogCArea2, ' Enter Qmodem 4.3x phone directory filename ', 0) <> 0) and (TermScrGetTermScr(
  LogCArea2, 80, 1, 1) <> 0)
then
    begin
      Assign(ImpoArea17, LogCArea2Text);                              { Associate the file with its DOS name. }
      Reset(ImpoArea17, 1);
      if IOResult = 0 then
      begin
        Num := 200;
        if Longint(Num)>500 - LogCArea3Index then
        begin
          Num := 500 - LogCArea3;
        end;
        DownArea21Word := 0;
        for SetuArea9 := 1 to Num do
        begin
          BlockRead(ImpoArea17, Value34, 118);                        { Read the next block. }
          if (Value34 <> 0) or (Value31 <> 0) then
          begin
            Inc(LogCArea3);
            GetMem(PbFiArea8View[LogCArea3], 249);
            PWord(PbFiArea8View[LogCArea3])^ := 0;
            ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
            Inc(DownArea21Word);
            for WritArea38 := 1 to Value34 do
            begin
              PFields2(PbFiArea8View[LogCArea3])^.v := PFields9(PbFiArea8View[LogCArea3])^.v+Chr(
Temp15[WritArea38]);
            end;
            for WritArea38 := 31 to Value31 + 30 do
            begin
              PFields3(PbFiArea8View[LogCArea3])^.v := PFields10(PbFiArea8View[LogCArea3])^.v+
Chr(Temp15[WritArea38]);
            end;
            for WritArea38 := 88 to Value10 + 87 do
            begin
              PFields4(PbFiArea8View[LogCArea3])^.v := PFields11(PbFiArea8View[LogCArea3])^.v+
Chr(Temp15[WritArea38]);
            end;
            PFields7(PbFiArea8View[LogCArea3])^.v := Value13 + vEAb shl 8;
            WritArea41 := Value4;
            WritArea41 := WritArea41 * 256;
            WritArea41 := Longint(Value3) * 65536 + WritArea41;
            PFields8(PbFiArea8View[LogCArea3])^.v := Value5 + WritArea41;
          end;
        end;
        Close(ImpoArea17);                                            { Release the file handle. }
        KeysArea22 := IOResult;
        TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(DownArea21Word)+' entries', 1);
      end
      else
      begin
        TermKeysUpdateTermKeys8('File not found', 1);
      end;
    end;
  end;

  {$F+}
  procedure LogCfgSetPhone;
  var
    Temp16: TByteArray1;
  begin
    LogCArea2Text := 'QMODEM.FON';
    if (TermKeysGetTermKeys18(LogCArea2, ' Enter Qmodem 5.0x phone directory filename ', 0) <> 0) and (TermScrGetTermScr(
  LogCArea2, 80, 1, 1) <> 0)
then
    begin
      Assign(ImpoArea17, LogCArea2Text);                              { Associate the file with its DOS name. }
      Reset(ImpoArea17, 1);
      if IOResult = 0 then
      begin
        Num := 200;
        if Longint(Num)>500 - LogCArea3Index then
        begin
          Num := 500 - LogCArea3;
        end;
        DownArea21Word := 0;
        for SetuArea9 := 1 to Num do
        begin
          BlockRead(ImpoArea17, Value34, 119);                        { Read the next block. }
          if (Value34 <> 0) or (Value35 <> 0) then
          begin
            Inc(LogCArea3);
            GetMem(PbFiArea8View[LogCArea3], 249);
            PWord(PbFiArea8View[LogCArea3])^ := 0;
            ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
            Inc(DownArea21Word);
            for WritArea38 := 1 to Value34 do
            begin
              PFields2(PbFiArea8View[LogCArea3])^.v := PFields9(PbFiArea8View[LogCArea3])^.v+Chr(
Temp15[WritArea38]);
            end;
            for WritArea38 := 29 to Value35 + 28 do
            begin
              PFields3(PbFiArea8View[LogCArea3])^.v := PFields10(PbFiArea8View[LogCArea3])^.v+
Chr(Temp15[WritArea38]);
            end;
            for WritArea38 := 49 to Value36 + 48 do
            begin
              PFields4(PbFiArea8View[LogCArea3])^.v := PFields11(PbFiArea8View[LogCArea3])^.v+
Chr(Temp15[WritArea38]);
            end;
            PFields7(PbFiArea8View[LogCArea3])^.v := Value6 + vDEb shl 8;
            WritArea41 := Value17;
            WritArea41 := WritArea41 * 256;
            WritArea41 := Longint(Value16) * 65536 + WritArea41;
            PFields8(PbFiArea8View[LogCArea3])^.v := Value18 + WritArea41;
          end;
        end;
        Close(ImpoArea17);                                            { Release the file handle. }
        KeysArea22 := IOResult;
        TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(DownArea21Word)+' entries', 1);
      end
      else
      begin
        TermKeysUpdateTermKeys8('File not found', 1);
      end;
    end;
  end;

  {$F+}
  procedure LogCfgSetPhone2;
  begin
    LogCArea2Text := 'QMPRO.FON';
    if (TermKeysGetTermKeys18(LogCArea2, ' Enter Qmodem Pro phone directory filename ', 0) <> 0) and (TermScrGetTermScr(
  LogCArea2, 80, 1, 1) <> 0)
then
    begin
      Assign(ImpoArea17, LogCArea2Text);                              { Associate the file with its DOS name. }
      Reset(ImpoArea17, 1);
      if IOResult = 0 then
      begin
        {$I+}Num := Word(FileSize(ImpoArea17) div 314);
        if Longint(Num)>500 - LogCArea3Index then
        begin
          Num := 500 - LogCArea3;
          TermKeysUpdateTermKeys8('Phonebook is full, not all will be imported', 1);
        end;
        DownArea21Word := 0;
        for SetuArea9 := 1 to Num do
        begin
          {$I-}BlockRead(ImpoArea17, Value34, 314);
          if SetuArea9 > 1 then
          begin
            Inc(LogCArea3);
            GetMem(PbFiArea8View[LogCArea3], 249);                    { Allocate the work area. }
            PWord(PbFiArea8View[LogCArea3])^ := 0;
            ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
            Inc(DownArea21Word);
            for WritArea38 := 1 to Value34 do
            begin
              PFields2(PbFiArea8View[LogCArea3])^.v := PFields9(PbFiArea8View[LogCArea3])^.v+Chr(
Temp15[WritArea38]);
            end;
            for WritArea38 := 29 to Value35 + 28 do
            begin
              PFields3(PbFiArea8View[LogCArea3])^.v := PFields10(PbFiArea8View[LogCArea3])^.v+
Chr(Temp15[WritArea38]);
            end;
            LogCArea2 := 0;
            for WritArea38 := 49 to Value36 + 48 do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
            end;
            LogCArea2Text := LogCArea2Text+' ';
            for WritArea38 := 69 to Value37 + 68 do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
            end;
            { Extract the required part of the string. }
            PFields12(PbFiArea8View[LogCArea3])^.v := Copy(LogCArea2Text, 1, 41);
            LogCArea2 := 0;
            for WritArea38 := 89 to Value9 + 88 do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
            end;
            LogCArea2Text := LogCArea2Text+' ';
            for WritArea38 := 109 to vCEb + 108 do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
            end;
            { Extract the required part of the string. }
            PFields13(PbFiArea8View[LogCArea3])^.v := Copy(LogCArea2Text, 1, 41);
            for WritArea38 := 162 to Value2 + 161 do
            begin
              PFields4(PbFiArea8View[LogCArea3])^.v := PFields11(PbFiArea8View[LogCArea3])^.v+
Chr(Temp15[WritArea38]);
            end;
            PFields7(PbFiArea8View[LogCArea3])^.v := Value shl 8 + Dispatch9;
          end;
        end;
        Close(ImpoArea17);
        KeysArea22 := IOResult;                                       { Check the file operation. }
        TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(DownArea21Word)+' entries', 1);
      end
      else
      begin
        TermKeysUpdateTermKeys8('File not found', 1);
      end;
    end;
  end;

  {$F+}
  procedure LogCfgSetPhone3;
  begin
    LogCArea2Text := 'TM.FON';
    if (TermKeysGetTermKeys18(LogCArea2, ' Enter Telemate phone directory filename ', 0) <> 0) and (TermScrGetTermScr(
  LogCArea2, 80, 1, 1) <> 0) then
    begin
      Assign(ImpoArea17, LogCArea2Text);                              { Associate the file with its DOS name. }
      Reset(ImpoArea17, 1);
      if IOResult = 0 then
      begin
        {$I+}Num := Word(FileSize(ImpoArea17) div 131);
        if Longint(Num)>500 - LogCArea3Index then
        begin
          Num := 500 - LogCArea3;
          TermKeysUpdateTermKeys8('Phonebook is full, not all will be imported', 1);
        end;
        DownArea21Word := 0;
        for SetuArea9 := 1 to Num do
        begin
          {$I-}BlockRead(ImpoArea17, Value34, 131);
          LogCArea2 := 0;
          for WritArea38Index := 0 to 29 do
          begin
            LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
          end;
          LogCArea2Text := StriMessGetStriMess17(LogCArea2Text);
          if LogCArea2Text<>'-' then
          begin
            Inc(LogCArea3);
            GetMem(PbFiArea8View[LogCArea3], 249);                    { Allocate the work area. }
            PWord(PbFiArea8View[LogCArea3])^ := 0;
            ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
            Inc(DownArea21Word);
            PFields2(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
            LogCArea2 := 0;
            for WritArea38Index := 30 to 44 do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
            end;
            LogCArea2Text := StriMessGetStriMess17(LogCArea2Text);
            PFields4(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
            LogCArea2 := 0;
            for WritArea38Index := 64 to 83 do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
            end;
            LogCArea2Text := StriMessGetStriMess17(LogCArea2Text);
            PFields3(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
            PFields8(PbFiArea8View[LogCArea3])^.v := StriMessGetStriMess5(Chr(Value12)+Chr(Value11)+Chr(Value10)+Chr(
  Value9)+Chr(
Value8)+Chr(Value7));
            if PFields8(PbFiArea8View[LogCArea3])^.v=0 then
            begin
              PFields8(PbFiArea8View[LogCArea3])^.v := ModeArea8;
            end;
          end;
        end;
        Close(ImpoArea17);                                            { Release the file handle. }
        KeysArea22 := IOResult;
        TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(DownArea21Word)+' entries', 1);
      end
      else
      begin
        TermKeysUpdateTermKeys8('File not found', 1);
      end;
    end;
  end;

  {$F+}
  procedure LogCfgSetUser;
  begin
    LogCArea2Text := 'TERMPROF.FD';
    if (TermKeysGetTermKeys18(LogCArea2, ' Enter Frontdoor user-profile filename ', 0) <> 0) and (TermScrGetTermScr(
  LogCArea2, 80, 1, 1) <> 0) then
    begin
      Assign(ImpoArea17, LogCArea2Text);                              { Associate the file with its DOS name. }
      Reset(ImpoArea17, 1);
      if IOResult = 0 then
      begin
        DownArea21Word := 11;
        while (CostArea46View2[DownArea21Word - 1].v = 0) and (DownArea21Word > 2) do
        begin
          Dec(DownArea21Word);
        end;
        {$I+}Num := Word(DownArea21Word + FileSize(ImpoArea17) div 94 - 1);
        if Num > 10 then
        begin
          Num := 10;
          TermKeysUpdateTermKeys8('Not all profiles will be imported', 1);
        end;
        for SetuArea9 := DownArea21Word to Num do
        begin
          {$I-}BlockRead(ImpoArea17, Value34, 94);
          LogCArea2 := 0;
          for WritArea38Index := 0 to 28 do
          begin
            LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
          end;
          LogCArea2Text := StriMessGetStriMess12(LogCArea2Text, [0]);
          CostArea46View4[SetuArea9].v := LogCArea2Text;
          LogCArea2 := 0;
          for WritArea38Index := 30 to 48 do
          begin
            LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
          end;
          LogCArea2Text := StriMessGetStriMess12(LogCArea2Text, [0]);
          CostArea47View2[SetuArea9].v := LogCArea2Text;
          LogCArea2 := 0;
          for WritArea38Index := 50 to 68 do
          begin
            LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
          end;
          LogCArea2Text := StriMessGetStriMess12(LogCArea2Text, [0]);
          CostArea48View3[SetuArea9].v := LogCArea2Text;
          CostArea54View2[SetuArea9].v := Value15 and 1 = 1;
          PbSeArea349View2[SetuArea9].v := Value15 and 2 = 2;
          CostArea55View2[SetuArea9].v := Value15 and 4 = 4;
          CostArea56View2[SetuArea9].v := Value15 and 8 = 8;
          CostArea57View2[SetuArea9].v := Value15 and 16 = 16;
          PbSeArea350View2[SetuArea9].v := Value15 and 32 = 32;
          CostArea58View2[SetuArea9].v := Value15 and 64 = 64;
          CostArea59View2[SetuArea9].v := Value15 and 128 = 128;
        end;
        Close(ImpoArea17);                                            { Release the file handle. }
        KeysArea22 := IOResult;
        TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(Num - DownArea21Word + 1)+' user-profiles', 1);
      end
      else
      begin
        TermKeysUpdateTermKeys8('File not found', 1);
      end;
    end;
  end;

  {$F+}
  procedure LogCfgSetPhone4;
  var
    Temp16: Byte;
    Num2: Byte;
    Temp17: TByteArray1;
  begin
    LogCArea2Text := 'TERMPHON.FD';
    if (TermKeysGetTermKeys18(LogCArea2, ' Enter Frontdoor phone directory filename ', 0) <> 0) and (TermScrGetTermScr(
  LogCArea2, 80, 1, 1) <> 0)
then
    begin
      if DialogsGetDialogs11('Version 2.11 or higher ?', 0, 1) <> 0 then
      begin
        Temp16 := 2;
      end
      else
      begin
        Temp16 := 1;
      end;
      if Temp16 = 1 then
      begin
        Num2 := 90;
      end
      else
      begin
        Num2 := 107;
      end;
      Assign(ImpoArea17, LogCArea2Text);                              { Associate the file with its DOS name. }
      Reset(ImpoArea17, 1);
      if IOResult = 0 then
      begin
        {$I+}Num := Word(FileSize(ImpoArea17) div Num2);
        if Longint(Num)>500 - LogCArea3Index then
        begin
          Num := 500 - LogCArea3;
          TermKeysUpdateTermKeys8('Phonebook is full, not all will be imported', 1);
        end;
        DownArea21Word := 0;
        for SetuArea9 := 1 to Num do
        begin
          {$I-}BlockRead(ImpoArea17, Value34, Num2);
          Inc(LogCArea3);
          GetMem(PbFiArea8View[LogCArea3], 249);                      { Allocate the work area. }
          PWord(PbFiArea8View[LogCArea3])^ := 0;
          ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
          Inc(DownArea21Word);
          LogCArea2 := 0;
          for WritArea38 := 1 to Value34 + 0 do
          begin
            LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
          end;
          PFields2(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
          LogCArea2 := 0;
          for WritArea38 := 32 to Value30 + 31 do
          begin
            LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
          end;
          { Extract the required part of the string. }
          PFields3(PbFiArea8View[LogCArea3])^.v := Copy(LogCArea2Text, 1, 24);
          if Temp16 = 2 then
          begin
            LogCArea2 := 0;
            for WritArea38 := 67 to Value38 + 66 do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
            end;
            PFields4(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
          end;
        end;
        Close(ImpoArea17);                                            { Release the file handle. }
        KeysArea22 := IOResult;
        TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(DownArea21Word)+' entries', 1);
      end
      else
      begin
        TermKeysUpdateTermKeys8('File not found', 1);
      end;
    end;
  end;

  {$F+}
  procedure LogCfgReadPhone;
  var
    Temp16: TByteArray1;
  begin
    LogCArea2Text := 'PROCOMM.DIR';
    if (TermKeysGetTermKeys18(LogCArea2, ' Enter Procomm phone directory filename ', 0) <> 0) and (TermScrGetTermScr(
  LogCArea2, 80, 1, 1) <> 0) then
    begin
      Assign(ImpoArea17, LogCArea2Text);                              { Associate the file with its DOS name. }
      Reset(ImpoArea17, 1);
      if IOResult = 0 then
      begin
        BlockRead(ImpoArea17, Value34, 150);
        Num := 100;
        if Longint(Num)>500 - LogCArea3Index then
        begin
          Num := 500 - LogCArea3;
        end;
        DownArea21Word := 0;
        for SetuArea9 := 1 to Num do
        begin
          BlockRead(ImpoArea17, Value34, 60);                         { Read the next block. }
          if Value34 <> 46 then
          begin
            Inc(LogCArea3);
            GetMem(PbFiArea8View[LogCArea3], 249);
            PWord(PbFiArea8View[LogCArea3])^ := 0;
            ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
            Inc(DownArea21Word);
            WritArea38 := 0;
            LogCArea2 := 0;
            while (Temp15[WritArea38] <> 0) and (WritArea38 < 24) do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
              Inc(WritArea38);
            end;
            PFields2(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
            WritArea38 := 25;
            LogCArea2 := 0;
            while (Temp15[WritArea38] <> 0) and (WritArea38 < 39) do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
              Inc(WritArea38);
            end;
            PFields3(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
            PFields8(PbFiArea8View[LogCArea3])^.v := StriMessGetStriMess5(Chr(Value29)+Chr(Value28)+Chr(Value27)+Chr(
  Value26));
          end;
        end;
        Close(ImpoArea17);                                            { Release the file handle. }
        KeysArea22 := IOResult;
        TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(DownArea21Word)+' entries', 1);
      end
      else
      begin
        TermKeysUpdateTermKeys8('File not found', 1);
      end;
    end;
  end;

  {$F+}
  procedure LogCfgReadPhone2;
  begin
    LogCArea2Text := 'PCPLUS.DIR';
    if (TermKeysGetTermKeys18(LogCArea2, ' Enter PCPLUS phone directory filename ', 0) <> 0) and (TermScrGetTermScr(
  LogCArea2, 80, 1, 1) <> 0) then
    begin
      Assign(ImpoArea17, LogCArea2Text);                              { Associate the file with its DOS name. }
      Reset(ImpoArea17, 1);
      if IOResult = 0 then
      begin
        BlockRead(ImpoArea17, Value34, 250);
        Num := 200;
        if Longint(Num)>500 - LogCArea3Index then
        begin
          Num := 500 - LogCArea3;
          TermKeysUpdateTermKeys8('Phonebook is full, not all will be imported', 1);
        end;
        DownArea21Word := 0;
        for SetuArea9 := 1 to Num do
        begin
          BlockRead(ImpoArea17, Value34, 74);                         { Read the next block. }
          WritArea38 := 0;
          LogCArea2 := 0;
          while (Temp15[WritArea38] <> 0) and (WritArea38 < 24) do
          begin
            LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
            Inc(WritArea38);
          end;
          LogCArea2Text := StriMessGetStriMess17(LogCArea2Text);
          if LogCArea2 <> 0 then
          begin
            Inc(DownArea21Word);
            Inc(LogCArea3);
            GetMem(PbFiArea8View[LogCArea3], 249);                    { Allocate the work area. }
            PWord(PbFiArea8View[LogCArea3])^ := 0;
            ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
            PFields2(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
            WritArea38 := 25;
            LogCArea2 := 0;
            while (Temp15[WritArea38] <> 0) and (WritArea38 < 45) do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
              Inc(WritArea38);
            end;
            PFields3(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
            PFields8(PbFiArea8View[LogCArea3])^.v := Value25 + Value24 shl 8;
          end;
        end;
        Close(ImpoArea17);                                            { Release the file handle. }
        KeysArea22 := IOResult;
        TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(DownArea21Word)+' entries', 1);
      end
      else
      begin
        TermKeysUpdateTermKeys8('File not found', 1);
      end;
    end;
  end;

  {$F+}
  procedure LogCfgReadPhone3;
  var
    Temp16: TByteArray1;
  begin
    LogCArea2Text := 'PCPLUS.DIR';
    if (TermKeysGetTermKeys18(LogCArea2, ' Enter PCPLUS 2.0x phone directory filename ', 0) <> 0) and (TermScrGetTermScr(
  LogCArea2, 80, 1, 1) <> 0)
then
    begin
      Assign(ImpoArea17, LogCArea2Text);                              { Associate the file with its DOS name. }
      Reset(ImpoArea17, 1);
      if IOResult = 0 then
      begin
        BlockRead(ImpoArea17, Value34, 250);
        Num := 200;
        if Longint(Num)>500 - LogCArea3Index then
        begin
          Num := 500 - LogCArea3;
          TermKeysUpdateTermKeys8('Phonebook is full, not all will be imported', 1);
        end;
        DownArea21Word := 0;
        for SetuArea9 := 1 to Num do
        begin
          BlockRead(ImpoArea17, Value34, 114);                        { Read the next block. }
          WritArea38 := 0;
          LogCArea2 := 0;
          while (Temp15[WritArea38] <> 0) and (WritArea38 < 24) do
          begin
            LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
            Inc(WritArea38);
          end;
          LogCArea2Text := StriMessGetStriMess17(LogCArea2Text);
          if LogCArea2 <> 0 then
          begin
            Inc(DownArea21Word);
            Inc(LogCArea3);
            GetMem(PbFiArea8View[LogCArea3], 249);                    { Allocate the work area. }
            PWord(PbFiArea8View[LogCArea3])^ := 0;
            ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
            PFields2(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
            WritArea38 := 25;
            LogCArea2 := 0;
            while (Temp15[WritArea38] <> 0) and (WritArea38 < 45) do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
              Inc(WritArea38);
            end;
            PFields3(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
            WritArea38 := 75;
            LogCArea2 := 0;
            while (Temp15[WritArea38] <> 0) and (WritArea38 < 85) do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
              Inc(WritArea38);
            end;
            PFields4(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
            WritArea38 := 105;
            LogCArea2 := 0;
            while (Temp15[WritArea38] <> 0) and (WritArea38 < 113) do
            begin
              LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
              Inc(WritArea38);
            end;
            PFields14(PbFiArea8View[LogCArea3])^.v := LogCArea2Text;
            case Value25 of
              0:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 300;
                end;
              1:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 1200;
                end;
              2:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 2400;
                end;
              3:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 4800;
                end;
              4:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 9600;
                end;
              5:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 19200;
                end;
              6:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 38400;
                end;
              7:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 57600;
                end;
              8:
                begin
                  PFields8(PbFiArea8View[LogCArea3])^.v := 115200;
                end;
            end;
          end;
        end;
        Close(ImpoArea17);                                            { Release the file handle. }
        KeysArea22 := IOResult;
        TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(DownArea21Word)+' entries', 1);
        TermKeysUpdateTermKeys9('Remember your notes from PCPLUS could be copied to phone directory', 40, 1);
      end
      else
      begin
        TermKeysUpdateTermKeys8('File not found', 1);
      end;
    end;
  end;

  {$F+}
  procedure LogCfgSetPhone5;
  var
    Temp18: TByteArray50;
    Temp19: TByteArray2;
    Value39: Byte;
    Value40: Byte;
    Temp20: TStr27;
    Temp21: TStr51;
    Temp22: TFile;
    Temp23: TByteArray1;
    Temp24: TFileB absolute Temp22;
    Value41: Byte absolute Temp21;
    Temp25: TFields31 absolute Temp21;
    Temp26: TFields32 absolute Temp20;
    Value42: Byte absolute Temp18;
  begin
    LogCArea2Text := 'PHONE.CPF';
    if (TermKeysGetTermKeys18(LogCArea2, ' Enter Communiqu'#130' 2.00 phone directory filename ', 0) <> 0) and (
  TermScrGetTermScr(LogCArea2, 80, 1,
1) <> 0) then
    begin
      Assign(Temp22, LogCArea2Text);                                  { Associate the file with its DOS name. }
      Reset(Temp22, 134);
      if IOResult = 0 then
      begin
        DownArea21Word := 0;
        {$I+}while (Byte(Eof(Temp22)) = 0) and (LogCArea3Index < 500) do
        begin
          {$I-}Read(Temp24, Value41);
          KeysArea22 := IOResult;
          if Value41 <> 0 then
          begin
            Inc(DownArea21Word);
            Inc(LogCArea3);
            GetMem(PbFiArea8View[LogCArea3], 249);                    { Allocate the work area. }
            PWord(PbFiArea8View[LogCArea3])^ := 0;
            ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
            with PFields15(PbFiArea8View[LogCArea3])^.v do
            begin
              FieldData := Temp21;
              FieldData2 := Temp25.v;
              FieldData3 := Temp20;
              FieldCount := Temp26.v;
              FieldValue := Value40;
              FieldValue2 := Value39;
              FieldValue3 := Value42 + 1;
            end;
          end;
        end;
        Close(Temp22);                                                { Release the file handle. }
        KeysArea22 := IOResult;
        TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(DownArea21Word)+' entries', 1);
      end
      else
      begin
        TermKeysUpdateTermKeys8('File not found', 1);
      end;
    end;
  end;

  {$F+}
  procedure LogCfgSetPhone6;
  var
    Num2: Word;
    Temp17: TByteArray1;
  begin
    LogCArea2Text := 'RC.DBF';
    if (TermKeysGetTermKeys18(LogCArea2, ' Enter RenCom Pro 2.00 phone directory filename ', 0) <> 0) and (
  TermScrGetTermScr(LogCArea2, 80, 1, 1) <>
0) then
    begin
      DownArea21Word := 0;
      Assign(ImpoArea17, LogCArea2Text);                              { Associate the file with its DOS name. }
      Reset(ImpoArea17, 1);
      Seek(ImpoArea17, 674);
      Num2 := 1;
      while (Num2 <> 0) and (LogCArea3Index < 500) do
      begin
        BlockRead(ImpoArea17, Value34, 155, Num2);
        if Num2 <> 0 then
        begin
          WritArea38 := 0;
          LogCArea2 := 0;
          while WritArea38 < 24 do
          begin
            LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38]);
            Inc(WritArea38);
          end;
          LogCArea2Text := StriMessGetStriMess17(LogCArea2Text);
          if LogCArea2 <> 0 then
          begin
            Inc(DownArea21Word);
            Inc(LogCArea3);
            GetMem(PbFiArea8View[LogCArea3], 249);                    { Allocate the work area. }
            PWord(PbFiArea8View[LogCArea3])^ := 0;
            ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
            with PFields16(PbFiArea8View[LogCArea3])^.v do
            begin
              FieldData := LogCArea2Text;
              WritArea38 := 0;
              LogCArea2 := 0;
              while WritArea38 < 20 do
              begin
                LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38 + 25]);
                Inc(WritArea38);
              end;
              FieldData2 := StriMessGetStriMess17(LogCArea2Text);
              WritArea38 := 0;
              LogCArea2 := 0;
              while WritArea38 < 6 do
              begin
                LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38 + 44]);
                Inc(WritArea38);
              end;
              FieldCount := StriMessGetStriMess5(LogCArea2Text);
              WritArea38 := 0;
              LogCArea2 := 0;
              while WritArea38 < 20 do
              begin
                LogCArea2Text := LogCArea2Text+Chr(Temp15[WritArea38 + 99]);
                Inc(WritArea38);
              end;
              FieldData3 := StriMessGetStriMess17(LogCArea2Text);
            end;
          end;
        end;
      end;
      Close(ImpoArea17);                                              { Release the file handle. }
      TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(DownArea21Word)+' entries', 1);
    end;
  end;

  {$F+}
  procedure LogCfgSetStart;
  begin
    WriteMemory(CentreCol - 36, 7, CentreCol + 36, 19, CostArea20, CostArea21, 3, 1, HostArea15,
  ' Import from definable BBSlist ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele14(0, 9, #195+ClearStriMess(196, 71)+#180);
    ColoSeleUpdateColoSele11(22, 1, 22, 8, 179);
    ColoSeleUpdateColoSele8(22, 0, 209);
    ColoSeleUpdateColoSele8(22, 9, 193);
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(2, 1, 'Start converting');
    ColoSeleUpdateColoSele14(2, 2, 'Filename');
    ColoSeleUpdateColoSele14(2, 3, 'Name     start/stop');
    ColoSeleUpdateColoSele14(2, 4, 'Number   start/stop');
    ColoSeleUpdateColoSele14(2, 5, 'Baud     start/stop');
    ColoSeleUpdateColoSele14(2, 6, 'Comment1 start/stop');
    ColoSeleUpdateColoSele14(2, 7, 'Comment2 start/stop');
    ColoSeleUpdateColoSele14(2, 8, 'Password start/stop');
    ColoSeleUpdateColoSele14(2, 10, 'If start or stop is 0 field will be skipped');
    ColoSeleUpdateColoSele14(2, 11, 'A line starts at 1 and ends at 255, both positions will be included');
    ProtArea3 := 1;
    ColoSeleUpdateColoSele16(24, 2, CostArea22, LogCArea4);
    repeat
      CostArea99 := CostArea22;
      for SetuArea9Index := 1 to 6 do
      begin
        ColoSeleUpdateColoSele14(26, SetuArea9 + 2, StriMessGetStriMess(LogCArea5View[SetuArea9].v, 3));
        ColoSeleUpdateColoSele14(34, SetuArea9 + 2, StriMessGetStriMess(LogCArea6View[SetuArea9].v, 3));
      end;
      DosUti26UpdateDosUti2611('PHONEBOO.HLP', '^hBBSlist^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 8, ProtArea3, CostArea23, 1, 21, 0);
      if LastKey <> 27 then
      begin
        case ProtArea3 of
          1:
            begin
              WritArea38 := 0;
              Assign(LogCArea20, LogCArea4);
              {$I+}SetTextBuf(LogCArea20, SetuArea110Value, 4096);
              {$I-}Reset(LogCArea20);
              if IOResult = 0 then                                    { Check the file operation. }
              begin
                {$I+}while (Byte(Eof(LogCArea20)) = 0) and (LogCArea3Index < 500) and (MaxAvail>8192) do
                begin
                  ReadLn(LogCArea20, LogCArea2Text);
                  if LogCArea2 <> 0 then
                  begin
                    Inc(WritArea38);
                    Inc(LogCArea3);
                    GetMem(PbFiArea8View[LogCArea3], 249);
                    PWord(PbFiArea8View[LogCArea3])^ := 0;
                    ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
                    if (LogCArea7 <> 0) and (LogCArea7 <> 0) then
                    begin
                      { Extract the required part of the string. }
                      PFields2(PbFiArea8View[LogCArea3])^.v := StriMessGetStriMess17(Copy(LogCArea2Text, LogCArea7,
  LogCArea8 - LogCArea7 +
 1));
                    end;
                    if (LogCArea9 <> 0) and (LogCArea9 <> 0) then
                    begin
                      PFields3(PbFiArea8View[LogCArea3])^.v := StriMessGetStriMess17(Copy(LogCArea2Text, LogCArea9,
  LogCArea10 - LogCArea9
+ 1));
                    end;
                    if (LogCArea13 <> 0) and (LogCArea13 <> 0) then
                    begin
                      { Extract the required part of the string. }
                      PFields12(PbFiArea8View[LogCArea3])^.v := StriMessGetStriMess17(Copy(LogCArea2Text, LogCArea13,
  LogCArea14 -
LogCArea13 + 1));
                    end;
                    if (LogCArea15 <> 0) and (LogCArea15 <> 0) then
                    begin
                      PFields13(PbFiArea8View[LogCArea3])^.v := StriMessGetStriMess17(Copy(LogCArea2Text, LogCArea15,
  LogCArea16 -
LogCArea15 + 1));
                    end;
                    if (LogCArea17 <> 0) and (LogCArea17 <> 0) then
                    begin
                      { Extract the required part of the string. }
                      PFields4(PbFiArea8View[LogCArea3])^.v := StriMessGetStriMess17(Copy(LogCArea2Text, LogCArea17,
  LogCArea18 - LogCArea17
+ 1));
                    end;
                    if (LogCArea11 <> 0) and (LogCArea11 <> 0) then
                    begin
                      LogCArea2Text := Copy(LogCArea2Text, LogCArea11, LogCArea12 - LogCArea11 + 1);
                      if Pos('12', LogCArea2Text) <> 0 then
                      begin
                        PFields8(PbFiArea8View[LogCArea3])^.v := 1200;
                      end
                      else if Pos('24', LogCArea2Text) <> 0 then
                      begin
                        PFields8(PbFiArea8View[LogCArea3])^.v := 2400;
                      end
                      else if Pos('48', LogCArea2Text) <> 0 then
                      begin
                        PFields8(PbFiArea8View[LogCArea3])^.v := 4800;
                      end
                      else if Pos('96', LogCArea2Text) <> 0 then
                      begin
                        PFields8(PbFiArea8View[LogCArea3])^.v := 9600;
                      end
                      else if Pos('14', LogCArea2Text) <> 0 then
                      begin
                        PFields8(PbFiArea8View[LogCArea3])^.v := 14400;
                      end
                      else if Pos('16', LogCArea2Text) <> 0 then
                      begin
                        PFields8(PbFiArea8View[LogCArea3])^.v := 16800;
                      end
                      else if Pos('19', LogCArea2Text) <> 0 then
                      begin
                        PFields8(PbFiArea8View[LogCArea3])^.v := 19200;
                      end
                      else if Pos('21', LogCArea2Text) <> 0 then
                      begin
                        PFields8(PbFiArea8View[LogCArea3])^.v := 21600;
                      end
                      else if Pos('28', LogCArea2Text) <> 0 then
                      begin
                        PFields8(PbFiArea8View[LogCArea3])^.v := 28800;
                      end
                      else if Pos('38', LogCArea2Text) <> 0 then
                      begin
                        PFields8(PbFiArea8View[LogCArea3])^.v := 38400;
                      end
                      else if Pos('64', LogCArea2Text) <> 0 then
                      begin
                        PFields8(PbFiArea8View[LogCArea3])^.v := 64000;
                      end;
                      if PFields8(PbFiArea8View[LogCArea3])^.v=0 then
                      begin
                        PFields8(PbFiArea8View[LogCArea3])^.v := ModeArea8;
                      end;
                    end;
                  end;
                end;
                {$I-}Close(LogCArea20);
                KeysArea22 := IOResult;                               { Check the file operation. }
                if LogCArea3Index >= 500 then
                begin
                  TermKeysUpdateTermKeys8('Phonebook is full, not all imported', 1);
                end
                else
                begin
                  TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(WritArea38)+' entries', 1);
                end;
                LastKey := 27;
              end
              else
              begin
                TermKeysUpdateTermKeys8('File not found', 1);
                LastKey := 0;                                         { Check the keyboard input. }
              end;
            end;
          2:
            begin
              CostArea := 1;
              SetuArea9 := WritReseGetWritRese2(24, 2, 46, LogCArea4View);
              CostArea := 0;
              if TermScrGetTermScr(LogCArea4Value, 46, 1, 1) <> 0 then
              begin
              end;
              ColoSeleUpdateColoSele14(24, 2, StriMessClearStriMess(LogCArea4, 46));
            end;
          3..8:
            begin
              SetuArea9 := DosUti26GetDosUti2612(26, ProtArea3, CostArea22, SetuArea17, 3, 255, LogCArea5View[ProtArea3 -
  2].v);
              SetuArea9 := DosUti26GetDosUti2612(34, ProtArea3, CostArea22, SetuArea17, 3, 255, LogCArea6View[ProtArea3 -
  2].v);
              for SetuArea9Index := 1 to 5 do
              begin
                if LogCArea5View[SetuArea9].v > LogCArea6View[SetuArea9].v then
                begin
                  LogCArea6View[SetuArea9].v := LogCArea5View[SetuArea9].v;
                end;
              end;
              if LogCArea8 - LogCArea7 > 29 then
              begin
                LogCArea8 := LogCArea7 + 31 - 2;
              end;
              if LogCArea10 - LogCArea9 > 23 then
              begin
                LogCArea10 := LogCArea9 + 25 - 2;
              end;
              if LogCArea12 - LogCArea11 > 11 then
              begin
                LogCArea12 := LogCArea11 + 10;
              end;
              if LogCArea14 - LogCArea13 > 39 then
              begin
                LogCArea14 := LogCArea13 + 41 - 2;
              end;
              if LogCArea16 - LogCArea15 > 39 then
              begin
                LogCArea16 := LogCArea15 + 41 - 2;
              end;
            end;
        end;
        if ProtArea3 <> 1 then
        begin
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      end;
    until LastKey = 27;
    ColoSeleUpdateColoSele28;
  end;

  {$F+}
  procedure UpdateLogCfg;
  var
    Temp16: Byte;
    Temp20: TStr80;
    Temp27: TStr25;
    Value43: Byte absolute Temp27;
  begin
    if LogCArea3 <> 500 then
    begin
      Inc(LogCArea3);
      GetMem(PbFiArea8View[LogCArea3], 249);                          { Allocate the work area. }
      PWord(PbFiArea8View[LogCArea3])^ := 0;
      ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
      with PFields17(PbFiArea8View[LogCArea3])^.v do
      begin
        FieldData := Copy(StriMessGetStriMess13(StriMessGetStriMess31(LogCArea2Text, 3), [95], 32), 1, 30);
        Temp20 := Copy(StriMessGetStriMess13(StriMessGetStriMess31(LogCArea2Text, 6), [95], 32), 1, 25);
        if TermKeysGetTermKeys7(Temp20, Temp16) <> 0 then
        begin
          Delete(Temp20, 1, CostArea70View3[Temp16].v);
          Temp20 := CostArea72View[Temp16]+Temp20;
        end
        else
        begin
          FieldValue2 := 4;
        end;
        FieldData2 := Copy(Temp20, 1, 25);                            { Extract the required part of the string. }
        FieldCount := StriMessGetStriMess5(StriMessGetStriMess31(LogCArea2Text, 7));
        ModemEdUpdateModemEd10(WritArea46, FieldValue4);
        Temp27 := KeysArea15+':'+ClosArea67+'/'+ClosArea68;
        if ClosArea69<>'0' then
        begin
          Temp27 := Temp27+'.'+ClosArea69;
        end;
        Temp27 := StriMessClearStriMess(Temp27, 16);
        if Value43 > 16 then
        begin
          Temp27 := Copy(Temp27, Value43 - 15, 10);                   { Extract the required part of the string. }
        end;
        DownArea23Text := Temp27+StriMessGetStriMess13(StriMessGetStriMess31(LogCArea2Text, 5), [95], 32);
        FieldData4 := StriMessGetStriMess17(Copy(DownArea23Text, 1, 41));
        DownArea23Text := StriMessGetStriMess13(StriMessGetStriMess31(LogCArea2Text, 4), [95], 32)+', '+
  StriMessGetStriMess31(LogCArea2Text, 8)+' '+StriMessGetStriMess31(LogCArea2Text, 9)+
' '+StriMessGetStriMess31(LogCArea2Text, 10)+' '+StriMessGetStriMess31(LogCArea2Text, 11)+' '+StriMessGetStriMess31(
  LogCArea2Text, 12);
        FieldData5 := StriMessGetStriMess17(Copy(DownArea23Text, 1, 41));
      end;
    end;
  end;

  {$F+}
  procedure OpenAbort;
  var
    Temp16: Boolean;
    Num2: TByteArray1;
    Value44: Byte absolute Temp16;
  begin
    WritArea38 := DialogsGetDialogs13('Skip mailonly systems ?', 'Yes', 'No', 'Abort', 3, 2);
    if WritArea38 = 3 then
    begin
      Exit;
    end
    else
    begin
      Temp16 := WritArea38 = 1;
    end;
    Reset(LogCArea20);                                                { Open an existing file. }
    WriteMemory(CentreCol - 38, 7, CentreCol + 38, 15, CostArea20, CostArea21, 3, 1, HostArea15, ' Nodelist import ');
    KeysArea15View := StriMessGetStriMess2(ClosArea107);
    ClosArea67View := '0';
    ClosArea68View := '0';
    CostArea99 := CostArea21;
    DownArea21Word := 0;
    {$I+}while (Byte(Eof(LogCArea20)) = 0) and (LogCArea3Index < 500) and (MaxAvail>8192) do
    begin
      ReadTermKeys(Value44);
      if LogCArea2 <> 0 then
      begin
        Inc(DownArea21Word);
        UpdateLogCfg;
        { Finish the output line. }
        WriteLn(Copy(StriMessGetStriMess13(StriMessGetStriMess31(LogCArea2Text, 3), [95], 32), 1, 30));
      end;
    end;
    if LogCArea3Index >= 500 then
    begin
      TermKeysUpdateTermKeys8('Phonebook is full, not all imported', 1);
    end
    else
    begin
      TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(DownArea21Word)+' entries', 1);
    end;
    {$I-}Close(LogCArea20);
    KeysArea22 := IOResult;                                           { Check the file operation. }
    ColoSeleUpdateColoSele28;
  end;

  {$F+}
  procedure LogCfgOpenAbort(InnerArg: TStr128);
  var
    Value45: Byte;
    Temp28: Boolean;
    Temp29: Boolean absolute Value45;
    Value46: Byte absolute Temp28;
  begin
    WritArea38 := DialogsGetDialogs13('Only import first found ?', 'Yes', 'No', 'Abort', 3, 2);
    if WritArea38 = 3 then
    begin
      Exit;
    end
    else
    begin
      Temp29 := WritArea38 = 2;
    end;
    WritArea38 := DialogsGetDialogs13('Skip mailonly systems ?', 'Yes', 'No', 'Abort', 3, 2);
    if WritArea38 = 3 then
    begin
      Exit;
    end
    else
    begin
      Temp28 := WritArea38 = 1;
    end;
    Reset(LogCArea20);                                                { Open an existing file. }
    WriteMemory(CentreCol - 38, 7, CentreCol + 38, 10, CostArea20, CostArea21, 3, 1, HostArea15,
  ' Searching, any key to abort ');
    CostArea99 := CostArea21;
    LogCAreaValue := TermKeysGetTermKeys8(InnerArg, ModeArea71View3[ClosArea113].v);
    ColoSeleUpdateColoSele14(2, 1, 'Searching for: '+InnerArg);
    ColoSeleUpdateColoSele14(2, 2, 'Reading line :         Found :');
    ClosArea72 := 0;
    WritArea41Ptr := nil;
    LastKey := 0;
    DownArea21Word := 0;
    {$I+}while (Byte(Eof(LogCArea20)) = 0) and ((ClosArea72 = 0) or (Value45 <> 0)) and (LastKey = 0) and (LogCArea3Index
  < 500) and (
MaxAvail>8192) do
    begin
      if WritArea41 mod 100=0 then
      begin
        ColoSeleUpdateColoSele14(16, 2, StriMessGetStriMess(WritArea41, 7));
        ColoSeleUpdateColoSele14(32, 2, StriMessGetStriMess(DownArea21Word, 5));
        if KeyReady <> 0 then
        begin
          LastKey := GetDosUti27;                                     { Check the keyboard input. }
        end;
      end;
      ReadTermKeys(Value46);
      if LogCAreaValue <> 0 then
      begin
        if TermKeysGetTermKeys10 <> 0 then
        begin
          Inc(DownArea21Word);
          ClosArea72 := 1;
          UpdateLogCfg;
        end;
      end
      else if (LogCArea2 <> 0) and (Pos(InnerArg, StriHelpGetStriHelp12(LogCArea2Text)) <> 0) then
      begin
        Inc(DownArea21Word);
        ClosArea72 := 1;
        UpdateLogCfg;
      end;
    end;
    {$I-}Close(LogCArea20);
    KeysArea22 := IOResult;                                           { Check the file operation. }
    if ClosArea72 <> 0 then
    begin
      if Value45 = 0 then
      begin
        TermKeysUpdateTermKeys8('Found '+Copy(StriMessGetStriMess13(StriMessGetStriMess31(LogCArea2Text, 3), [95], 32), 1,
  30), 1);
      end
      else
      begin
        TermKeysUpdateTermKeys8('Imported '+StriMessGetStriMess2(DownArea21Word)+' entries', 1);
      end;
    end
    else
    begin
      TermKeysUpdateTermKeys8('Could not find anything', 1);
    end;
    ColoSeleUpdateColoSele28;
  end;

  {$F+}
  procedure LogCfgWriteFile;
  begin
    LogCArea2Text := 'PROFILES.TXT';
    if TermKeysGetTermKeys18(LogCArea2, ' Export to file or PRN for printer ', 0) <> 0 then
    begin
      Assign(LogCArea20, LogCArea2Text);                              { Associate the file with its DOS name. }
      Rewrite(LogCArea20);
      if IOResult = 0 then
      begin
        TermKeysUpdateTermKeys7('Exporting');
        {$I+}WriteLn(LogCArea20, StriMessGetStriMess9(' This list has been exported from Terminate version '+KeysArea4,
  40));
        WriteLn(LogCArea20, ClearStriMess(WritArea104, 79)+#13#10);
        WriteLn(LogCArea20, 'Location  : '+PbSeArea348);
        WriteLn(LogCArea20, 'Phone #   : '+CostArea50+#13#10);
        WriteLn(LogCArea20, ClearStriMess(WritArea104, 79)+#13#10);
        for WritArea38Index := 1 to 10 do
        begin
          { Finish the output line. }
          WriteLn(LogCArea20, 'Profile   : ', WritArea38, #13#10);
          WriteLn(LogCArea20, 'Name      : '+CostArea46View[WritArea38]);
          WriteLn(LogCArea20, 'Password  : '+CostArea48View[WritArea38]);
          WriteLn(LogCArea20, 'Prg.Pwd   : '+CostArea49View[WritArea38]);
          WriteLn(LogCArea20, 'Address   : '+TermKeysGetTermKeys9(ModeArea71View[WritArea38].v));
          WriteLn(LogCArea20, 'Comment   : '+CostArea51View[WritArea38]);
          WriteLn(LogCArea20, ClearStriMess(WritArea104, 79)+#13#10);
        end;
        WriteLn(LogCArea20);
        {$I-}Close(LogCArea20);
        KeysArea22 := IOResult;                                       { Check the file operation. }
        ColoSeleUpdateColoSele28;
      end;
    end;
  end;

  {$F+}
  procedure SetName;
  begin
    LogCArea2Text := PbFiArea2+'.TXT';
    if (TermKeysGetTermKeys18(LogCArea2, ' Enter name of Terminate commafile ', 0) <> 0) and (TermScrGetTermScr(LogCArea2,
  80, 1, 1) <> 0) then
    begin
      Assign(LogCArea20, LogCArea2Text);                              { Associate the file with its DOS name. }
      Reset(LogCArea20);
      if IOResult = 0 then
      begin
        {$I+}while (Byte(Eof(LogCArea20)) = 0) and (LogCArea3Index < 500) and (MaxAvail>8192) do
        begin
          ReadLn(LogCArea20, LogCArea2Text);
          if (LogCArea2 <> 0) and not (CostArea8 in [37, 59]) then
          begin
            Inc(LogCArea3);
            GetMem(PbFiArea8View[LogCArea3], 249);                    { Allocate the work area. }
            PWord(PbFiArea8View[LogCArea3])^ := 0;
            ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
            UpdateStriMess(PFields2(PbFiArea8View[LogCArea3])^.v, StriMessGetStriMess32(LogCArea2Text, 1), 30);
            UpdateStriMess(PFields3(PbFiArea8View[LogCArea3])^.v, StriMessGetStriMess32(LogCArea2Text, 2), 25);
            UpdateStriMess(PFields4(PbFiArea8View[LogCArea3])^.v, StriMessGetStriMess32(LogCArea2Text, 5), 24);
            UpdateStriMess(PFields12(PbFiArea8View[LogCArea3])^.v, StriMessGetStriMess32(LogCArea2Text, 6), 40);
            UpdateStriMess(PFields13(PbFiArea8View[LogCArea3])^.v, StriMessGetStriMess32(LogCArea2Text, 7), 40);
            PFields8(PbFiArea8View[LogCArea3])^.v := StriMessGetStriMess5(StriMessGetStriMess32(LogCArea2Text, 3));
            ClosArea72 := 1;
            for WritArea38Index := 1 to 16 do
            begin
              if PFields8(PbFiArea8View[LogCArea3])^.v=BaudRatesView[WritArea38] then
              begin
                ClosArea72 := 0;
              end;
            end;
            if ClosArea72 <> 0 then
            begin
              PFields8(PbFiArea8View[LogCArea3])^.v := ModeArea8;
            end;
            DownArea23Text := StriMessGetStriMess32(LogCArea2Text, 4);
          end;
        end;
        {$I-}Close(LogCArea20);
        KeysArea22 := IOResult;                                       { Check the file operation. }
      end;
    end;
  end;

  {$F+}
  procedure LogCfgWriteFile2;
  begin
    LogCArea2Text := PbFiArea2+'.TXT';
    if TermKeysGetTermKeys18(LogCArea2, ' Export to file or PRN for printer ', 0) <> 0 then
    begin
      Assign(LogCArea20, LogCArea2Text);                              { Associate the file with its DOS name. }
      Rewrite(LogCArea20);
      if IOResult = 0 then
      begin
        TermKeysUpdateTermKeys7('Exporting');
        {$I+}WriteLn(LogCArea20, '; Commafile exported by Terminate');
        WriteLn(LogCArea20, ('; Format: "Name","Number","Baud","COM'+'","Password","Comment 1",Comment 2"'#13#10));
        for WritArea38 := 1 to LogCArea3 do
        begin
          WriteLn(LogCArea20, '"'+PFields9(PbFiArea8View[WritArea38])^.v+'","'+PFields10(
PbFiArea8View[WritArea38])^.v+'","'+StriMessGetStriMess2(PFields8(PbFiArea8View[WritArea38])^.v)+'","'+'","'+
PFields11(PbFiArea8View[WritArea38])^.v+'","'+PFields18(PbFiArea8View[WritArea38])^.v+'","'+
PFields19(PbFiArea8View[WritArea38])^.v+'"');
        end;
        WriteLn(LogCArea20);                                          { Finish the output line. }
        {$I-}Close(LogCArea20);
        KeysArea22 := IOResult;
        ColoSeleUpdateColoSele28;
      end;
    end;
  end;

  {$F+}
  procedure LogCfgWriteFile3;
  var
    Num2: Word;
    Num3: Word;
    Value47: Byte;
  begin
    LogCArea2Text := '1';
    if TermKeysGetTermKeys17(LogCArea2, 'First entry', 12, ConfigCharsView) <> 13 then
    begin
      Exit;
    end;
    Num2 := Word(StriMessGetStriMess5(LogCArea2Text));
    LogCArea2Text := StriMessGetStriMess2(LogCArea3Index);
    if TermKeysGetTermKeys17(LogCArea2, 'Last entry', 12, ConfigCharsView) <> 13 then
    begin
      Exit;
    end;
    Num3 := Word(StriMessGetStriMess5(LogCArea2Text));
    Value47 := DialogsGetDialogs11('Only tagged entries ?', 0, 0);
    WritArea38 := DialogsGetDialogs12('Export phonebook', 'Textfile', 'Printer (PRN)', 3, 1);
    if WritArea38 < 3 then
    begin
      if WritArea38 = 1 then
      begin
        LogCArea2Text := PbFiArea2+'.LST';
      end
      else
      begin
        LogCArea2Text := 'PRN';
      end;
      if (WritArea38 = 2) or (WritArea38 = 1) and (TermKeysGetTermKeys18(LogCArea2, ' Export to file or PRN for printer ',
  0) <> 0) then
      begin
        SetuArea9 := DialogsGetDialogs12('Limit export', 'All information', 'Max 80 chars', 3, 1);
        if SetuArea9 <> 3 then
        begin
          Assign(LogCArea20, LogCArea2Text);                          { Associate the file with its DOS name. }
          Rewrite(LogCArea20);
          if IOResult = 0 then
          begin
            if WritArea38 = 1 then
            begin
              TermKeysUpdateTermKeys7('Exporting');
            end
            else
            begin
              TermKeysUpdateTermKeys7('Printing');
            end;
            { Finish the output line. }
            WriteLn(LogCArea20, StriMessGetStriMess9(' This list has been exported from Terminate version '+KeysArea4,
  40));
            WriteLn(LogCArea20, #13#10+StriMessGetStriMess9(WritArea91, 40)+#13#10);
            for WritArea38 := Num2 to Num3 do
            begin
              if (Value47 = 0) or (Value47 <> 0) and (PWord(PbFiArea8View[WritArea38])^ <> 0) then
              begin
                if SetuArea9 = 1 then
                begin
                  WriteLn(LogCArea20, StriMessGetStriMess17(StriMessClearStriMess(PFields9(PbFiArea8View[WritArea38])^.v,
  31)+' '+
StriMessClearStriMess(PFields10(PbFiArea8View[WritArea38])^.v, 25)+' '+StriMessClearStriMess(StriMessGetStriMess2(
  PFields8(
PbFiArea8View[WritArea38])^.v), 7)+' '+StriMessClearStriMess(PFields18(PbFiArea8View[WritArea38])^.v, 41)+' '+
StriMessClearStriMess(PFields19(PbFiArea8View[WritArea38])^.v, 41)+PFields11(PbFiArea8View[WritArea38])^.v));
                end
                else
                begin
                  { Finish the output line. }
                  WriteLn(LogCArea20, StriMessGetStriMess17(StriMessClearStriMess(Copy(PFields9(
  PbFiArea8View[WritArea38])^.v, 1,
20), 21)+StriMessClearStriMess(PFields10(PbFiArea8View[WritArea38])^.v, 26)+StriMessClearStriMess(StriMessGetStriMess2(
  PFields8(
PbFiArea8View[WritArea38])^.v), 7)+' '+PFields11(PbFiArea8View[WritArea38])^.v));
                end;
              end;
            end;
            WriteLn(LogCArea20);
            WriteLn(LogCArea20, StriMessGetStriMess9('Exported '+StriMessGetStriMess2(LogCArea3Index)+' entries', 40));
            Close(LogCArea20);
            KeysArea22 := IOResult;
            ColoSeleUpdateColoSele28;
            if KeysArea22 <> 0 then
            begin
              TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
            end;
          end;
        end;
      end;
    end;
  end;

begin
  ColoSeleUpdateColoSele30;
  WriteMemory(ScreenCols - 45, 2, ScreenCols - 2, 23, CostArea20, CostArea21, 3, 2, HostArea15, ' Import/Export menu ');
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Import '#179' Telix phonebook       3.1x/3.2x');
  ColoSeleUpdateColoSele14(2, 2, 'Import '#179' Qmodem phonebook           4.3x');
  ColoSeleUpdateColoSele14(2, 3, 'Import '#179' Qmodem phonebook           5.0x');
  ColoSeleUpdateColoSele14(2, 4, 'Import '#179' Qmodem Pro phonebook  1.00/1.5x');
  ColoSeleUpdateColoSele14(2, 5, 'Import '#179' TeleMate phonebook    3.10/4.00');
  ColoSeleUpdateColoSele14(2, 6, 'Import '#179' FrontDoor user-profiles    2.xx');
  ColoSeleUpdateColoSele14(2, 7, 'Import '#179' FrontDoor phonebook        2.xx');
  ColoSeleUpdateColoSele14(2, 8, 'Import '#179' Procomm phonebook         2.4.x');
  ColoSeleUpdateColoSele14(2, 9, 'Import '#179' PCPLUS phonebook           1.00');
  ColoSeleUpdateColoSele14(2, 10, 'Import '#179' PCPLUS phonebook           2.0x');
  ColoSeleUpdateColoSele14(2, 11, 'Import '#179' Procomm+ for Windows       1.00');
  ColoSeleUpdateColoSele14(2, 12, 'Import '#179' Communiqu'#130'                 2.10');
  ColoSeleUpdateColoSele14(2, 13, 'Import '#179' RenCom Pro                 2.00');
  ColoSeleUpdateColoSele14(2, 14, 'Import '#179' Definable BBSlist');
  ColoSeleUpdateColoSele14(2, 15, 'Import '#179' Nodelist segment');
  ColoSeleUpdateColoSele14(2, 16, 'Import '#179' Find/import nodes from nodelist');
  ColoSeleUpdateColoSele14(2, 17, 'Import '#179' Commafile');
  ColoSeleUpdateColoSele14(2, 18, 'Export '#179' Commafile');
  ColoSeleUpdateColoSele14(2, 19, 'Export '#179' Phonebook to printer/textfile');
  ColoSeleUpdateColoSele14(2, 20, 'Export '#179' Userprofiles to textfile');
  ColoSeleUpdateColoSele14(9, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(9, 21, Chr(CostArea4));
  ColoSeleUpdateColoSele10(9, 0, 9, 21, CostArea20);
  DosUti26UpdateDosUti2611('PHONEBOO.HLP', '^hI^n');
  repeat
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 20, LogCArea19, CostArea23, 1, 8, 0);
    if LastKey <> 27 then
    begin
      if (LogCArea19 <= 10) and (LogCArea3Index >= 500) then
      begin
        TermKeysUpdateTermKeys8('Phonebook is full', 1);
      end
      else
      begin
        case LogCArea19 of
          1:
            begin
              ReadPhone;
            end;
          2:
            begin
              SetPhone;
            end;
          3:
            begin
              LogCfgSetPhone;
            end;
          4:
            begin
              LogCfgSetPhone2;
            end;
          5:
            begin
              LogCfgSetPhone3;
            end;
          6:
            begin
              LogCfgSetUser;
            end;
          7:
            begin
              LogCfgSetPhone4;
            end;
          8:
            begin
              LogCfgReadPhone;
            end;
          9:
            begin
              LogCfgReadPhone2;
            end;
          10:
            begin
              LogCfgReadPhone3;
            end;
          11:
            begin
              WriteMemory(CentreCol - 36, 7, CentreCol + 36, 19, CostArea20, CostArea21, 3, 1, HostArea15,
  ' Procomm Plus for Windows 1.00 ');
              ColoSeleUpdateColoSele14(2, 2, 'In Windows 3.1 you must install Generic / Text Only as a printer.');
              ColoSeleUpdateColoSele14(2, 3, 'Start Procomm+ for Windows. Open the phonebook.');
              ColoSeleUpdateColoSele14(2, 4, 'Choose File / Print (Ctrl-L).');
              ColoSeleUpdateColoSele14(2, 5, 'Choose Print to file, Choose Generic / Text only as printer (Setup).');
              ColoSeleUpdateColoSele14(2, 6, 'Press OK, Enter a filename (EXPORT.DIR).');
              ColoSeleUpdateColoSele14(2, 7, 'Start Terminate and press Alt-D,I,Import defineable BBS-list');
              ColoSeleUpdateColoSele14(2, 8, 'Enter values, Name 1,26  Number 27,51  Baud 53,58');
              ColoSeleUpdateColoSele14(2, 9, 'The passwords are not exported by Procomm. Sorry but it would take');
              ColoSeleUpdateColoSele14(2, 10, ('to long guessing the structure. Pl'+
  'ease send any sourcecodes you have.'));
              LastKey := GetDosUti27;                                 { Check the keyboard input. }
              DosUti26UpdateDosUti2610;
              ColoSeleUpdateColoSele28;
            end;
          12:
            begin
              LogCfgSetPhone5;
            end;
          13:
            begin
              LogCfgSetPhone6;
            end;
          14:
            begin
              LogCfgSetStart;
            end;
          15:
            begin
              LogCArea2Text := FindTermKeys(1);
              DosUti26UpdateDosUti265(FindTermKeys(3));
              DosUti26UpdateDosUti265(FindTermKeys(2));
              if (TermKeysGetTermKeys18(LogCArea2, ' Enter filename of nodelist segment ('#24') ', 0) <> 0) and (
  TermScrGetTermScr(LogCArea2, 45, 1,
1) <> 0) then
              begin
                Assign(LogCArea20, LogCArea2Text);                    { Associate the file with its DOS name. }
                {$I+}SetTextBuf(LogCArea20, SetuArea110Value, 4096);
                {$I-}Reset(LogCArea20);
                if IOResult = 0 then
                begin
                  Close(LogCArea20);
                  KeysArea22 := IOResult;
                  OpenAbort;
                end;
              end;
              LastKey := 0;                                           { Check the keyboard input. }
            end;
          16:
            begin
              LogCArea2Text := FindTermKeys(1);
              for WritArea38Index := 8 downto 2 do
              begin
                DosUti26UpdateDosUti265(FindTermKeys(WritArea38Value));
              end;
              if (TermKeysGetTermKeys18(LogCArea2, ' Enter filename of nodelist (More='#24') ', 0) <> 0) and (
  TermScrGetTermScr(LogCArea2, 45, 1, 1)
<> 0) then
              begin
                Assign(LogCArea20, LogCArea2Text);                    { Associate the file with its DOS name. }
                {$I+}SetTextBuf(LogCArea20, SetuArea110Value, 4096);
                {$I-}Reset(LogCArea20);
                if IOResult = 0 then
                begin
                  Close(LogCArea20);
                  KeysArea22 := IOResult;
                  LogCArea2 := 0;
                  if TermKeysGetTermKeys18(LogCArea2, ' Search for ? (String or nodenumber) ', 0) <> 0 then
                  begin
                    LogCfgOpenAbort(LogCArea2Text);
                  end;
                end;
              end;
              LastKey := 0;                                           { Check the keyboard input. }
            end;
          17:
            begin
              SetName;
            end;
          18:
            begin
              LogCfgWriteFile2;
            end;
          19:
            begin
              LogCfgWriteFile3;
            end;
          20:
            begin
              LogCfgWriteFile;
            end;
        end;
      end;
      WritArea96Word := LogCArea3;
      DosUti26UpdateDosUti2610;
    end;
  until LastKey = 27;                                                 { Check the keyboard input. }
  LastKey := 0;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

end.
