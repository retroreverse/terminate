{ Terminal main screen / command-line start-up / chat. }
{$G+,A+}
unit TermScr;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, Zones, DosUti29, DosUti31, PhoneUI, TermKeys, InfoText,
  FileClos, DosUti19, FileSend, TermEmul, CpuProbe, DownUplo, ClosList, ClosRes9, ClosRe10, ConnStri, DosUti24, DosUti26,
  ColoSele, DosUti28, TermMain, EmsProbe, WritRese, SoundQ, DosUti27, TimeSlic, MousAsse, StriMess, StriHelp, XmsCall,
  OpCrt;
type
  TItems = array[0..64999] of Byte;
  PFields = ^TItems;
  TItems2 = array[0..32499] of Word;
  TFields = record x: array[1..2] of Byte; v: Byte end;
  TFields2 = record x: array[1..1] of Byte; v: Byte end;
  TItems3 = array[1..503] of TStr128;
  PFields2 = ^TItems3;
  TFields3 = record x: array[1..30] of Byte; v: String end;
  TFields4 = record x: array[1..21] of Byte; v: Byte end;
  PString = ^String;
  TItems4 = array[0..16249] of TStr3;
  TItems5 = array[1..5000] of TStr12;
  TItems6 = array[0..3094] of TStr20;
  TItems7 = array[0..1014] of TStr63;
  TItems8 = array[0..487] of TStr132;
  TItem = record v: Byte; x: array[1..132] of Byte end;
  TItems9 = array[0..487] of TItem;
  TItem2 = record v: Byte; x: array[1..220] of Byte end;
  TItems10 = array[0..293] of TItem2;
  PByte = ^Byte;
  TItems11 = array[0..55950] of Byte;
  TFields5 = record x: array[1..9049] of Byte; v: TItems11 end;
  PFields3 = ^TFields5;
  TItems12 = array[0..56000] of Byte;
  TFields6 = record x: array[1..8999] of Byte; v: TItems12 end;
  PFields4 = ^TFields6;
  TItems13 = array[0..56000] of Shortint;
  TFields7 = record x: array[1..8999] of Byte; v: TItems13 end;
  PFields5 = ^TFields7;
  TItem3 = record v: Integer; x: array[1..4] of Byte end;
  TItems14 = array[0..29] of TItem3;
  TItems15 = array[2..361] of TItems14;
  TFields8 = record x: array[1..174] of Byte; v: TItems15 end;
  PFields6 = ^TFields8;
  TFields9 = record x: array[1..176] of Byte; v: TItems15 end;
  PFields7 = ^TFields9;
  TItem4 = record v: Byte; x: array[1..5] of Byte end;
  TItems16 = array[0..29] of TItem4;
  TItems17 = array[2..361] of TItems16;
  TFields10 = record x: array[1..174] of Byte; v: TItems17 end;
  PFields8 = ^TFields10;
  TFields11 = record x: array[1..176] of Byte; v: TItems17 end;
  PFields9 = ^TFields11;
  TItem5 = record v: Integer; x: array[1..178] of Byte end;
  TItems18 = array[1..361] of TItem5;
  PFields10 = ^TItems18;
  TItem6 = record v: Byte; x: array[1..179] of Byte end;
  TItems19 = array[1..361] of TItem6;
  TFields12 = record x: array[1..5] of Byte; v: TItems19 end;
  PFields11 = ^TFields12;
  TFields13 = record x: array[1..2] of Byte; v: TItems18 end;
  PFields12 = ^TFields13;
  TFields14 = record x: array[1..4] of Byte; v: TItems19 end;
  PFields13 = ^TFields14;
  TItems20 = array[0..29] of TByteArray6;
  TItems21 = array[2..361] of TItems20;
  TFields15 = record x: array[1..174] of Byte; v: TItems21 end;
  PFields14 = ^TFields15;
  TItem7 = record v: Word; x: array[1..178] of Byte end;
  TItems22 = array[1..361] of TItem7;
  PFields15 = ^TItems22;
  TItem8 = record v: Shortint; x: array[1..5] of Byte end;
  TItems23 = array[0..29] of TItem8;
  TItems24 = array[2..361] of TItems23;
  TFields16 = record x: array[1..179] of Byte; v: TItems24 end;
  PFields16 = ^TFields16;
  TFields17 = record x: array[1..2] of Byte; v: TItems22 end;
  PFields17 = ^TFields17;
  TFields18 = record x: array[1..178] of Byte; v: TItems24 end;
  PFields18 = ^TFields18;
  TItems25 = array[0..21665] of TStr2;
  TFields19 = record x: array[1..13] of Byte; v: TStr12 end;
  TFields20 = record x: array[1..13] of Byte; v: String end;
var
  WritArea38Index: Integer absolute WritArea38;
  SetuArea9Index: Integer absolute SetuArea9;
  SetuArea9Value: Byte absolute SetuArea9;
  DownArea21Word: Word absolute DownArea21;
  LogCArea2Text: String absolute LogCArea2;
  SetuArea10Ptr: Pointer absolute SetuArea10;
  BaudRatesPtr: Pointer absolute BaudRates;
  MainArea8Word: Word absolute MainArea8;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  WritArea75Ptr: Pointer absolute WritArea75;
  LogCArea20Value: Byte absolute LogCArea20;
  DownArea23Text: String absolute DownArea23;
  ScrAreaValue: Byte absolute ScrArea;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  ScrArea43Value: Byte absolute ScrArea43;
  ScrArea44Word: Word absolute ScrArea44;
  ScrArea47Word: Word absolute ScrArea47;
  ScrArea46Word: Word absolute ScrArea46;
  ScrArea44View: TByteArray20 absolute ScrArea44;
  ScrArea18View: Shortint absolute ScrArea18;
  ScrArea18Value: Byte absolute ScrArea18;
  ScrArea19Word: Word absolute ScrArea19;
  ScrArea33Text: String absolute ScrArea33;
  WritArea38Value: Byte absolute WritArea38;
  CpuPAreaWord: Word absolute CpuPArea;
  ScrArea15Value: Byte absolute ScrArea15;
  ScrArea16Word: Word absolute ScrArea16;
  ScrArea13Word: Word absolute ScrArea13;
  ScrArea6Value: Byte absolute ScrArea6;
  CpuPArea9Value: Byte absolute CpuPArea9;
  ScrArea12Value: Byte absolute ScrArea12;
  ScrArea10Word: Word absolute ScrArea10;
  ScrArea9Value: Byte absolute ScrArea9;
  ScrArea7Word: Word absolute ScrArea7;
  ScrArea24Value: Byte absolute ScrArea24;
  ScrArea24View: TStr8 absolute ScrArea24;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  ClosArea143Text: String absolute ClosArea143;
  KeysArea22Value: Byte absolute KeysArea22;
  DownArea21Value: Byte absolute DownArea21;
  ScrArea37Value: Byte absolute ScrArea37;
  AllCharsView: TSet32 absolute AllChars;
  CostArea53Word: Word absolute CostArea53;
  WritArea127Word: Word absolute WritArea127;
  WritArea64Value: Byte absolute WritArea64;
  ModeArea40Count: Longint absolute ModeArea40;
  EntrArea8Word: Word absolute EntrArea8;
  ScrArea28Value: Byte absolute ScrArea28;
  ScrArea36Value: Byte absolute ScrArea36;
  SetuArea110Value: Byte absolute SetuArea110;
  WritArea15Ptr: Pointer absolute WritArea15;
  DownArea11Flag: Boolean absolute DownArea11;
  FrameBlanksValue: Byte absolute FrameBlanks;
  ScrArea25Value: Byte absolute ScrArea25;
  DownArea7Text: String absolute DownArea7;
  ScrArea31Value: Byte absolute ScrArea31;
  LogCArea2View: TItems absolute LogCArea2;
  SpeakerHzView: TItems2 absolute SpeakerHz;
  MonthAbbrevView: TItems4 absolute MonthAbbrev;
  ScrArea32View: TItems6 absolute ScrArea32;
  PhonArea36View: TItems7 absolute PhonArea36;
  DialArea10View: TItems2 absolute DialArea10;
  DialArea9View2: TItems8 absolute DialArea9;
  DialArea9View: TItems9 absolute DialArea9;
  DownArea50View: TItems10 absolute DownArea50;
  ScreenShadesView: TItems25 absolute ScreenShades;
procedure WriteTermScr(Arg: String; Arg2: Byte);
procedure TermScrWriteClose(var Arg2);
procedure UpdateTermScr;
procedure TermScrUpdateTermScr(Arg: Byte; Arg2: Byte);
procedure TermScrUpdateTermScr4;
function TermScrFindDirectory(Arg2: TStr128): Byte;
function TermScrGetTermScr(var Arg3; Arg4: Byte; Arg: Byte; Arg2: Byte): Byte;
procedure TermScrUpdateKeyboard;
procedure TermScrUpdateTermScr6;
procedure SetHistory;
procedure TermScrUpdateAbort(Arg2: Byte);
procedure TermScrUpdateTermScr7(Arg: Word; Arg2: Byte);
procedure TermScrUpdateTermScr8;
procedure TermScrUpdateTermScr9;
implementation

{$F+}
procedure WriteTermScr(Arg: String; Arg2: Byte);
begin
  PhoneUIUpdatePhoneUI;
  CostArea99 := PhonArea11;
  ColoSeleUpdateColoSele2;
  if Arg2 <> 0 then
  begin
    CostArea99 := 140;
    WriteLn(#13#10'Fatal: '+Arg+#10#10);                              { Finish the output line. }
  end
  else
  begin
    WriteLn(#13#10+Arg+#10#10);
  end;
  ColoSeleUpdateColoSele21;
  Halt(255);
end;

{$F+}
procedure TermScrWriteClose(var Arg2);
var
  Dispatch13: TByteArray56;
  Value: Byte absolute Dispatch13;
  Temp: TStr54 absolute Dispatch13;
begin
  Value := 0;
  ModemEdUpdateModemEd3('Translate', PbFiArea19, 'XLT', 0, Byte(Arg2));
  if (FindClosRe10(PbFiArea19+String(Arg2)+'.XLT') = 0) and (Byte(Arg2) <> 0) then
  begin
    { Associate the file with its DOS name. }
    Assign(ImpoArea17, StriMessGetStriMess38(PbFiArea19+String(Arg2))+'.XLT');
    Rewrite(ImpoArea17, 1);
    if IOResult = 0 then
    begin
      Temp := 'Default';
      {$I+}BlockWrite(ImpoArea17, Value, 55);
      for WritArea38Index := 1 to 2 do
      begin
        for SetuArea9Index := 0 to 255 do
        begin
          { Write the buffered data. }
          BlockWrite(ImpoArea17, SetuArea9Value, 1, DownArea21Word);
        end;
      end;
      LogCArea2Text := StriMessClearStriMess('', 33);
      BlockWrite(ImpoArea17, LogCArea2, 33);
      {$I-}Close(ImpoArea17);
      KeysArea22 := IOResult;
    end
    else
    begin
      TermKeysUpdateTermKeys8('Could not create default tables', 1);
    end;
  end;
end;

{$F+}
procedure UpdateTermScr;
var
  Addr: Longint;
  Value2: Word;
  Addr2: Pointer absolute Addr;
  Num: Word absolute Addr;
  {$F+}
  procedure TermScrUpdateBuffer;
  var
    Value3: TByteArray1;
  begin
    CostArea99 := WritArea97;
    ColoSeleUpdateColoSele14(1, ScreenRows, StriMessClearStriMess(
  ' K-Kill  I-Image  D-Buffer to disk  F-Find text  T-Tag files  G-Grab', ScreenCols - 11)+
Chr(CostArea5)+'          ');
  end;

  {$F+}
  procedure WriteBuffer;
  var
    Value4: Word;
  begin
    CostArea99 := WritArea97;
    ColoSeleUpdateColoSele14(ScreenCols - 7, ScreenRows, StriMessGetStriMess(Addr div ScreenCols, 3)+'/'+
  StriMessGetStriMess(Value2 div ScreenCols, 3));
    if Value2 - ScreenRows * ScreenCols>Addr then                     { Allow for the width of the current screen. }
    begin
      DownArea21Word := Num;
      for SetuArea9 := 1 to ScreenRows - 1 do
      begin
        Value4 := ScreenCols shl 1 * (SetuArea9 - 1);
        for WritArea38 := 0 to ScreenCols - 1 do
        begin
          MemW[VideoSeg: WritArea38 shl 1 + Value4] := PFields(SetuArea10Ptr)^[DownArea21Word + WritArea38] + Swap(
  PFields(
BaudRatesPtr)^[DownArea21Word + WritArea38]);
        end;
        Inc(DownArea21Word, ScreenCols);
      end;
    end
    else
    begin
      DownArea21Word := Num;
      { Allow for the width of the current screen. }
      for SetuArea9 := 1 to Word((Value2 - Addr) div ScreenCols - 1) do
      begin
        Value4 := ScreenCols shl 1 * (SetuArea9 - 1);
        for WritArea38 := 0 to ScreenCols - 1 do
        begin
          MemW[VideoSeg: WritArea38 shl 1 + Value4] := PFields(SetuArea10Ptr)^[DownArea21Word + WritArea38] + Swap(
  PFields(
BaudRatesPtr)^[DownArea21Word + WritArea38]);
        end;
        Inc(DownArea21Word, ScreenCols);
      end;
      DownArea21Word := 0;
      { Allow for the width of the current screen. }
      for SetuArea9 := Word((Value2 - Addr) div ScreenCols) to ScreenRows - 1 do
      begin
        Value4 := ScreenCols shl 1 * (SetuArea9 - 1);
        for WritArea38 := 0 to ScreenCols - 1 do
        begin
          MemW[VideoSeg: WritArea38 shl 1 + Value4] := PFields(SetuArea10Ptr)^[DownArea21Word + WritArea38] + Swap(
  PFields(
BaudRatesPtr)^[DownArea21Word + WritArea38]);
        end;
        Inc(DownArea21Word, ScreenCols);
      end;
    end;
  end;

begin
  WriteMemory(1, 1, ScreenCols, ScreenRows, CostArea20, CostArea21, 0, 0, HostArea15, '');
  ColoSeleUpdateColoSele22;
  TermScrUpdateBuffer;
  if MainArea8Word mod ScreenCols = 0 then                            { Allow for the width of the current screen. }
  begin
    Value2 := MainArea8Word;
  end
  else
  begin
    Value2 := MainArea8Word div ScreenCols * ScreenCols;
  end;
  Addr := WritArea75;
  Dec(Addr, (ScreenRows - 1) * ScreenCols);
  if Addr<0 then
  begin
    Addr := Value2 + Addr;
  end;
  WriteBuffer;
  LastKey := 0;                                                       { Check the keyboard input. }
  repeat
    DosUti26UpdateDosUti2611('TERMINAT.HLP', '^hAlt-B^n');
    LastKey := GetDosUti27;
    DosUti28ReadTimeDosUti28(6);
    if LastKey <> 27 then
    begin
      case LastKey of
        315:
          begin
            SetupIntlUpdateSetupIntl9;
          end;
        328:
          begin
            Dec(Addr, ScreenCols);
            if Addr<0 then
            begin
              { Allow for the width of the current screen. }
              Addr := Value2 div ScreenCols * ScreenCols - ScreenCols;
            end;
            WriteBuffer;
          end;
        336:
          begin
            Inc(Addr, ScreenCols);
            if Value2 div ScreenCols * ScreenCols - ScreenCols<Addr then
            begin
              Addr2 := nil;
            end;
            WriteBuffer;
          end;
        329:
          begin
            Dec(Addr, Longint(ScreenCols) * (ScreenRows - 1));
            if Addr<0 then
            begin
              Addr := Value2 + Addr;
            end;
            WriteBuffer;
          end;
        337:
          begin
            Inc(Addr, Longint(ScreenCols) * (ScreenRows - 1));
            if Value2 - ScreenCols<Addr then                          { Allow for the width of the current screen. }
            begin
              Addr := Addr - Value2;
            end;
            WriteBuffer;
          end;
        327:
          begin
            Addr := ScreenCols shl 1 + WritArea75;
            WriteBuffer;
          end;
        335:
          begin
            Addr := WritArea75;
            Dec(Addr, (ScreenRows - 2) * ScreenCols);
            if Addr<0 then
            begin
              Addr := Value2 + Addr;
            end;
            WriteBuffer;
          end;
        75, 107:
          begin
            if DialogsGetDialogs11('Delete buffer', 0, 1) <> 0 then
            begin
              WritArea75Ptr := nil;
              Addr2 := nil;
              for SetuArea9 := 0 to Value2 - 1 do
              begin
                PFields(SetuArea10Ptr)^[SetuArea9] := 32;
                PFields(BaudRatesPtr)^[SetuArea9] := KeysArea10;
              end;
              WriteBuffer;
            end;
          end;
        73, 105:
          begin
            TermScrUpdateTermScr(ScreenRows - 1, ScreenCols);
          end;
        68, 100:
          begin
            LogCArea2Text := SetuArea84+KeysArea9+'.CAP';
            if TermKeysGetTermKeys18(LogCArea2, ' Save buffer in which file ? ', 0) <> 0 then
            begin
              Assign(LogCArea20, LogCArea2Text);                      { Associate the file with its DOS name. }
              ClosArea72 := TermKeysSetClose2(LogCArea20Value, LogCArea2Text);
              if ClosArea72 <> 0 then
              begin
                DownArea23Text := LogCArea2Text;
                CostArea99 := WritArea97;
                {$I+}WriteLn(LogCArea20, #13#10+ClearStriMess(WritArea104, 79));
                WriteLn(LogCArea20, StriMessGetStriMess9('Terminate scrollback buffer saved '+ReadDateDosUti28+' '+
  DosUti28ReadTimeDosUti282, 40));
                WriteLn(LogCArea20, ClearStriMess(WritArea104, 79)+#13#10);
                SetuArea9 := 0;
                while SetuArea9 < Value2 do
                begin
                  if SetuArea9 mod 800 = 0 then
                  begin
                    ColoSeleUpdateColoSele14(ScreenCols - 7, ScreenRows, StriMessGetStriMess(SetuArea9 div ScreenCols,
  3));
                  end;
                  LogCArea2 := 0;
                  for WritArea38 := 0 to ScreenCols - 1 do            { Allow for the width of the current screen. }
                  begin
                    LogCArea2Text := LogCArea2Text+Chr(PFields(SetuArea10Ptr)^[WritArea38 + SetuArea9]);
                  end;
                  WriteLn(LogCArea20, StriMessGetStriMess17(LogCArea2Text));
                  Inc(SetuArea9, ScreenCols);
                end;
                {$I-}Close(LogCArea20);
                KeysArea22 := IOResult;
                if DialogsGetDialogs11('View saved buffer', 0, 0) <> 0 then
                begin
                  ReportDialogsEditor(DownArea23Text);
                end;
                ColoSeleUpdateColoSele14(ScreenCols - 7, ScreenRows, StriMessGetStriMess(Addr div 80, 3));
              end
              else
              begin
                TermKeysUpdateTermKeys8('Unable to write to file', 1);
              end;
            end;
          end;
        70, 102:
          begin
            if TermKeysGetTermKeys18(ScrAreaValue, 'Keyword', 1) <> 0 then
            begin
              CostArea99 := WritArea97;
              SetuArea9 := 0;
              while (SetuArea9 < Value2) and (LastKey <> 27) do       { Check the keyboard input. }
              begin
                if SetuArea9 mod ScreenCols * 10 = 0 then
                begin
                  ColoSeleUpdateColoSele14(ScreenCols - 7, ScreenRows, StriMessGetStriMess(SetuArea9 div ScreenCols, 3));
                  if KeyReady <> 0 then
                  begin
                    LastKey := GetDosUti27;
                  end;
                end;
                LogCArea2 := ScreenCols;                              { Allow for the width of the current screen. }
                Move(PFields(SetuArea10Ptr)^[SetuArea9], Mem[DSeg: 5747], ScreenCols);
                LogCArea2Text := StriHelpGetStriHelp12(LogCArea2Text);
                repeat
                  DownArea21Word := Pos(ScrArea, LogCArea2Text);
                  if DownArea21Word <> 0 then
                  begin
                    for WritArea38 := 0 to ScrAreaValue - 1 do
                    begin
                      PFields(BaudRatesPtr)^[SetuArea9 + WritArea38 + DownArea21Word - 1] := PFields(
  BaudRatesPtr)^[SetuArea9 +
WritArea38 + DownArea21Word - 1] or 128;
                    end;
                    for WritArea38 := 1 to DownArea21Word do
                    begin
                      LogCArea2View[WritArea38] := 255;
                    end;
                  end;
                until DownArea21Word = 0;
                Inc(SetuArea9, ScreenCols);
              end;
              WriteBuffer;
            end;
          end;
        84, 116, 364:
          begin
            ClearSize;
            WriteBuffer;
            TermScrUpdateBuffer;
          end;
        71, 103, 293:
          begin
            DosUti26UpdateDosUti268;
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  LastKey := 0;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele21;
end;

{$F+}
procedure TermScrUpdateTermScr(Arg: Byte; Arg2: Byte);
var
  Value5: Byte;
  {$F+}
  procedure TermScrWriteWrite(InnerArg: Byte; InnerArg2: Byte; InnerArg3: Byte; InnerArg4: Byte);
  var
    Value3: Byte;
    Value4: Byte;
    Value6: Byte;
    Temp2: Byte;
    Num2: Word;
  begin
    Num2 := 65535;
    for Value4 := InnerArg2 to InnerArg4 do
    begin
      for Value3 := InnerArg to InnerArg3 do
      begin
        Temp2 := ColoSeleGetColoSele(Value3, Value4);
        Value6 := ColoSeleGetColoSele2(Value3, Value4);
        if (Value3 = ScreenCols) and (Temp2 = 32) then                { Allow for the width of the current screen. }
        begin
          Write(KeysArea39, DosUti19GetDosUti19(Value6));
          KeysArea22 := IOResult;
        end
        else
        begin
          if Value6 <> Num2 then
          begin
            Write(KeysArea39, DosUti19GetDosUti19(Value6));
            KeysArea22 := IOResult;                                   { Check the file operation. }
          end;
          Num2 := Value6;
          Write(KeysArea39, Chr(Temp2));
          KeysArea22 := IOResult;
        end;
      end;
      WriteLn(KeysArea39);
      KeysArea22 := IOResult;
    end;
  end;

begin
  DosUti26UpdateDosUti2611('TERMINAT.HLP', '^hAlt-I^n');
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  Value5 := DialogsGetDialogs13('Save picture to '+KeysArea9+'.CAP', 'Translate into ANSI', 'Save in ASCII', 'Skip', 0,
  ScrArea41);
  case Value5 of
    0, 3:
      begin
        Exit;
      end;
  else
    ScrArea41 := Value5;
  end;
  if WritArea26 = 0 then
  begin
    { Associate the file with its DOS name. }
    Assign(KeysArea39, StriMessGetStriMess38(SetuArea84+KeysArea9)+'.CAP');
    {$I+}SetTextBuf(KeysArea39, ScrArea43Value, 1024);
    {$I-}Append(KeysArea39);
    if IOResult <> 0 then
    begin
      Rewrite(KeysArea39);
      if IOResult <> 0 then
      begin
        TermKeysUpdateTermKeys8('Unable to open capture file', 1);
        Exit;
      end;
    end;
  end;
  WriteLn(KeysArea39, #13#10+ClearStriMess(WritArea104, 79));         { Finish the output line. }
  WriteLn(KeysArea39, StriMessGetStriMess9('Terminate image saved '+ReadDateDosUti28+' '+DosUti28ReadTimeDosUti282, 40));
  WriteLn(KeysArea39, ClearStriMess(236, 79)+#13#10);
  KeysArea22 := IOResult;
  if ScrArea41 = 1 then
  begin
    TermScrWriteWrite(1, 1, Arg2, Arg);
  end
  else
  begin
    for SetuArea9 := 0 to Arg - 1 do
    begin
      LogCArea2 := 0;
      for WritArea38 := 0 to Arg2 - 1 do
      begin
        { Access display memory directly. }
        LogCArea2Text := LogCArea2Text+Chr(Mem[VideoSeg: SetuArea9 * 160 + WritArea38 shl 1]);
      end;
      WriteLn(KeysArea39, StriMessGetStriMess17(LogCArea2Text));
      KeysArea22 := IOResult;
    end;
  end;
  if WritArea26 = 0 then
  begin
    Close(KeysArea39);
    KeysArea22 := IOResult;
  end;
  TermKeysUpdateTermKeys8('Image saved', 1);
end;

{$F+}
procedure TermScrUpdateTermScr4;
var
  Addr: Longint;
  Total: Longint;
  Num3: Longint;
  Dispatch3: Longint;
  Dispatch4: Longint;
  Num4: Word;
  Dispatch5: Word;
  Value7: Byte absolute Num4;
  Value8: Byte absolute Dispatch5;
  Value9: Byte absolute Total;
  vCb: Byte absolute Num3;
  Value10: Byte absolute Dispatch3;
  Value11: Byte absolute Dispatch4;
  {$F+}
  procedure TermScrUpdateTermScr2;
  var
    Temp3: TByteArray250;
    Value12: Byte;
    Value13: Byte;
    Temp4: TCharArray4;
    Value14: Byte absolute Temp4;
  begin
    ScrArea44Word := 20224;
    ScrArea47Word := SSeg;
    ScrArea46Word := Ofs(Value14);
    Intr(16, Registers(ScrArea44View));                               { Call the Video BIOS. }
    if (ScrArea44 = 79) and (ScrArea45 = 0) and (Temp4='VESA') then
    begin
      ColoSeleUpdateColoSele14(11, 9, StriMessGetStriMess2(Value12)+'.'+StriMessGetStriMess2(Value13));
      ColoSeleUpdateColoSele10(2, 9, 15, 9, InfoArea15);
    end;
  end;

  {$F+}
  function GetTermScr: Longint;
  var
    Temp5: TStr15;
    Temp6: TByteArray2;
    Value15: Byte;
    Temp7: TByteArray5;
    Addr3: Pointer absolute Temp7;
    Value16: Byte absolute Temp6;
    Total2: Longint absolute Temp7;
    Value17: Byte absolute Temp5;
  begin
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, ScreenRows, 7, 7, 0, 0, 0, '');
    ColoSeleUpdateColoSele22;
    Addr3 := nil;
    Value16 := 0;
    DosUti28ReadTimeDosUti28(6);
    repeat
      Temp5 := ' '#177#177#177#177#177#177#177#177#178#178#219#219#219#219;
      Inc(Value16);
      for Value15 := 1 to 25 do
      begin
        if Value16 < 16 then
        begin
          ColoSeleUpdateColoSele14(1, Value15, Copy(Temp5, 16 - Value16, 15));
          Inc(Total2);
        end
        else if Value16 > 81 then
        begin
          Temp5 := Copy(Temp5, 1, 95 - Value16);                      { Extract the required part of the string. }
          if Value17 = 0 then
          begin
            Temp5 := ' ';
          end;
          ColoSeleUpdateColoSele14(Value16 - 15, Value15, Temp5);
          Inc(Total2, Value17);
          if (Value15 = 25) and (Value16 >= 95) then
          begin
            Value16 := 1;
          end;
        end
        else
        begin
          ColoSeleUpdateColoSele14(Value16 - 15, Value15, Temp5);
          Inc(Total2);
        end;
      end;
    until DosUti28GetDosUti28(6)>4;
    ColoSeleUpdateColoSele28;
    GetTermScr := Total2 div 5;
  end;

  {$F+}
  procedure TermScrUpdateTermScr3(InnerArg3: Byte; InnerArg4: Byte);
  var
    Value3: Byte;
    Value4: TByteArray1;
  begin
    Value3 := InnerArg3 + InnerArg4 * 12;
    if InnerArg4 < 0 then
    begin
      InnerArg4 := 0;
    end
    else if InnerArg4 > 7 then
    begin
      InnerArg4 := 7;
    end;
    RunSoundQ3(SpeakerHzView[Value3]);
  end;

  {$F+}
  procedure UpdateSound;
  var
    Value4: Word;
    Temp8: TStr21;
    Temp9: TStr21;
    Value18: Byte;
    Temp10: Byte;
    Temp11: TStr20 absolute Temp8;
    Temp12: TStr20 absolute Temp9;
    Idx: Integer absolute Value4;
  begin
    SoundQUpdateSoundQ18;
    Temp11 := 'Q2W3ER5T6Y7U';
    Temp12 := 'ZSXDCVGBHNJM';
    WriteMemory(CentreCol - 24, 2, CentreCol + 23, 24, InfoArea7, InfoArea7, 3, 1, ScrArea30,
  ' Internal/Sound-card test ');
    ColoSeleUpdateColoSele14(2, 2, 'Frequency');
    ColoSeleUpdateColoSele14(2, 4, 'Cursor up/down/pgdn/pgup to change');
    ColoSeleUpdateColoSele14(2, 5, '440 = The concert pitch');
    Value4 := 440;
    CostArea99 := InfoArea8;
    ColoSeleUpdateColoSele14(5, 8, (#218#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#191));
    ColoSeleUpdateColoSele14(5, 9, #179'                                    '#179);
    ColoSeleUpdateColoSele14(5, 10, (#179' '#221'  C# '#221'  D# '#221'  '#221' '+
  ' F# '#221'  G# '#221'  A# '#221' '#179));
    ColoSeleUpdateColoSele14(5, 11, (#179' C  '#221'  D  '#221'  E  F '+' '#221'  G  '#221'  A  '#221'  B '#179));
    ColoSeleUpdateColoSele14(5, 12, (#179' '#219'  '#219'  '#219'  '#219'  '#219'  '#219' '+
' '#219'  '#219'  '#219'  '#219'  '#219'  '#219' '#179));
    ColoSeleUpdateColoSele14(5, 13, #179'                                    '#179);
    ColoSeleUpdateColoSele14(5, 14, (#195#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#180));
    ColoSeleUpdateColoSele14(5, 15, #179'    2     3        5     6     7    '#179);
    ColoSeleUpdateColoSele14(5, 16, #179' Q     W     E  R     T     Y     U '#179);
    ColoSeleUpdateColoSele14(5, 17, (#195#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#180));
    ColoSeleUpdateColoSele14(5, 18, #179'    S     D        G     H     J    '#179);
    ColoSeleUpdateColoSele14(5, 19, #179' Z     X     C  V     B     N     M '#179);
    ColoSeleUpdateColoSele14(5, 20, (#192#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#217));
    repeat
      ColoSeleUpdateColoSele16(14, 2, InfoArea8, StriMessGetStriMess(Idx, 5));
      LastKey := DosUti26GetDosUti2619(GetDosUti27);                  { Check the keyboard input. }
      if LastKey = 328 then
      begin
        Inc(Value4);
        RunSoundQ3(Value4);
      end
      else if LastKey = 329 then
      begin
        Inc(Value4, 50);
        RunSoundQ3(Value4);
      end
      else if LastKey = 336 then
      begin
        Dec(Value4);
        RunSoundQ3(Value4);
      end
      else if LastKey = 337 then
      begin
        Dec(Value4, 50);
        RunSoundQ3(Value4);
      end
      else
      begin
        Value18 := Pos(Chr(DosUArea15), Temp8);                       { Locate the text in the string. }
        Temp10 := 3;
        if Value18 = 0 then
        begin
          Value18 := Pos(Chr(DosUArea15), Temp9);
          Temp10 := 4;
        end;
        if Value18 > 0 then
        begin
          ColoSeleUpdateColoSele9((Value18 - 1) * 3 + 7, 12, ScrArea30);
          TermScrUpdateTermScr3(Value18, Temp10);
          WaitMillis(200);
          SoundQUpdateSoundQ18;
          ColoSeleUpdateColoSele9((Value18 - 1) * 3 + 7, 12, InfoArea8);
        end;
      end;
      if Idx < 0 then
      begin
        Value4 := 6243;
      end
      else if Idx > 6243 then
      begin
        Value4 := 0;
      end;
    until LastKey = 27;                                               { Check the keyboard input. }
    SoundQUpdateSoundQ18;
    ColoSeleUpdateColoSele28;
  end;

begin
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, InfoArea15, InfoArea14, 3, 0, InfoArea14, ' System information ');
  ColoSeleUpdateColoSele22;
  CostArea99 := InfoArea15;
  ColoSeleUpdateColoSele14(48, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(48, 24, Chr(CostArea4));
  ColoSeleUpdateColoSele11(48, 1, 48, 23, CostArea5);
  ColoSeleUpdateColoSele14(36, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(36, 24, Chr(CostArea4));
  ColoSeleUpdateColoSele11(36, 1, 36, 23, CostArea5);
  ColoSeleUpdateColoSele14(21, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(21, 24, Chr(CostArea4));
  ColoSeleUpdateColoSele11(21, 1, 21, 23, CostArea5);
  ColoSeleUpdateColoSele14(1, 0, Chr(ModeArea6)+' TERMINATE '+Chr(ModeArea5));
  CostArea99 := InfoArea14;
  ColoSeleUpdateColoSele10(2, 0, 12, 0, InfoArea14);
  ColoSeleUpdateColoSele14(2, 2, 'Video adapter');
  ColoSeleUpdateColoSele14(2, 4, 'Hercules (720x348)');
  ColoSeleUpdateColoSele14(2, 5, 'CGA      (640x200)');
  ColoSeleUpdateColoSele14(2, 6, 'EGA      (640x350)');
  ColoSeleUpdateColoSele14(2, 7, 'MCGA     (640x480)');
  ColoSeleUpdateColoSele14(2, 8, 'VGA      (640x480)');
  ColoSeleUpdateColoSele14(2, 9, 'VESA');
  ColoSeleUpdateColoSele10(1, ColoArea + 4, 20, ColoArea + 4, InfoArea15);
  TermScrUpdateTermScr2;
  ColoSeleUpdateColoSele14(23, 2, 'Multitasker');
  for WritArea38Index := 1 to 7 do
  begin
    ColoSeleUpdateColoSele14(23, WritArea38 + 3, GetTimeSlic(WritArea38));
  end;
  if ScrArea18View > 0 then
  begin
    ColoSeleUpdateColoSele10(22, ScrArea18View + 3, 35, ScrArea18View + 3, InfoArea15);
  end;
  if (ScrArea18Value in [2, 3, 5]) and (ScrArea19Word <> 0) then
  begin
    ColoSeleUpdateColoSele14(32, ScrArea18View + 3, StriMessGetStriMess2(ScrArea20)+ScrArea33Text+StriMessGetStriMess3(
  ScrArea19, 2));
    ColoSeleUpdateColoSele10(32, ScrArea18View + 3, 35, ScrArea18View + 3, InfoArea15);
  end;
  ColoSeleUpdateColoSele14(24, 20, 'Screen CPS');
  ColoSeleUpdateColoSele9(24, 20, InfoArea15);
  ColoSeleUpdateColoSele14(38, 2, 'Processor');
  for WritArea38Index := 0 to 10 do
  begin
    ColoSeleUpdateColoSele14(38, WritArea38 + 4, CpuProbeGetCpuProbe8(WritArea38Value));
  end;
  if (CpuPAreaWord <> 65535) and (ScrArea18Value <> 1) then
  begin
    ColoSeleUpdateColoSele10(37, CpuPAreaWord + 4, 47, CpuPAreaWord + 4, InfoArea15);
  end;
  ColoSeleUpdateColoSele14(38, 15, 'Cache');
  ColoSeleUpdateColoSele9(38, 15, InfoArea15);
  ColoSeleUpdateColoSele14(50, 1, 'Terminate        '+PhonArea14);
  ColoSeleUpdateColoSele14(50, 2, 'Online time');
  ColoSeleUpdateColoSele14(50, 3, 'Date');
  ColoSeleUpdateColoSele14(50, 4, 'Time');
  ColoSeleUpdateColoSele14(50, 5, 'Operating system');
  if (Lo(DosVersion) >= 20) and (Hi(DosVersion) >= 30) then
  begin
    ColoSeleUpdateColoSele14(67, 5, 'OS/2 '+StriMessGetStriMess2(Hi(DosVersion) div 10)+ScrArea33Text+
  StriMessGetStriMess3(Hi(DosVersion) mod 10, 2));
  end
  else if Lo(DosVersion) >= 20 then
  begin
    ColoSeleUpdateColoSele14(67, 5, 'OS/2 '+StriMessGetStriMess2(Lo(DosVersion) div 10)+ScrArea33Text+
  StriMessGetStriMess3(Hi(DosVersion), 2));
  end
  else
  begin
    ColoSeleUpdateColoSele14(67, 5, 'DOS  '+StriMessGetStriMess2(Lo(DosVersion))+ScrArea33Text+StriMessGetStriMess3(Hi(
  DosVersion), 2));
  end;
  ColoSeleUpdateColoSele14(50, 6, 'FILES=           '+StriMessGetStriMess2(RunCpuProbe4));
  if (CpuPAreaWord <> 65535) and (CpuPAreaWord <> 1) and (ScrArea18Value <> 1) then
  begin
    ColoSeleUpdateColoSele14(50, 7, 'CPU speed ');
    RunCpuProbe7(Value7, Value8);
    ColoSeleUpdateColoSele14(67, 7, StriMessGetStriMess2(Num4)+ScrArea33Text+StriMessGetStriMess2(Dispatch5)+' MHz');
  end;
  ColoSeleUpdateColoSele14(50, 8, 'Speed index');
  ColoSeleUpdateColoSele14(50, 9, 'MSCDEX (CD-ROM)');
  if ScrArea15Value <> 0 then
  begin
    if ScrArea16Word = 0 then
    begin
      ColoSeleUpdateColoSele14(67, 9, '<2.00');
    end
    else
    begin
      ColoSeleUpdateColoSele14(67, 9, StriMessGetStriMess2(ScrArea17)+ScrArea33Text+StriMessGetStriMess3(ScrArea16, 2));
    end;
  end
  else
  begin
    ColoSeleUpdateColoSele14(67, 9, 'No');
  end;
  ColoSeleUpdateColoSele14(50, 10, 'Mouse');
  if MousArea8 <> 0 then
  begin
    ColoSeleUpdateColoSele14(67, 10, 'Installed');
  end
  else
  begin
    ColoSeleUpdateColoSele14(67, 10, 'None');
  end;
  ColoSeleUpdateColoSele14(50, 11, 'Biosdate         '+CpuPArea2);
  ColoSeleUpdateColoSele14(50, 12, 'IBM PS/2         '+StriMessGetStriMess28(PhonArea25));
  ColoSeleUpdateColoSele14(50, 13, 'SHARE.EXE        '+StriMessGetStriMess28(ScrArea4));
  ColoSeleUpdateColoSele14(50, 14, 'SuperStor        '+StriMessGetStriMess28(ScrArea5));
  ColoSeleUpdateColoSele14(50, 15, 'Stacker          No');
  if ScrArea13Word <> 0 then
  begin
    ColoSeleUpdateColoSele14(67, 15, StriMessGetStriMess2(ScrArea14)+ScrArea33Text+StriMessGetStriMess3(ScrArea13, 2));
  end;
  ColoSeleUpdateColoSele14(50, 16, 'DoubleSpace      '+StriMessGetStriMess28(ScrArea6Value));
  ColoSeleUpdateColoSele14(50, 17, 'Co-processor     '+StriMessGetStriMess28(CpuPArea9Value));
  ColoSeleUpdateColoSele14(50, 18, 'Code page        '+StriMessGetStriMess2(PbSeArea4));
  ColoSeleUpdateColoSele14(50, 19, 'IPX              '+StriMessGetStriMess28(ScrArea12Value));
  ColoSeleUpdateColoSele14(50, 20, 'Screen segment   $'+DosUti29GetDosUti292(VideoSeg));
  ColoSeleUpdateColoSele14(50, 21, '4DOS             No');
  if ScrArea10Word <> 0 then
  begin
    ColoSeleUpdateColoSele14(67, 21, StriMessGetStriMess2(ScrArea10)+ScrArea33Text+StriMessGetStriMess3(ScrArea11, 2));
  end;
  ColoSeleUpdateColoSele14(50, 22, 'XMS Free         0kb');
  ColoSeleUpdateColoSele14(50, 23, 'EMS Free         0kb');
  if (GetXmsCall <> 0) and (XmsCallGetXmsCall(WritArea38Value, SetuArea9Value) = 0) then
  begin
    ColoSeleUpdateColoSele14(67, 22, StriMessGetStriMess2(WritArea38)+'kb');
  end;
  if DetectEms <> 0 then
  begin
    ColoSeleUpdateColoSele14(67, 23, StriMessGetStriMess2(EmsProbeGetEmsProbe2 shl 4)+'kb');
  end;
  ColoSeleUpdateColoSele10(67, 1, 78, 23, InfoArea15);
  ColoSeleUpdateColoSele14(2, 11, 'Sound (Test)');
  ColoSeleUpdateColoSele9(9, 11, InfoArea15);
  ColoSeleUpdateColoSele14(2, 13, 'Adlib');
  ColoSeleUpdateColoSele14(2, 14, 'Soundblaster');
  if (SounArea12 <> 0) and (ScrArea3 = 0) then
  begin
    ColoSeleUpdateColoSele10(2, 13, 6, 13, InfoArea15);
  end;
  if ScrArea3 <> 0 then
  begin
    ColoSeleUpdateColoSele14(15, 14, '$'+Copy(DosUti29GetDosUti292(ScrArea3), 2, 3));
    ColoSeleUpdateColoSele10(2, 14, 18, 14, InfoArea15);
  end;
  if ScrArea9Value <> 0 then
  begin
    ColoSeleUpdateColoSele14(2, 17, 'HyperDisk');
    ColoSeleUpdateColoSele10(2, 17, 10, 17, InfoArea15);
  end
  else
  begin
    ColoSeleUpdateColoSele14(2, 17, 'DiskCache');
    if ScrArea7Word <> 0 then
    begin
      ColoSeleUpdateColoSele10(2, 17, 10, 17, InfoArea15);
      ColoSeleUpdateColoSele14(16, 17, StriMessGetStriMess2(ScrArea8)+ScrArea33Text+StriMessGetStriMess3(ScrArea7, 2));
      CpuProbeCallDos(Value9, vCb, Value10, Value11);
      CostArea99 := InfoArea14;
      if (Total<>1) or (Num3<>1) then
      begin
        ColoSeleUpdateColoSele14(2, 18, 'Hits   '+StriMessGetStriMess(Total, 11));
        ColoSeleUpdateColoSele14(2, 19, 'Misses '+StriMessGetStriMess(Num3, 11));
        if Total + Num3<>0 then
        begin
          ColoSeleUpdateColoSele14(2, 20, '% Hits '+StriMessGetStriMess(Total * 100 div (Total + Num3), 11));
        end;
      end;
      ColoSeleUpdateColoSele14(2, 21, 'Size   '+StriMessGetStriMess(Dispatch3, 11));
      ColoSeleUpdateColoSele14(2, 22, 'Windows'+StriMessGetStriMess(Dispatch4, 11));
    end;
  end;
  CostArea99 := InfoArea15;
  ScrArea24Value := 0;
  if DownArea16 = 0 then
  begin
    ColoSeleUpdateColoSele14(67, 2, 'Offline');
  end;
  DosUti28ReadTimeDosUti28(8);
  LastKey := 0;                                                       { Check the keyboard input. }
  repeat
    if KeyReady <> 0 then
    begin
      LastKey := GetDosUti27;
      if DosUti26GetDosUti2619(LastKey) = 83 then
      begin
        ColoSeleUpdateColoSele14(22, 21, StriMessGetStriMess11(GetTermScr, 12));
        LastKey := 0;
      end
      else if DosUti26GetDosUti2619(LastKey) = 84 then
      begin
        UpdateSound;
        LastKey := 0;                                                 { Check the keyboard input. }
      end
      else if DosUti26GetDosUti2619(LastKey) = 67 then
      begin
        if CpuPArea >= 8 then
        begin
          if ScrArea18Value <> 0 then
          begin
            TermKeysUpdateTermKeys8('Does not work under a multitasker', 1);
          end
          else
          begin
            WritArea38 := DialogsGetDialogs13('Change internal processor cache', 'On', 'Off', 'Exit', 3, 3);
            if WritArea38 = 1 then
            begin
              CpuProbeUpdateCpuProbe10;
            end
            else if WritArea38 = 2 then
            begin
              CpuProbeUpdateCpuProbe11;
            end;
          end;
        end
        else
        begin
          TermKeysUpdateTermKeys8('Not available', 1);
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    end;
    if ScrArea24<>DosUti28ReadTimeDosUti283 then
    begin
      if DownArea16 <> 0 then
      begin
        ColoSeleUpdateColoSele14(67, 2, GetDosUti28(1));
      end;
      ColoSeleUpdateColoSele14(67, 3, StriMessGetStriMess12(ReadDateDosUti28, [32])+' ');
      ColoSeleUpdateColoSele14(67, 4, DosUti28ReadTimeDosUti283);
      ScrArea24View := DosUti28ReadTimeDosUti283;
    end;
    if KeyReady = 0 then
    begin
      Addr := TermKeysGetTermKeys16;
      if KeyReady = 0 then
      begin
        ColoSeleUpdateColoSele14(67, 8, StriMessGetStriMess2(Addr div 10)+ScrArea33Text+StriMessGetStriMess2(Addr mod 10)+
  '  ');
      end;
    end;
    TimeSlicUpdateTimeSlic;
  until LastKey = 27;                                                 { Check the keyboard input. }
  DosUti26UpdateDosUti2610;
  ColoSeleUpdateColoSele28;
end;

{$F+}
function TermScrFindDirectory(Arg2: TStr128): Byte;
var
  Value19: Byte absolute Arg2;
  Temp13: TFields absolute Arg2;
  Temp14: TFields2 absolute Arg2;
begin
  TermScrFindDirectory := 0;
  if Value19 <> 0 then
  begin
    if (Value19 > 1) and (Temp13.v = 58) and (Temp14.v in [65..90]) and (DiskSize(Temp14.v -
64)=-1) then
    begin
      TermKeysUpdateTermKeys8('Drive not found', 1);
    end
    else
    begin
      { Start the directory search. }
      FindFirst(StriMessGetStriMess38(Arg2)+'*.*', 32, SearchRec(ModeArea76View));
      if (DosStatus = 0) or (DosStatus = 18) then
      begin
        TermScrFindDirectory := 1;
      end
      else if DialogsGetDialogs11('Directory not found, try to create ?', 0, 1) <> 0 then
      begin
        if ClosRe10GetClosRe105(Arg2) <> 0 then
        begin
          TermScrFindDirectory := 1;
        end
        else
        begin
          TermKeysUpdateTermKeys8('Could not create directory', 1);
        end;
      end;
    end;
  end
  else
  begin
    TermScrFindDirectory := 1;
  end;
end;

{$F+}
function TermScrGetTermScr(var Arg3; Arg4: Byte; Arg: Byte; Arg2: Byte): Byte;
var
  Temp15: TStr128;
  Addr4: Pointer;
  Dispatch36: TStr13;
  Value20: Byte;
  Temp16: TByteArray1;
  Value21: Byte absolute Temp15;
  Temp17: TFields absolute Temp15;
  Temp18: TFields2 absolute Temp15;
  Temp19: TItems absolute Temp15;
  Temp20: TStr12 absolute Dispatch36;
  {$F+}
  procedure TermScrFindFile(InnerArg4: TStr128);
  var
    Temp21: TByteArray44;
    Temp22: TByteArray43 absolute Temp21;
    Temp23: TFields3 absolute Temp21;
    Temp24: TFields4 absolute Temp21;
  begin
    ColoSeleUpdateColoSele16(2, 2, ModeArea44, StriMessClearStriMess(Copy(InnerArg4, 1, 70), 70));
    { Start the directory search. }
    FindFirst(InnerArg4+'\'+Dispatch36, 39, SearchRec(ModeArea76View));
    while DosStatus = 0 do
    begin
      if Value20 < 20 then
      begin
        Inc(Value20);
        PFields2(Addr4)^[Value20] := InnerArg4+'\'+ClosArea143Text;
        ColoSeleUpdateColoSele16(2, Value20 + 3, CostArea22, PFields2(Addr4)^[Value20]);
      end
      else
      begin
        for WritArea38Index := 1 to 19 do
        begin
          PFields2(Addr4)^[WritArea38] := PFields2(Addr4)^[WritArea38 + 1];
        end;
        PFields2(Addr4)^[Value20] := InnerArg4+'\'+ClosArea143Text;
        ColoSeleUpdateColoSele33(1, 2, 4, 70, 23, 1, CostArea21);
        ColoSeleUpdateColoSele16(2, Value20 + 3, CostArea22, PFields2(Addr4)^[Value20]);
      end;
      FindNext(SearchRec(ModeArea76View));                            { Continue the directory search. }
    end;
    FindFirst(InnerArg4+'\*.*', 63, SearchRec(Temp22));
    while (DosStatus = 0) and (KeyReady = 0) do
    begin
      if Length(InnerArg4+'\'+Temp23.v) > 129 then
      begin
        Break;
      end;
      if (Temp23.v<>'.') and (Temp23.v<>'..') and (Temp24.v and 16 = 16) then
      begin
        TermScrFindFile(InnerArg4+'\'+Temp23.v);
      end;
      FindNext(SearchRec(Temp22));                                    { Continue the directory search. }
    end;
  end;

begin
  Temp15 := String(Arg3);
  GetMem(Addr4, 2580);
  TermScrGetTermScr := 1;
  if Value21 <> 0 then
  begin
    if (Value21 > 1) and (Temp17.v = 58) and (Temp18.v in [65..90]) and (DiskSize(Temp18.v - 64)=-1)
then
    begin
      TermKeysUpdateTermKeys8('Drive not found', 1);
      TermScrGetTermScr := 0;
    end
    else
    begin
      Assign(ImpoArea17, Temp15);                                     { Associate the file with its DOS name. }
      ClosArea71 := FileMode;
      FileMode := 192;
      Reset(ImpoArea17, 128);
      FileMode := ClosArea71;
      KeysArea22 := IOResult;
      if KeysArea22 = 0 then
      begin
        Close(ImpoArea17);
        KeysArea22 := IOResult;
      end;
      if (KeysArea22Value in [2, 3]) and (Arg2 = 0) then
      begin
        TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
      end
      else if (KeysArea22Value in [2, 3, 18]) and (Arg2 <> 0) then
      begin
        WritArea38 := Value21;
        while (WritArea38 > 1) and not (Temp19[WritArea38 - 1] in [58, 92]) do
        begin
          Dec(WritArea38);
        end;
        Temp20 := Copy(Temp15, WritArea38, 255);                      { Extract the required part of the string. }
        LogCArea2Text := Copy(Temp15, 1, WritArea38 - 1);
        Value20 := 0;
        FindFirst(Temp15, 32, SearchRec(ModeArea76View));
        while (DosStatus = 0) and (Value20 < 20) do
        begin
          Inc(Value20);
          PFields2(Addr4)^[Value20] := LogCArea2Text+ClosArea143Text;
          FindNext(SearchRec(ModeArea76View));
        end;
        ClosArea72 := 1;
        if (Arg <> 0) and (Value20 = 0) then
        begin
          ClosArea72 := DialogsGetDialogs11('File not found. Scan drives for matches', 0, 1);
        end;
        if ClosArea72 <> 0 then
        begin
          if Value20 = 1 then
          begin
            Temp15 := PString(Addr4)^;
            DosUti26UpdateDosUti2610;
          end
          else
          begin
            WriteMemory(1, 1, ScreenCols, 25, CostArea20, CostArea21, 3, 0, HostArea15,
' File finder: Space=Next drive, Return=Select, ESC=Abort ');
            ColoSeleUpdateColoSele22;
            ColoSeleUpdateColoSele14(2, 1, 'Searching for: ');
            ColoSeleUpdateColoSele16(17, 1, CostArea22, Dispatch36);
            if Value20 = 0 then
            begin
              if (LogCArea2 = 0) or (ImpoArea2 <> 58) then
              begin
                LogCArea2Text := PhonArea17;
              end;
              FileArea50 := CostArea8;
              TermScrFindFile(Copy(LogCArea2Text, 1, 2));
              if KeyReady <> 0 then
              begin
                LastKey := GetDosUti27;                               { Check the keyboard input. }
              end;
              FidoArea4 := 66;
              while (FidoArea4 < 90) and (LastKey <> 13) and (LastKey <> 27) do
              begin
                if KeyReady <> 0 then
                begin
                  LastKey := GetDosUti27;
                end;
                FidoArea4 := FidoArea4 + 1;
                WritArea41 := FidoArea4 - 64;
                WritArea42 := Longint(1) shl WritArea41;
                if (FileArea50 <> FidoArea4) and (ScrArea34 and WritArea42<>0) and (DiskSize(FidoArea4 - 64)<>-1) then
                begin
                  TermScrFindFile(Chr(FidoArea4)+':');
                end;
              end;
            end
            else if Value20 > 1 then
            begin
              for WritArea38 := 1 to Value20 do
              begin
                ColoSeleUpdateColoSele14(2, WritArea38 + 3, PFields2(Addr4)^[WritArea38]);
              end;
            end;
            if Value20 = 0 then
            begin
              if LastKey <> 27 then                                   { Check the keyboard input. }
              begin
                TermKeysUpdateTermKeys8('Could not find file', 1);
              end;
              TermScrGetTermScr := 0;
            end
            else if Value20 = 1 then
            begin
              Temp15 := PString(Addr4)^;
              DosUti26UpdateDosUti2610;
            end
            else
            begin
              DosUti26UpdateDosUti2610;
              ClosArea71 := 1;
              { Allow for the width of the current screen. }
              LastKey := DosUti26ClearDosUti26(4, Value20, ClosArea71, CostArea23, 2, ScreenCols - 3, 0);
              if LastKey <> 27 then
              begin
                Temp15 := PFields2(Addr4)^[ClosArea71];
              end
              else
              begin
                TermScrGetTermScr := 0;
              end;
            end;
            ColoSeleUpdateColoSele28;
          end;
        end
        else
        begin
          TermScrGetTermScr := 0;
        end;
      end
      else if KeysArea22 <> 0 then
      begin
        TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
        TermScrGetTermScr := 0;
      end;
    end;
  end;
  TStr128(Arg3) := Copy(Temp15, 1, Arg4);                             { Extract the required part of the string. }
  FreeMem(Addr4, 2580);
end;

{$F+}
procedure TermScrUpdateKeyboard;
begin
  LogCArea2Text := DialogsGetDialogs19('Lock keyboard');
  if (LastKey = 13) and (LogCArea2 <> 0) then
  begin
    WriteMemory(CentreCol - 9, 7, CentreCol + 9, 11, 112, 112, 3, 2, 112, '');
    ColoSeleUpdateColoSele22;
    ColoSeleUpdateColoSele14(2, 2, 'Keyboard locked');
    DosUti28ReadTimeDosUti28(6);
    repeat
      GetDosUti27;
      DownArea23Text := DialogsGetDialogs19('Unlock keyboard');
      { Check the keyboard input. }
      if (LastKey = 13) and (DownArea23 <> 0) and (LogCArea2Text<>DownArea23Text) then
      begin
        for SetuArea9Index := 1 to 3 do
        begin
          for WritArea38Index := 1200 downto 800 do
          begin
            RunSoundQ3(WritArea38);
            WaitMillis(2);
            RunSoundQ3(1300 - WritArea38);
            WaitMillis(2);
          end;
        end;
        SoundQUpdateSoundQ18;
      end;
      DosUti26UpdateDosUti2610;
    until LogCArea2Text=DownArea23Text;
    ColoSeleUpdateColoSele28;
  end;
end;

{$F+}
procedure TermScrUpdateTermScr6;
  {$F+}
  procedure SetData;
  var
    Value4: Word;
    Temp2: Word;
    Temp25: TByteArray130;
    Temp26: TByteArray256;
    Temp27: TByteArray1;
    Temp28: TByteArray1;
    Temp29: TFile absolute Temp25;
    Num5: Word absolute Temp28;
    Value22: Byte absolute Temp26;
    Temp30: TItems absolute Temp27;
  begin
    ChangeClosRes9(2);
    if LogCArea2 <> 0 then
    begin
      Assign(Temp29, LogCArea2Text);                                  { Associate the file with its DOS name. }
      Reset(Temp29, 1);
      if IOResult = 0 then
      begin
        Num5 := DialogsGetDialogs13('Select speed', 'Slowest', 'Medium', 'Fastest', 0, 1);
        if Num5 <> 0 then
        begin
          DosUti28ReadTimeDosUti28(6);
          LastKey := 0;
          repeat
            BlockRead(Temp29, Value22, 256, Value4);                  { Read the next block. }
            for Temp2 := 1 to Value4 do
            begin
              WritArea79(Temp30[Temp2]);
              WritReseUpdateScroll;
              if Num5 = 1 then
              begin
                WaitMillis(5);
              end
              else if Num5 = 2 then
              begin
                WaitMillis(2);
              end;
            end;
            if KeyReady <> 0 then
            begin
              LastKey := GetDosUti27;                                 { Check the keyboard input. }
            end;
          until (LastKey = 27) or (Value4 = 0) or (Value4 <> 256);
          if LastKey <> 27 then
          begin
            TermKeysUpdateTermKeys9('Data pumped through in '+StriMessGetStriMess2(DosUti28GetDosUti28(6))+' seconds', 50,
  1);
          end;
        end;
        Close(Temp29);
        KeysArea22 := IOResult;
      end;
    end;
  end;

  {$F+}
  procedure TermScrUpdateTermScr5;
  var
    Value4: Word;
    Temp31: TByteArray14;
    Idx: Integer absolute Value4;
    Value23: Byte absolute Value4;
    Temp32: TItems absolute Temp31;
    {$F+}
    function GetWait(cC: Byte; var Temp33): Byte;
    var
      Temp34: TByteArray1;
    begin
      GetWait := 0;
      WritReseUpdateDial('ATS'+StriMessGetStriMess2(cC)+'?'+#13, 0);
      UpdateDosUti28(10);
      DosUti28ReadTimeDosUti28(6);
      LogCArea2 := 0;
      DownArea23 := 0;
      ClosArea72 := 0;
      ImpoArea := 0;
      repeat
        if GetWritRese(FidoArea4) <> 0 then
        begin
          if FidoArea4 in [48..57] then
          begin
            LogCArea2Text := LogCArea2Text+Chr(FidoArea4);
            ClosArea72 := 1;
          end
          else if (ClosArea72 <> 0) and not (FidoArea4 in [48..57]) then
          begin
            ImpoArea := 1;
          end;
        end;
      until (ImpoArea <> 0) or (DosUti28GetDosUti28(6)>3) or (KeyReady <> 0);
      if KeyReady <> 0 then
      begin
        SetuArea9 := GetDosUti27;
      end;
      if ImpoArea <> 0 then
      begin
        GetWait := 1;
        Word(Temp33) := Word(StriMessGetStriMess5(LogCArea2Text));
      end;
    end;

  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 27, 1, CentreCol + 27, 21, CostArea20, CostArea21, 3, 1, HostArea15, ' S-registers ');
    ColoSeleUpdateColoSele22;
    ColoSeleUpdateColoSele14(2, 1, 'Reg Default Current Command');
    ColoSeleUpdateColoSele14(2, 3, 'S0        0         Rings to answer');
    ColoSeleUpdateColoSele14(2, 4, 'S1        0         Ring counter');
    ColoSeleUpdateColoSele14(2, 5, 'S2       43         Escape code (ASCII 0-127)');
    ColoSeleUpdateColoSele14(2, 6, 'S3       13         Carriage return (ASCII 0-127)');
    ColoSeleUpdateColoSele14(2, 7, 'S4       10         Line feed (ASCII 0-127)');
    ColoSeleUpdateColoSele14(2, 8, 'S5        8         Backspace (ASCII 0-33)');
    ColoSeleUpdateColoSele14(2, 9, 'S6        2         Wait period for dialtone');
    ColoSeleUpdateColoSele14(2, 10, 'S7       30         Wait for ring-back/carrier');
    ColoSeleUpdateColoSele14(2, 11, 'S8        2         Comma pause time');
    ColoSeleUpdateColoSele14(2, 12, 'S9        6         Carrier recognize wait');
    ColoSeleUpdateColoSele14(2, 13, 'S10       7         Carrier loss wait');
    ColoSeleUpdateColoSele14(2, 14, 'S11      70         Reserved (Dial speed)');
    ColoSeleUpdateColoSele14(2, 15, 'S12      50         Escape code guard time');
    ColoSeleUpdateColoSele14(2, 17, 'S?');
    ColoSeleUpdateColoSele14(2, 19, 'Save in modem');
    CostArea99 := CostArea22;
    WritReseUpdateDial('ATE0'#13, 0);
    UpdateDosUti28(50);
    DosUti24UpdateDosUti2412(WritArea15);
    for Idx := 0 to 12 do
    begin
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;                                       { Check the keyboard input. }
      end;
      if LastKey = 27 then
      begin
        Value4 := 12;
      end
      else
      begin
        if GetWait(Value23, DownArea21Value) <> 0 then
        begin
          Temp32[Value4] := DownArea21Value;
          ColoSeleUpdateColoSele14(18, Value4 + 3, StriMessGetStriMess(Temp32[Value4], 3));
        end;
        DosUti24UpdateDosUti2412(WritArea15);
        UpdateDosUti28(20);
        while GetWritRese(FileArea50) <> 0 do
        begin
        end;
      end;
    end;
    DosUti24UpdateDosUti2412(WritArea15);
    DownArea23 := 0;
    ClosArea71 := 1;
    repeat
      ScrArea26 := 0;
      ScrArea27 := 0;
      DosUti26UpdateDosUti2611('TERMINAT.HLP', '^hAlt-M^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(3, 17, ClosArea71, CostArea23, 2, 5, 0);
      if LastKey = 13 then
      begin
        if ClosArea71 = 15 then
        begin
          DownArea21Word := 0;
          if DosUti26GetDosUti2614(18, 17, CostArea22, SetuArea17, 3, 999, DownArea21Value) = 13 then
          begin
            if GetWait(DownArea21Value, DownArea21Value) <> 0 then
            begin
              ColoSeleUpdateColoSele14(22, 17, '= '+StriMessGetStriMess(DownArea21Word, 3));
            end
            else
            begin
              ColoSeleUpdateColoSele14(18, 17, '            ');
            end;
          end;
        end
        else if ClosArea71 = 17 then
        begin
          DownArea23Text := 'AT&W'#13;
          SetuArea9 := WritReseGetWritRese2(18, 19, 30, DownArea23Text);
        end
        else
        begin
          DownArea21Word := Temp32[ClosArea71 - 1];
          SetuArea9 := DosUti26GetDosUti2614(18, ClosArea71 + 2, CostArea22, SetuArea17, 3, 999, DownArea21Value);
          WritReseUpdateDial('ATS'+StriMessGetStriMess2(ClosArea71 - 1)+'='+StriMessGetStriMess2(DownArea21Word)+#13, 0);
          UpdateDosUti28(50);
          DosUti24UpdateDosUti2412(WritArea15);
          if GetWait(ClosArea71 - 1, DownArea21Value) <> 0 then
          begin
            Temp32[ClosArea71 - 1] := DownArea21Value;
          end;
          ColoSeleUpdateColoSele14(18, ClosArea71 + 2, StriMessGetStriMess(Temp32[ClosArea71 - 1], 3));
        end;
      end;
    until LastKey = 27;                                               { Check the keyboard input. }
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
    WritReseUpdateDial('ATE1'#13, 0);
    UpdateDosUti28(25);
    if DownArea23 <> 0 then
    begin
      WritReseUpdateDial(DownArea23Text, 0);
      UpdateDosUti28(25);
    end;
    DosUti24UpdateDosUti2412(WritArea15);
  end;

  {$F+}
  procedure TermScrWritePhone;
  var
    Value3: Byte;
    Value4: Byte;
    Temp2: Word;
    Value24: Byte;
  begin
    Value24 := ScrArea35;
    ScrArea35 := 1;
    if ScrArea37Value = 0 then
    begin
      ScrArea37 := 'ATM0S0=0S7=1^M';
    end;
    WriteMemory(CentreCol - 30, 2, CentreCol + 30, 20, CostArea20, CostArea21, 3, 1, HostArea15, ' Auto pickup phone ');
    ColoSeleUpdateColoSele16(0, 3, CostArea20, Chr(CostArea6)+ClearStriMess(InfoArea, 59)+Chr(CostArea7));
    ColoSeleUpdateColoSele15(19, 0, Chr(CostArea3)+Chr(CostArea5)+Chr(CostArea5)+#193);
    ColoSeleUpdateColoSele16(2, 1, CostArea21, 'Start');
    ColoSeleUpdateColoSele14(2, 2, 'Init string');
    ColoSeleUpdateColoSele16(21, 2, CostArea22, ScrArea37);
    LastKey := 0;                                                     { Check the keyboard input. }
    Value4 := 1;
    repeat
      DosUti26UpdateDosUti2611('TERMINAT.HLP', '^hPrivacy Insurance^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      LastKey := DosUti26ClearDosUti26(1, 2, Value4, CostArea23, 1, 18, 0);
      if LastKey = 13 then
      begin
        if Value4 = 1 then
        begin
          Randomize;
          Temp2 := 0;
          WriteMemory(CentreCol - 28, 6, CentreCol + 28, 19, CostArea20, CostArea21, 0, 0, HostArea15, '');
          repeat
            WritReseUpdateDial(ScrArea37, 0);
            Value3 := Random(5) + 1;
            {$I+}WriteLn(#13#10'Next call will be answered on ring '+StriMessGetStriMess2(Value3));
            ClosArea72 := 0;
            while (KeyReady = 0) and (ClosArea72 = 0) do
            begin
              while GetWritRese(FileArea50) <> 0 do
              begin
                Write(Chr(FileArea50));                               { Send the next part of the output. }
              end;
              if WritReseGetRing <> 0 then
              begin
                Dec(Value3);
                if Value3 = 0 then
                begin
                  DrawDialogsCall(LogCArea2Text);
                  ClosArea72 := 1;
                  DialogsUpdateCarrier2(1);
                end;
                WritReseClearWritRese;
              end;
            end;
            if KeyReady <> 0 then
            begin
              LastKey := GetDosUti27;                                 { Check the keyboard input. }
            end;
          until LastKey = 27;
          ColoSeleUpdateColoSele28;
          DialogsUpdateCarrier3(ModeArea53, ModeArea67, 1);
        end
        else
        begin
          LastKey := DosUti26GetDosUti2611(21, 2, CostArea22, SetuArea17, 20, ScrArea37, AllCharsView);
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    ColoSeleUpdateColoSele28;
    ScrArea35 := Value24;
  end;

  {$F+}
  procedure TermScrReadSend;
  var
    Value3: Byte;
    Temp2: TByteArray3;
    Num2: Word;
    Num6: Word;
    Temp6: TStr13;
    Temp10: TStr25;
    Temp35: TStr25;
    Temp36: TStr25;
    Value25: Byte absolute Num6;
    Temp37: TStr12 absolute Temp36;
    Num7: Word absolute Temp2;
    Temp38: TFields19 absolute Temp36;
    Temp39: TStr12 absolute Temp35;
    Temp40: TFields19 absolute Temp35;
    Temp41: TStr12 absolute Temp10;
    Temp42: TFields19 absolute Temp10;
    Temp43: TStr12 absolute Temp6;
    Temp44: TFields20 absolute Temp36;
    Temp45: TFields20 absolute Temp35;
    Temp46: TFields20 absolute Temp10;
    Temp47: TItems5 absolute Temp36;
  begin
    UpdateDosUti31(CostArea53Word, Value25);
    Temp37 := StriMessGetStriMess3(Num7, 2)+'-'+StriMessGetStriMess3(Num2, 2)+'-'+StriMessGetStriMess3(Num6, 2);
    Temp38.v := StriMessGetStriMess3(Num6, 2)+'-'+StriMessGetStriMess3(Num2, 2)+'-'+StriMessGetStriMess3(Num7, 2);
    Temp39 := StriMessGetStriMess3(Num2, 2)+'-'+StriMessGetStriMess3(Num7, 2)+'-'+StriMessGetStriMess3(Num6, 2);
    Temp40.v := StriMessGetStriMess3(Num7, 2)+StriMessGetStriMess3(Num2, 2)+StriMessGetStriMess3(Num6, 2);
    Temp41 := StriMessGetStriMess3(Num6, 2)+StriMessGetStriMess3(Num2, 2)+StriMessGetStriMess3(Num7, 2);
    Temp42.v := StriMessGetStriMess3(Num2, 2)+StriMessGetStriMess3(Num7, 2)+StriMessGetStriMess3(Num6, 2);
    Temp43 := StriMessGetStriMess3(Num7, 2)+'-'+MonthAbbrevView[Num2]+'-19'+StriMessGetStriMess3(Num6, 2);
    DosUti26UpdateDosUti2611('TERMINAT.HLP', '^hAlt-M^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    Value3 := DialogsGetDialogs17('Send birthdate              ', 'DD-MM-YY      : '+Temp36, 'YY-MM-DD      : '+Temp44.v,
'MM-DD-YY      : '+Temp35, 'DDMMYY        : '+Temp45.v, 'YYMMDD        : '+Temp10, 'MMDDYY        : '+
Temp46.v, 'DD-Mon-YYYY   : '+Temp6, 0, ScrArea42);
    if Value3 > 0 then
    begin
      ScrArea42 := Value3;
      WritReseUpdateDial(Temp47[Value3], 0);
    end;
  end;

begin
  WriteMemory(2, 1, 30, 25, CostArea20, CostArea21, 3, 0, HostArea15, ' Miscellaneous functions ');
  ColoSeleUpdateColoSele16(0, 16, CostArea20, Chr(CostArea6)+ClearStriMess(InfoArea, 27)+Chr(CostArea7));
  CostArea99 := CostArea21;
  TermKeysUpdateTermKeys16(2, 1, 'M', 'Modem reset/Init device');
  TermKeysUpdateTermKeys16(2, 2, 'A', 'Answer call at once');
  TermKeysUpdateTermKeys16(2, 3, 'H', 'Hostmode (Alt-F8)');
  TermKeysUpdateTermKeys16(2, 4, 'F', 'Fax Manager (Alt-F12)');
  TermKeysUpdateTermKeys16(2, 5, 'R', 'Run Download Manager...');
  TermKeysUpdateTermKeys16(2, 6, 'K', 'Keyboard lock');
  TermKeysUpdateTermKeys16(2, 7, 'B', 'Blanker (screen)');
  TermKeysUpdateTermKeys16(2, 8, 'C', 'Choose char to send');
  TermKeysUpdateTermKeys16(2, 9, 'S', 'S-registers (read/write)');
  TermKeysUpdateTermKeys16(2, 10, 'T', 'Terminal mode simulation');
  TermKeysUpdateTermKeys16(2, 11, 'L', 'List of countries');
  TermKeysUpdateTermKeys16(2, 12, 'G', 'GMT & time zones');
  TermKeysUpdateTermKeys16(2, 13, 'P', 'Privacy Insurance');
  TermKeysUpdateTermKeys16(2, 14, 'D', 'Date of birth');
  TermKeysUpdateTermKeys16(2, 15, 'I', 'ISDN Fossil Menu');
  TermKeysUpdateTermKeys16(2, 17, '2', '25 lines');
  TermKeysUpdateTermKeys16(2, 18, '3', '30 lines');
  TermKeysUpdateTermKeys16(2, 19, '4', '43/50 lines');
  TermKeysUpdateTermKeys16(2, 20, 'V', 'V');
  TermKeysUpdateTermKeys16(2, 21, 'O', 'O');
  TermKeysUpdateTermKeys16(2, 22, 'E', 'E');
  TermKeysUpdateTermKeys16(2, 23, 'X', 'X');
  for WritArea38Index := 1 to 4 do
  begin
    ColoSeleUpdateColoSele14(4, WritArea38 + 19, ScrArea32View[WritArea38]);
  end;
  ModeArea3 := 0;
  ScrArea27 := 0;
  LogCArea2Text := 'MAHFRKBCSTLGPDI'#0'234VOEX';
  Move(CostArea8, CostArea9, LogCArea2);                              { Copy the data to the destination. }
  DosUti26UpdateDosUti2611('TERMINAT.HLP', '^hAlt-M^n');
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  LastKey := DosUti26ClearDosUti26(1, 23, ScrArea38, CostArea23, 1, 0, 0);
  ColoSeleUpdateColoSele28;
  if LastKey = 13 then
  begin
    case ScrArea38 of
      1:
        begin
          WritReseUpdateWritRese21;
          WritReseUpdateOpen(1);
          LastKey := ModemEdGetSend(ScrArea40, 1);                    { Check the keyboard input. }
          DownArea13 := 1;
          if LastKey = 13 then
          begin
            WritReseUpdateDial(PhonArea36View[ScrArea40], 0);
          end
          else if LastKey = 83 then
          begin
            DialogsUpdateCarrier3(1, 1, 1);
          end;
          DownArea13 := 0;
        end;
      2:
        begin
          WritReseUpdateDial(ModeArea63, 0);
        end;
      3:
        begin
          FileClosUpdateFileClos11;
        end;
      4:
        begin
          FileSendWriteFile;
        end;
      5:
        begin
          DosUti26UpdateDosUti2611('FILEPATH.HLP', 'Download manager^n');
          SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
          if DialogsGetDialogs11('Powerful function! Read Online Help first! Continue ?', 0, 1) <> 0 then
          begin
            SetDownload(1);
          end;
        end;
      6:
        begin
          TermScrUpdateKeyboard;
        end;
      7:
        begin
          TermScrUpdateTermScr7(1, 1);
        end;
      8:
        begin
          FileArea50 := 0;
          SetuArea9 := GetAscii(40, 2, CostArea23, CostArea20, CostArea22, HostArea15, FileArea50, 0);
          if SetuArea9 <> 27 then
          begin
            FaxCArea26(WritArea15, FileArea50);
          end;
        end;
      9:
        begin
          TermScrUpdateTermScr5;
        end;
      10:
        begin
          SetData;
        end;
      11:
        begin
          DialogsUpdateDialogs14;
        end;
      12:
        begin
          ZonesClearTime2;
        end;
      13:
        begin
          TermScrWritePhone;
        end;
      14:
        begin
          TermScrReadSend;
        end;
      15:
        begin
          OpenTime;
        end;
      17..23:
        begin
          if DownArea11 <> 0 then
          begin
            ColoSeleUpdateColoSele28;
          end;
          case ScrArea38 of
            17:
              begin
                ColoSeleUpdateColoSele4;
              end;
            18:
              begin
                ColoSeleUpdateColoSele5;
              end;
            19:
              begin
                ColoSeleUpdateColoSele6;
              end;
            20..23:
              begin
                if ScrArea38 = 10 then
                begin
                  DialogsUpdateSetup(1);
                end
                else
                begin
                  SetuArea9 := (ScrArea38 - 20) shl 2;
                  ClosArea72 := 0;
                  for WritArea38Index := 1 to 4 do
                  begin
                    if DialArea10View[WritArea38 + SetuArea9] <> 0 then
                    begin
                      ClosArea72 := 1;
                    end;
                  end;
                  if ClosArea72 <> 0 then
                  begin
                    ScrArea44Word := DialArea10View[SetuArea9 + 1];
                    DialArea58 := DialArea10View[SetuArea9 + 2];
                    DialArea59 := DialArea10View[SetuArea9 + 3];
                    WritArea127Word := DialArea10View[SetuArea9 + 4];
                    Intr(16, Registers(ScrArea44View));               { Call the Video BIOS. }
                  end;
                  if HostArea27 <> 0 then
                  begin
                    ColoSeleUpdateColoSele39(1);
                  end;
                end;
              end;
          end;
          WritArea38 := ScreenCols;
          ColoSeleUpdateColoSele3;
          if ScreenCols <> WritArea38 then                            { Allow for the width of the current screen. }
          begin
            WritArea75Ptr := nil;
            for SetuArea9 := 0 to MainArea8Word - 1 do
            begin
              PFields(SetuArea10Ptr)^[SetuArea9] := 32;
              PFields(BaudRatesPtr)^[SetuArea9] := KeysArea10;
            end;
          end;
          DialogsUpdateDialogs12;
          WritArea64Value := 0;
          DialogsUpdateDialogs13;
          WritArea90 := (ScreenRows - 1) shl 8 + ScreenCols - 1;      { Allow for the width of the current screen. }
          TermKeysUpdateTermKeys12;
          if DownArea11 <> 0 then
          begin
            DownArea11 := 0;
            TermScrUpdateAbort(0);
          end;
          if MousArea8 <> 0 then
          begin
            MousAsseUpdateMousAsse;
            MousAsseUpdateMousAsse5;
            MousAsseUpdateMousAsse4;
            MousAsseUpdateMousAsse15(1, 1, ScreenCols, ScreenRows);
          end;
          ColoSeleUpdateColoSele21;
          if KeysArea24 in [1..9, 12] then
          begin
            RunTermEmul11(0, 0);
          end;
        end;
    end;
  end;
  if LastKey <> 65535 then                                            { Check the keyboard input. }
  begin
    LastKey := 0;
  end;
end;

{$F+}
procedure SetHistory;
var
  Value5: Byte;
  Temp48: TStr80;
  Temp49: TStr79 absolute Temp48;
begin
  WriteMemory(1, 1, ScreenCols, 25, InfoArea7, InfoArea7, 0, 0, 0, '');
  ColoSeleUpdateColoSele16(1, 22, InfoArea7, #218+ClearStriMess(InfoArea, ScreenCols - 2)+#191);
  ColoSeleUpdateColoSele14(1, 23, Chr(CostArea5));
  ColoSeleUpdateColoSele14(ScreenCols, 23, Chr(CostArea5));
  ColoSeleUpdateColoSele14(1, 24, Chr(CostArea5));
  ColoSeleUpdateColoSele14(ScreenCols, 24, Chr(CostArea5));
  ColoSeleUpdateColoSele16(1, 25, InfoArea7, #192+ClearStriMess(InfoArea, ScreenCols - 2)+#217);
  ColoSeleUpdateColoSele16(CentreCol - 37, 23, InfoArea8, ('Return edit  Space send  L Load  S Sav'+
  'e  I Import desc.  C Clear    Esc Exit'));
  ColoSeleUpdateColoSele14(CentreCol - 37, 24, ('R Remove first word  Ins/Del  Alt-A Sm'+
  'artPad (Cursor-UP will recall strings)'));
  ColoSeleUpdateColoSele10(CentreCol - 37, 23, CentreCol - 32, 23, ScrArea30);
  ColoSeleUpdateColoSele10(CentreCol - 24, 23, CentreCol - 20, 23, ScrArea30);
  ColoSeleUpdateColoSele9(CentreCol - 12, 23, ScrArea30);
  ColoSeleUpdateColoSele9(CentreCol - 4, 23, ScrArea30);
  ColoSeleUpdateColoSele9(CentreCol + 4, 23, ScrArea30);
  ColoSeleUpdateColoSele9(CentreCol + 20, 23, ScrArea30);
  ColoSeleUpdateColoSele10(CentreCol + 31, 23, CentreCol + 33, 23, ScrArea30);
  ColoSeleUpdateColoSele9(CentreCol - 37, 24, ScrArea30);
  ColoSeleUpdateColoSele10(CentreCol - 16, 24, CentreCol - 10, 24, ScrArea30);
  ColoSeleUpdateColoSele10(CentreCol - 7, 24, CentreCol - 3, 24, ScrArea30);
  CostArea99 := InfoArea8;
  for WritArea38Index := 1 to 21 do
  begin
    ColoSeleUpdateColoSele14(1, WritArea38Value, DialArea9View2[WritArea38]);
  end;
  repeat
    ModeArea4 := 1;
    ModeArea40Count := 4980768;
    SetuArea15 := 4784211;
    ModeArea42 := 5374019;
    ModeArea43 := 22217042;
    EntrArea8Word := 286;
    DosUti26UpdateDosUti2611('TERMINAT.HLP', '^hAlt-F9^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Allow for the width of the current screen. }
    LastKey := DosUti26ClearDosUti26(1, 21, ScrArea39, CostArea23, 1, ScreenCols, 0);
    if LastKey = 286 then
    begin
      LastKey := 27;
      if ClosArea41 = 0 then
      begin
        DownArea9 := 286;
      end;
    end
    else if LastKey = 13 then
    begin
      CostArea2 := 0;
      { Allow for the width of the current screen. }
      LastKey := DosUti26GetDosUti2611(1, ScrArea39, InfoArea8, ScrArea30, ScreenCols - 1, DialArea9View2[ScrArea39],
  AllCharsView);
      CostArea2 := 1;
      LastKey := 0;
    end
    else if LastKey = 338 then
    begin
      for WritArea38 := 21 downto ScrArea39 do
      begin
        DialArea9View2[WritArea38] := DialArea9View2[WritArea38 - 1];
      end;
      DialArea9View[ScrArea39].v := 0;
      for WritArea38Index := 1 to 21 do
      begin
        ColoSeleUpdateColoSele14(1, WritArea38Value, StriMessClearStriMess(DialArea9View2[WritArea38], ScreenCols));
      end;
    end
    else if LastKey = 339 then
    begin
      for WritArea38 := ScrArea39 to 20 do
      begin
        DialArea9View2[WritArea38] := DialArea9View2[WritArea38 + 1];
      end;
      ScrArea28Value := 0;
      for WritArea38Index := 1 to 21 do
      begin
        ColoSeleUpdateColoSele14(1, WritArea38Value, StriMessClearStriMess(DialArea9View2[WritArea38], ScreenCols));
      end;
    end
    else if DosUti26GetDosUti2619(LastKey) = 76 then
    begin
      CostArea2 := 0;
      Temp49 := ScrArea36;
      ChangeClosRes9(2);
      if (LogCArea2 <> 0) and (DialogsGetDialogs11('Load '+StriHelpGetStriHelp5(LogCArea2Text)+' into history', 0, 1) <>
  0) then
      begin
        ScrArea36 := LogCArea2Text;
        if DialogsAssignFile2(1) <> 0 then
        begin
          CostArea99 := InfoArea8;
          for WritArea38Index := 1 to 21 do
          begin
            ColoSeleUpdateColoSele14(1, WritArea38Value, StriMessClearStriMess(DialArea9View2[WritArea38], ScreenCols));
          end;
          if (Temp48<>ScrArea36) and (DialogsGetDialogs11('Use this as history file', 0, 0) = 0) then
          begin
            ScrArea36 := Temp48;
          end;
        end;
      end;
      CostArea2 := 1;
      LastKey := 0;                                                   { Check the keyboard input. }
    end
    else if DosUti26GetDosUti2619(LastKey) = 83 then
    begin
      CostArea2 := 0;
      DownArea23Text := ScrArea36;
      if TermKeysGetTermKeys18(ScrArea36Value, ' Save history in file ', 0) <> 0 then
      begin
        DialogsSetClose5;
        if (DownArea23Text<>ScrArea36) and (DialogsGetDialogs11('Use this as history file', 0, 0) = 0) then
        begin
          ScrArea36 := DownArea23Text;
        end;
      end;
      CostArea2 := 1;
      LastKey := 0;                                                   { Check the keyboard input. }
    end
    else if DosUti26GetDosUti2619(LastKey) = 82 then
    begin
      DialArea9View2[ScrArea39] := StriMessGetStriMess16(StriMessGetStriMess30(DialArea9View2[ScrArea39], 1));
      ColoSeleUpdateColoSele14(1, ScrArea39, StriMessClearStriMess(DialArea9View2[ScrArea39], ScreenCols));
    end
    else if DosUti26GetDosUti2619(LastKey) = 67 then
    begin
      for WritArea38Index := 1 to 25 do
      begin
        DialArea9View[WritArea38].v := 0;
        ColoSeleUpdateColoSele14(1, WritArea38Value, StriMessClearStriMess(DialArea9View2[WritArea38], ScreenCols));
      end;
    end
    else if DosUti26GetDosUti2619(LastKey) = 73 then
    begin
      ChangeClosRes9(2);
      if LogCArea2 <> 0 then
      begin
        DownArea23Text := LogCArea2Text;
        Value5 := 0;
        { Associate the file with its DOS name. }
        Assign(LogCArea20, StriHelpGetStriHelp8(StriHelpGetStriHelp7(DownArea23Text))+'FILES.BBS');
        SetTextBuf(LogCArea20, SetuArea110Value, 4096);
        {$I-}Reset(LogCArea20);
        KeysArea22 := IOResult;
        if KeysArea22 <> 0 then
        begin
          Assign(LogCArea20, StriHelpGetStriHelp8(StriHelpGetStriHelp7(DownArea23Text))+'DESCRIPT.ION');
          {$I+}SetTextBuf(LogCArea20, SetuArea110Value, 4096);
          {$I-}Reset(LogCArea20);
          KeysArea22 := IOResult;
          Value5 := 1;
        end;
        if KeysArea22 = 0 then
        begin
          DownArea23Text := StriHelpGetStriHelp5(DownArea23Text);
          ClosArea72 := 0;
          LogCArea2 := 0;
          {$I+}while (Byte(Eof(LogCArea20)) = 0) and (Pos(DownArea23Text, StriHelpGetStriHelp12(LogCArea2Text)) = 0) do
          begin
            ReadLn(LogCArea20, LogCArea2Text);                        { Read through the end of the line. }
          end;
          if Pos(DownArea23Text, StriHelpGetStriHelp12(LogCArea2Text)) = 1 then
          begin
            if Value5 = 1 then
            begin
              DosUti26UpdateDosUti265(LogCArea2Text);
            end
            else
            begin
              for WritArea38Index := 1 to 25 do
              begin
                DialArea9View[WritArea38].v := 0;
              end;
              CostArea99 := CostArea22;
              WritArea38 := 0;
              { Check for the end of the file. }
              while (Byte(Eof(LogCArea20)) = 0) and (WritArea38 < 25) do
              begin
                if LogCArea2 <> 0 then
                begin
                  Inc(WritArea38);
                  DialArea9View2[WritArea38] := Copy(LogCArea2Text, 1, ScreenCols);
                end;
                ReadLn(LogCArea20, LogCArea2Text);
              end;
              for WritArea38Index := 1 to 25 do
              begin
                ColoSeleUpdateColoSele14(1, WritArea38Value, StriMessClearStriMess(DialArea9View2[WritArea38],
  ScreenCols));
              end;
            end;
          end;
          {$I-}Close(LogCArea20);
          KeysArea22 := IOResult;                                     { Check the file operation. }
        end;
      end;
      LastKey := 0;
    end;
  until (LastKey = 27) or (LastKey = 32);
  if LastKey = 32 then
  begin
    DosUti24UpdateDosUti249(WritArea15Ptr, DialArea9View2[ScrArea39]);
  end;
  ColoSeleUpdateColoSele28;
  LastKey := 0;                                                       { Check the keyboard input. }
end;

{$F+}
procedure TermScrUpdateAbort(Arg2: Byte);
begin
  WritReseClearWritRese;
  DownArea11Flag := DownArea11 = 0;
  if DownArea11 <> 0 then
  begin
    UpdateConnStri(1);
    if FileArea45 <> 0 then
    begin
      ColoArea36 := 0;
      PhonArea28 := 0;
    end;
    WriteMemory(1, 2, ScreenCols, ScreenRows - 3, CostArea20, CostArea21, 0, 0, 0, '');
    ColoSeleUpdateColoSele10(1, 2, ScreenCols, (ScreenRows - 4) shr 1, InfoArea16);
    ColoSeleUpdateColoSele10(1, (ScreenRows - 5) shr 1 + 2, ScreenCols, ScreenRows - 5, InfoArea17);
    CostArea99 := InfoArea7;
    ColoSeleUpdateColoSele13(1, 1, FrameBlanksValue, ScreenCols);
    ColoSeleUpdateColoSele13(1, (ScreenRows - 5) shr 1 + 1, FrameBlanksValue, ScreenCols);
    ColoSeleUpdateColoSele13(1, ScreenRows - 4, FrameBlanksValue, ScreenCols);
    ColoSeleUpdateColoSele16(CentreCol - 10, ScreenRows - 4, ScrArea30, ' Alt-Y to abort chat ');
    CostArea99 := InfoArea7;
    ColoSeleUpdateColoSele14(CentreCol - 27, (ScreenRows - 5) shr 1 + 1, Chr(ScrArea22)+' '#25' Local '#25' '+Chr(
  ScrArea21)+ClearStriMess(FrameBlanksValue, 5)+Chr(
ScrArea22)+' Split screen chat '+Chr(ScrArea21)+ClearStriMess(FrameBlanksValue, 5)+Chr(ScrArea22)+' '#24' Remote '#24' '+
  Chr(ScrArea21));
    ColoSeleUpdateColoSele10(CentreCol - 26, (ScreenRows - 5) shr 1 + 1, CentreCol - 16, (ScreenRows - 5) shr 1 + 1,
  InfoArea8);
    ColoSeleUpdateColoSele10(CentreCol + 18, (ScreenRows - 5) shr 1 + 1, CentreCol + 29, (ScreenRows - 5) shr 1 + 1,
  InfoArea8);
    ScrArea25Value := WritArea59;
    WritArea59 := 0;
    WritArea71 := 1;
    WritArea72 := 1;
    WritArea73 := 1;
    WritArea74 := 1;
    MoveCursor(1, 2);                                                 { Position the cursor in the window. }
    ColoArea12 := 0;
    if (Arg2 <> 0) and (DownArea50View[DosUArea45].v <> 0) then
    begin
      WritReseUpdateDial('**EMSI_CHTF5D4'#13, 0);
      DosUti28ReadTimeDosUti28(6);
      ClosArea72 := 0;
      while (DosUti28GetDosUti28(6)<2) and (ClosArea72 = 0) do
      begin
        while (GetWritRese(FileArea50) <> 0) and (DosUti28GetDosUti28(6)<3) do
        begin
          TimeSlicUpdateTimeSlic;
        end;
        { Locate the text in the string. }
        if Pos('**EMSI_ACKA490'#13, StriHelpGetStriHelp12(DownArea7Text)) <> 0 then
        begin
          ClosArea72 := 1;
          TermKeysUpdateTermKeys8('IEMSI chatter started in other end', 0);
        end;
      end;
      if ClosArea72 = 0 then
      begin
        DosUti24UpdateDosUti249(WritArea15Ptr, 'Terminate full duplex chatter, please start your chatter'#13#10);
        TermKeysUpdateTermKeys8('No auto-chatter in other end', 0);
      end;
    end;
  end
  else
  begin
    UpdateConnStri(0);
    UpdatePhoneUI;
    ColoSeleUpdateColoSele28;
    WritArea59 := ScrArea25Value;
  end;
  WritReseUpdateWritRese15;
end;

{$F+}
procedure TermScrUpdateTermScr7(Arg: Word; Arg2: Byte);
var
  Addr: Pointer;
  Value26: Byte;
  Value2: Byte;
  Value27: Byte;
  Temp50: TByteArray3;
  Num3: Word;
  Temp51: TByteArray2;
  Value28: Byte;
  vAw: Word absolute Temp50;
  vAi: Integer absolute Temp50;
  Value29: Byte absolute Arg;
  {$F+}
  procedure ClearTermScr;
  begin
    if DosUti28GetDosUti28(7)>5 then
    begin
      if FindWritRese <> 0 then
      begin
        FileArea47 := 249;
      end;
      DosUti28ReadTimeDosUti28(7);
    end;
    if (Value29 <> 0) and (WritArea102 > 0) and (WritArea102<DosUti28GetDosUti28(6)) then
    begin
      FileArea47 := 250;
    end;
    if FileArea47 <> 0 then
    begin
      Value28 := 1;
    end;
    if (KeyReady <> 0) or (GetMousAsse <> 0) or (DosUti26GetDosUti266 <> 0) or (DosUti26GetDosUti263 <> 0) or (
  DosUti26GetDosUti262 <> 0) or (
ClosArea157(WritArea15) <> 0) then
    begin
      Value28 := 1;
    end;
  end;

begin
  ScrArea29 := @DosUti26UpdateDosUti26;
  Value28 := 0;
  Randomize;
  if CpuPArea < 6 then
  begin
    Value27 := 5;
  end
  else if CpuPArea < 7 then
  begin
    Value27 := StriMessGetStriMess41(3) + 10;
  end
  else
  begin
    Value27 := ScreenRows - StriMessGetStriMess41(10);                { Allow for the current screen height. }
  end;
  if Value27 > 50 then
  begin
    Value27 := 50;
  end;
  GetMem(Addr, 9100);
  FillChar(PByte(Addr)^, 9000, 0);
  ClosArea72 := DialArea3;
  DialArea3 := 1;
  vAw := StriMessGetStriMess41(4);
  case vAw of
    0:
      begin
        for vAi := 1 to 50 do
        begin
          PFields3(Addr)^.v[vAw] := StriMessGetStriMess41(15) + 1;
        end;
      end;
    1:
      begin
        for vAi := 1 to 50 do
        begin
          PFields3(Addr)^.v[vAw] := 4;
        end;
        Value27 := 1;
      end;
    2:
      begin
        for vAi := 1 to 50 do
        begin
          PFields3(Addr)^.v[vAw] := 6;
        end;
      end;
    3:
      begin
        for vAi := 1 to 50 do
        begin
          PFields3(Addr)^.v[vAw] := 7;
        end;
      end;
  end;
  WriteMemory(1, 1, ScreenCols, ScreenRows, 7, 7, 0, 0, 0, '');
  ColoSeleUpdateColoSele22;
  Value2 := 100;
  for vAi := 1 to 50 do
  begin
    PFields4(Addr)^.v[vAw] := 6;
  end;
  if (ScrArea31Value <> 0) and (Arg2 <> 0) then
  begin
    RunExternalProgram('', ScrArea31, 0, 0, 1);
  end
  else if HostArea22 <> 0 then
  begin
    DosUti28ReadTimeDosUti28(7);
    repeat
      for Value26 := 1 to Value27 do
      begin
        for vAi := PFields5(Addr)^.v[Value26] + 1 downto PFields5(Addr)^.v[Value26] do
        begin
          if (PFields6(Addr)^.v[Value26][vAw].v > 0) and (
PFields7(Addr)^.v[Value26][vAw].v > 0) and (PFields6(
Addr)^.v[Value26][vAw].v < ScreenCols) and (PFields7(Addr)^.v[Value26][vAw].v < ScreenRows) then
          begin
            ColoSeleUpdateColoSele14(PFields8(Addr)^.v[Value26][vAw].v, PFields9(
Addr)^.v[Value26][vAw].v, '  ');
          end;
        end;
        if PFields10(Addr)^[Value26].v >= ScreenCols - 4 then         { Allow for the width of the current screen. }
        begin
          PFields11(Addr)^.v[Value26].v := 255;
        end;
        if PFields10(Addr)^[Value26].v <= 4 then
        begin
          PFields11(Addr)^.v[Value26].v := 1;
        end;
        if PFields12(Addr)^.v[Value26].v >= ScreenRows - 5 then
        begin
          PFields13(Addr)^.v[Value26].v := 255;
        end;
        if PFields12(Addr)^.v[Value26].v <= 3 then
        begin
          PFields13(Addr)^.v[Value26].v := 1;
        end;
        for vAi := 30 downto 2 do
        begin
          PFields14(Addr)^.v[Value26][vAw] := PFields14(Addr)^.v[Value26][vAw - 1];
        end;
        if Random(10) = 1 then
        begin
          PFields13(Addr)^.v[Value26].v := StriMessGetStriMess41(3) - 1;
          PFields11(Addr)^.v[Value26].v := StriMessGetStriMess41(3) - 1;
          Value2 := StriMessGetStriMess41(100) + 50;
          Num3 := StriMessGetStriMess41(2);
          if PFields5(Addr)^.v[Value26] <= 3 then
          begin
            Inc(PFields4(Addr)^.v[Value26]);
          end
          else if PFields5(Addr)^.v[Value26] >= 29 then
          begin
            Dec(PFields4(Addr)^.v[Value26]);
          end
          else if Num3 = 0 then
          begin
            Inc(PFields4(Addr)^.v[Value26]);
          end
          else
          begin
            Dec(PFields4(Addr)^.v[Value26]);
          end;
        end;
        PFields15(Addr)^[Value26].v := PFields10(Addr)^[Value26].v +
PFields16(Addr)^.v[Value26][vAw].v;
        PFields17(Addr)^.v[Value26].v := PFields12(Addr)^.v[Value26].v +
PFields18(Addr)^.v[Value26][vAw].v;
        for vAi := PFields5(Addr)^.v[Value26] downto 1 do
        begin
          CostArea99 := PFields3(Addr)^.v[Value26];
          if vAi < 5 then
          begin
            ColoSeleUpdateColoSele14(PFields8(Addr)^.v[Value26][vAw].v, PFields9(
Addr)^.v[Value26][vAw].v, ScreenShadesView[vAw]);
          end
          else
          begin
            ColoSeleUpdateColoSele14(PFields8(Addr)^.v[Value26][vAw].v, PFields9(
Addr)^.v[Value26][vAw].v, #176#176);
          end;
        end;
      end;
      if ScrArea18View <= 0 then
      begin
        WaitMillis(Value2);
      end
      else
      begin
        TimeSlicUpdateTimeSlic;
      end;
      ClearTermScr;
    until Value28 <> 0;
  end
  else
  begin
    repeat
      for vAi := 1 to 50 do
      begin
        TimeSlicUpdateTimeSlic;
      end;
      ClearTermScr;
    until Value28 <> 0;
  end;
  ScanInfoText;
  ColoSeleUpdateColoSele28;
  DialArea3 := ClosArea72;
  FreeMem(Addr, 9100);                                                { Return the work area to the heap. }
  if KeyReady <> 0 then
  begin
    LastKey := GetDosUti27;
  end;
  if FileArea47 <> 0 then
  begin
    PhoneUIUpdatePhoneUI4;
    Halt(FileArea47);
  end
  else
  begin
    while TermKeysGetTermKeys2(5) = 0 do
    begin
    end;
  end;
  DosUti28ReadTimeDosUti28(6);
  ScrArea29 := @WritReseUpdateWritRese23;
end;

{$F+}
procedure TermScrUpdateTermScr8;
begin
  WriteMemory(1, 1, 80, 9, 112, 112, 3, 0, 0, '');
  ColoSeleUpdateColoSele22;
  ColoSeleUpdateColoSele14(2, 2, StriMessGetStriMess35((']l"='#215'@'#255#173'h'#157#239#244':'#145#145#21+
'C'#132#226#213#233'Q'#250#144#27#152#174#245#214#225#212'&'#252), 2334));
  ColoSeleUpdateColoSele14(2, 3, StriMessGetStriMess35((#135#197#215#227' _'#226#235'x'#249'#Mj'#210'U['+
#215'W'#128#214#234')NH'#243#136#18#189'E'#157#147#209'I'+#170#226'm'#222#2#142'1'#136#170#153#153#236#250#201'H'#11+
'amx7'#220#1'&K'#167#217'aC'#129#152#199#25#176), 23453425));
  ColoSeleUpdateColoSele14(2, 4, StriMessGetStriMess35((#197#231#30#151'Z'#218#5#129'q'#231#188#18#189#156'#'+
','#198#21#3'O`5'#217#0#171#254#250#219#215#5+#131#137#198#175#243'85*'#234#196#13#150'w'#241'%'+
#144#154#204#18#16#28'?'#208#166#213#147#173#8#144#31), 999));
  ColoSeleUpdateColoSele14(2, 6, StriMessGetStriMess37(('w'#219#241#149'*3h'#242#170#164#156#196'Z'#228'x'#149+
#19'w7'#146#255#24#137'SG`'#147#174#235#142#243#193#213+'="'#132'{p$'#232#233'('#146#8#1'm'#255't'#244+
'fQb'#7#21#155#161#166#217#229'r'#147#223#139'dZx'), 23194, -1161895610));
  ColoSeleUpdateColoSele14(29, 8, StriMessGetStriMess37('qm'#160'^'#14#134#167'd'#228#6'B'#190#155#27#150, 31665,
  -1161951896));
  DosUti28ReadTimeDosUti28(1);
  while (KeyReady = 0) and (DosUti28GetDosUti28(1)<60) do
  begin
    TimeSlicUpdateTimeSlic;
  end;
  DosUti26UpdateDosUti2610;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure TermScrUpdateTermScr9;
begin
  LogCArea2 := 0;
  ModemEdUpdateModemEd3('Keyboards', PbFiArea19, 'KBD', 0, LogCArea2);
  if LogCArea2 <> 0 then
  begin
    ClearLoad(LogCArea2Text);
  end;
end;

end.
