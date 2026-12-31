{ File output. }
{$G+,A+}
unit WritRese;
interface
uses TTypes, TermVars, Dos, TermCnst, Dialogs, TermScr, DosUti29, AsynPro8, AsynPro9, DosUti31, Startup, PbFiles,
  TermKeys, EntrUser, UartPort, ApFossil, ApInt14, TermEmul, DownUplo, ClosRe10, ConnStri, DosUti24, AnceOf, DosUti26,
  ColoSele, DosUti28, AsynProf, SoundQ, DosUti27, TimeSlic, MousAsse, StriMess, StriHelp, OpCrt;
type
  TItems = array[0..64999] of Byte;
  PFields = ^TItems;
  TItem = record v: Byte; x: array[1..38] of Byte end;
  TItems2 = array[0..1665] of TItem;
  PByte = ^Byte;
  TFields = record x: array[1..1] of Byte; v: Byte end;
  TItem2 = record v: Byte; x: array[1..65] of Byte end;
  TItems3 = array[0..983] of TItem2;
  TItems4 = array[0..983] of TStr65;
  TItem3 = record v: Byte; x: array[1..21] of Byte end;
  TItems5 = array[0..2953] of TItem3;
  TItem4 = record v: Word; x: array[1..20] of Byte end;
  TItems6 = array[0..2953] of TItem4;
  TItem5 = record v: Byte; x: array[1..20] of Byte end;
  TItems7 = array[0..3094] of TItem5;
  TItems8 = array[0..3094] of TStr20;
  TItem6 = record v: Byte; x: array[1..40] of Byte end;
  TItems9 = array[0..1584] of TItem6;
  TItems10 = array[0..1584] of TStr40;
  TFields2 = record x: array[1..2] of Byte; v: String end;
  TItems11 = array[0..16249] of Pointer;
  PFields2 = ^TFields2;
  TItems12 = array[0..1159] of TStr55;
  TItems13 = array[0..801] of TStr80;
  TFields3 = record x: array[1..2] of Byte; v: Byte end;
  TFields4 = record x: array[1..3] of Byte; v: Byte end;
  TFields5 = record x: array[1..4] of Byte; v: Byte end;
  TFields6 = record x: array[1..5] of Byte; v: Byte end;
  TFields7 = record x: array[1..6] of Byte; v: Byte end;
  TFields8 = record x: array[1..8] of Byte; v: Byte end;
  TFields9 = record x: array[1..9] of Byte; v: Byte end;
  TFields10 = record x: array[1..11] of Byte; v: Byte end;
  TFields11 = record x: array[1..12] of Byte; v: Byte end;
  TFields12 = record x: array[1..13] of Byte; v: Byte end;
  TFields13 = record x: array[1..14] of Byte; v: Byte end;
  TFields14 = record x: array[1..22] of Byte; v: Byte end;
  TFields15 = record x: array[1..23] of Byte; v: Byte end;
  TFields16 = record x: array[1..16] of Byte; v: Byte end;
  TFields17 = record x: array[1..17] of Byte; v: Byte end;
  TFields18 = record x: array[1..18] of Byte; v: Byte end;
  TFields19 = record x: array[1..19] of Byte; v: Byte end;
  TFields20 = record x: array[1..20] of Byte; v: Byte end;
  TFields21 = record x: array[1..21] of Byte; v: Byte end;
  TView = record case Byte of 0: (FieldValue: Byte);
    1: (Filler: array[1..1] of Byte; FieldValue2: Byte);
    2: (Filler2: array[1..23] of Byte; FieldCount: Longint);
    3: (Filler3: array[1..27] of Byte; FieldValue3: Byte);
    4: (Filler4: array[1..28] of Byte; FieldValue4: Byte);
    5: (Filler5: array[1..29] of Byte; FieldValue5: Byte);
    6: (Filler6: array[1..30] of Byte; FieldValue6: Byte);
    7: (Filler7: array[1..31] of Byte; FieldWord: Word);
    8: (Filler8: array[1..33] of Byte; FieldWord2: Word);
    9: (Filler9: array[1..35] of Byte; FieldValue7: Byte);
    10: (Filler10: array[1..36] of Byte; FieldValue8: Byte);
    11: (Filler11: array[1..37] of Byte; FieldValue9: Byte);
    12: (Filler12: array[1..38] of Byte; FieldValue10: Byte);
    13: (Filler13: array[1..39] of Byte; FieldValue11: Byte);
    14: (Filler14: array[1..42] of Byte; FieldValue12: Byte);
    15: (Filler15: array[1..43] of Byte; FieldValue13: Byte);
    16: (Filler16: array[1..44] of Byte; FieldValue14: Byte);
    17: (Filler17: array[1..55] of Byte; FieldValue15: Byte) end;
  TItems14 = array[0..1159] of TView;
  TFields22 = record x: array[1..22] of Byte; v: Longint end;
var
  WritArea17Value: Byte absolute WritArea17;
  WritArea5Value: Byte absolute WritArea5;
  WritArea122View: TFileB absolute WritArea122;
  CostArea18Value: Byte absolute CostArea18;
  PhonArea18Text: String absolute PhonArea18;
  WritArea122View2: TFile absolute WritArea122;
  SetuArea10Ptr: Pointer absolute SetuArea10;
  WritArea75Word: Word absolute WritArea75;
  LogCArea2Text: String absolute LogCArea2;
  MainArea8Word: Word absolute MainArea8;
  WritArea75Ptr: Pointer absolute WritArea75;
  BaudRatesPtr: Pointer absolute BaudRates;
  WritArea2Value: Byte absolute WritArea2;
  WritArea39Word: Word absolute WritArea39;
  WritArea83Ptr: Pointer absolute WritArea83;
  EmulArea73Ptr: Pointer absolute EmulArea73;
  EmulArea72Ptr: Pointer absolute EmulArea72;
  DownArea21Word: Word absolute DownArea21;
  WritArea128View: TByteArray6 absolute WritArea128;
  WritArea114Ptr: Pointer absolute WritArea114;
  WritArea38Index: Integer absolute WritArea38;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  WritArea19Value: Byte absolute WritArea19;
  WritArea103Text: String absolute WritArea103;
  InfoArea2Value: Byte absolute InfoArea2;
  InfoArea5Value: Byte absolute InfoArea5;
  WritArea120Value: Byte absolute WritArea120;
  WritArea121Value: Byte absolute WritArea121;
  InfoArea2View: TStr54 absolute InfoArea2;
  AllCharsView: TSet32 absolute AllChars;
  EmulArea70View: TCallBack16 absolute EmulArea70;
  PhonArea3Ptr: Pointer absolute PhonArea3;
  WritArea79Ptr: Pointer absolute WritArea79;
  WritArea15Ptr: Pointer absolute WritArea15;
  WritArea22Flag: Boolean absolute WritArea22;
  WritArea6Value: Byte absolute WritArea6;
  WritArea33Value: Byte absolute WritArea33;
  WritArea34Value: Byte absolute WritArea34;
  WritArea10Value: Byte absolute WritArea10;
  OpCrArea14Word: Word absolute OpCrArea14;
  OpCrArea16Word: Word absolute OpCrArea16;
  WritArea64Value: Byte absolute WritArea64;
  WritArea63View: TStr132 absolute WritArea63;
  WritArea131View: TCallBack17 absolute WritArea131;
  SendAreaIndex: Integer absolute SendArea;
  DownArea18Value: Byte absolute DownArea18;
  WritArea47Value: Byte absolute WritArea47;
  WritArea64View: TStr132 absolute WritArea64;
  MousArea10Value: Byte absolute MousArea10;
  DialArea3Flag: Boolean absolute DialArea3;
  DosUArea21Word: Word absolute DosUArea21;
  WritArea124Value: Byte absolute WritArea124;
  WritArea125Value: Byte absolute WritArea125;
  WritArea53Value: Byte absolute WritArea53;
  ParityOptionsValue: Byte absolute ParityOptions;
  WritArea130View: TCallBack18 absolute WritArea130;
  WritArea15Value: Byte absolute WritArea15;
  BusySpinnerValue: Byte absolute BusySpinner;
  SpeakerHzValue: Byte absolute SpeakerHz;
  WritArea77Word: Word absolute WritArea77;
  WritArea129View: TCallBack19 absolute WritArea129;
  ScrArea44Word: Word absolute ScrArea44;
  ScrArea44View: TByteArray20 absolute ScrArea44;
  DialArea58Value: Byte absolute DialArea58;
  WritArea127Word: Word absolute WritArea127;
  DownArea7Text: String absolute DownArea7;
  SetuArea93Value: Byte absolute SetuArea93;
  DosStatus: Word absolute DosError;                              { DOS result code }
  WritArea109View: TItems2 absolute WritArea109;
  WritArea120View: TItems absolute WritArea120;
  WritArea121View: TItems absolute WritArea121;
  WritArea99View: TItems3 absolute WritArea99;
  WritArea99View2: TItems4 absolute WritArea99;
  WritArea86View: TItems5 absolute WritArea86;
  WritArea87View: TItems5 absolute WritArea87;
  WritArea89View: TItems6 absolute WritArea89;
  WritArea90View: TItems6 absolute WritArea90;
  ColoArea28View: TItems5 absolute ColoArea28;
  PhonArea33View: TItems5 absolute PhonArea33;
  WritArea88View: TItems5 absolute WritArea88;
  WritArea123View2: TItems7 absolute WritArea123;
  WritArea123View: TItems8 absolute WritArea123;
  WritArea126View2: TItems9 absolute WritArea126;
  WritArea126View: TItems10 absolute WritArea126;
  PbFiArea8View: TItems11 absolute PbFiArea8;
  ModeArea46View: TItems12 absolute ModeArea46;
  ModemExtRatesView: TItems13 absolute ModemExtRates;
  CfgArea5View: TItems14 absolute CfgArea5;
function GetWritRese(var Arg): Byte;
procedure WritReseUpdateScroll;
procedure WritReseUpdateWritRese(Arg: String);
procedure WritReseUpdateWritRese2(Arg: Byte);
procedure WritReseUpdateWritRese3(Arg2: Byte; Arg: Byte);
procedure ClearWritRese;
procedure WritReseUpdateWritRese4(Arg3: Byte; Arg4: Byte; Arg2: Byte; Arg: Byte);
procedure WritReseUpdateWritRese5(Arg5: Byte; Arg6: Byte; Arg7: Byte; Arg3: Byte; Arg4: Byte; Arg2: Byte; Arg: Byte);
procedure WritReseUpdateWritRese6(Arg6: Byte; Arg7: Byte; var Arg4; var Arg);
procedure WritReseUpdateWritRese7(Arg7: Byte; Arg3: Byte; Arg4: Byte; Arg2: Byte; Arg: Byte);
procedure WritReseUpdateWritRese8(Arg6: Byte; Arg7: Byte; Arg3: Byte; Arg4: Byte; Arg2: Byte; Arg: Byte);
procedure WritReseUpdateWritRese9(Arg: Word);
procedure WritReseUpdateWritRese10(Arg: Byte);
procedure WritReseUpdateWritRese11;
procedure WritReseUpdateWritRese12;
procedure WritReseUpdateWritRese13;
procedure WritReseOpenReset;
procedure WritReseUpdateWritRese14;
function WritReseGetWritRese(Arg: Longint): String;
procedure WritReseReadRead;
function WritReseGetWritRese2(Arg6: Byte; Arg7: Byte; Arg3: Byte; var Arg: OpenString): Word;
procedure WritReseWriteWrite(Arg: Byte);
procedure WritReseWriteWrite2(Arg: Byte);
procedure WritReseWriteWrite3(Arg: Byte);
procedure WritReseWriteWrite4(Arg: Byte);
procedure WritReseWriteWrite5(Arg: Byte);
procedure WritReseUpdateWritRese15;
procedure WritReseUpdateDial(Arg2: String; Arg: Byte);
procedure WritReseUpdateWritRese16(Arg2: Word; Arg: Byte);
procedure WritReseClearWritRese;
procedure WritReseUpdateWritRese17(Arg: String);
procedure WritReseSetWrite(Arg: Byte);
function WritReseGetWritRese3(Arg: Longint): Longint;
procedure WritReseUpdateWritRese18(Arg2: Word; Arg: Word);
function WritReseGetWritRese4(var Arg4; var Arg): Byte;
procedure WritReseUpdateWritRese19(Arg4: TStr12; var Arg);
function WritReseGetDownload: Byte;
procedure WritReseUpdateWritRese20(Arg: Byte);
procedure WritReseUpdateWritRese21;
function WritReseGetWritRese5(Arg: Byte): Byte;
procedure WritReseUpdateOpen(Arg: Byte);
procedure WritReseUpdateWritRese22;
procedure WritReseUpdateWritRese23;
procedure WritReseUpdateWritRese24;
function WritReseGetRing: Byte;
function WritReseGetWritRese6(Arg3: Word; Arg4: Word; Arg2: Word; Arg: Word): Byte;
function FindWritRese: Byte;
implementation

{$F+}
function GetWritRese(var Arg): Byte;
var
  Temp: TByteArray1;
begin
  if ClosArea157(WritArea15) <> 0 then
  begin
    ClosArea156(WritArea15, Byte(Arg));
    Move(WritArea17Value, WritArea16, 254);                           { Copy the data to the destination. }
    WritArea18 := Byte(Arg);
    GetWritRese := 1;
  end
  else
  begin
    GetWritRese := 0;
  end;
end;

{$F+}
procedure WritReseUpdateScroll;
var
  Temp2: TByteArray1;
begin
  if (WritArea25 = 0) and ((DosUti26GetDosUti269 <> 0) or (EmulArea5 <> 0)) and (WritArea110 <> 0) then
  begin
    WritArea25 := 1;
    EmulArea5 := 1;
    if DownArea11 <> 0 then
    begin
      TermScrUpdateAbort(0);
    end;
    DialArea7 := DownArea26;
    if (ScreenRows = 25) and (DownArea26 <> 0) then                   { Allow for the current screen height. }
    begin
      DownArea26 := 0;
      DialogsUpdateDialogs13;
      DownArea26 := 0;
    end;
    WritArea62 := DownArea29;
    DownArea29 := 1;
    TermKeysUpdateTermKeys15(DownArea29);
    WritArea5Value := 0;
    if SetuArea71 <> 0 then
    begin
      MousAsseUpdateMousAsse;
    end;
    TermKeysUpdateTermKeys12;
    WritReseClearWritRese;
    WritReseUpdateWritRese2(0);
    DosUti26UpdateDosUti264(1);
    WritArea9 := 1;
    TermKeysUpdateTermKeys9('Doorway mode is ON (Scroll Lock)', 9, 1);
    UpdateConnStri(0);
  end;
  if (WritArea25 <> 0) and ((DosUti26GetDosUti269 = 0) or (EmulArea5 = 0)) and (WritArea110 <> 0) then
  begin
    ReportDialogs;
  end;
end;

{$F+}
procedure WritReseUpdateWritRese(Arg: String);
var
  Temp3: TStr31;
  Temp4: TStr81;
  Temp5: TStr30 absolute Temp3;
  Value: Byte absolute Temp4;
  Temp6: TStr80 absolute Temp4;
  Value2: Byte absolute Temp3;
  Value3: Byte absolute Arg;
  {$F+}
  procedure UpdateWritRese(InnerArg: String; InnerArg2: Byte);
  var
    Value4: Byte;
    Temp7: TByteArray1;
    Temp8: TItems absolute InnerArg;
    {$F+}
    procedure WritReseWriteLog;
    var
      Value5: Byte;
      Temp9: TByteArray1;
    begin
      RandSeed := CostArea98;
      if CostArea98<>0 then
      begin
        for Value5 := 0 to 80 do
        begin
          Mem[Seg(Value): Ofs(Value) + Value5] := Mem[Seg(Value): Ofs(Value) + Value5] xor Random(256);
        end;
      end;
      Write(WritArea122View, Value);                                  { Send the next part of the output. }
      KeysArea22 := IOResult;
    end;

  begin
    FillChar(Value, 81, 0);
    if Length(Temp3+InnerArg) <= 80 then
    begin
      Temp6 := Temp3+InnerArg;
      if InnerArg2 <> 0 then
      begin
        WritReseWriteLog;
      end
      else
      begin
        WriteLn(WritArea118, Temp4);                                  { Finish the output line. }
      end;
      KeysArea22 := IOResult;
    end
    else
    begin
      Value4 := 80 - Value2;
      while (Value4 > 0) and (Temp8[Value4] <> 32) do
      begin
        Dec(Value4);
      end;
      if Value4 = 0 then
      begin
        Value4 := 80 - Value2;
      end;
      Temp6 := Temp3+Copy(InnerArg, 1, Value4 - 1);                   { Extract the required part of the string. }
      if InnerArg2 <> 0 then
      begin
        WritReseWriteLog;
      end
      else
      begin
        WriteLn(WritArea118, Temp4);
      end;
      UpdateWritRese(Copy(InnerArg, Value4 + 1, 255), InnerArg2);
      KeysArea22 := IOResult;                                         { Check the file operation. }
    end;
  end;

begin
  if (Value3 <> 0) and ((WritArea58 <> 0) or (CostArea18Value <> 0)) then
  begin
    if (KeysArea11 = 0) and (WritArea58 <> 0) then
    begin
      if StriMessGetStriMess15([58, 92], WritArea108) <> 0 then
      begin
        Assign(WritArea118, StriMessGetStriMess38(WritArea108));      { Associate the file with its DOS name. }
      end
      else
      begin
        Assign(WritArea118, PhonArea18Text+StriMessGetStriMess38(WritArea108));
      end;
      Append(WritArea118);
      if IOResult <> 0 then
      begin
        Rewrite(WritArea118);
        if IOResult <> 0 then                                         { Check the file operation. }
        begin
          TermKeysUpdateTermKeys8('Error writing to logfile, disabling log', 1);
          WritArea58 := 0;
          Exit;
        end;
        WriteLn(WritArea118, #13#10+StriMessGetStriMess9('Terminate log file', 40));
        WriteLn(WritArea118, ClearStriMess(196, 80));
        KeysArea22 := IOResult;
      end;
      KeysArea11 := 1;
      WriteLn(WritArea118);                                           { Finish the output line. }
      KeysArea22 := IOResult;
    end;
    Temp5 := ReadDateDosUti28+' '+DosUti28ReadTimeDosUti283+' ';
    Arg := StriMessGetStriMess17(Arg);
    if WritArea58 <> 0 then
    begin
      UpdateWritRese(Arg, 0);
    end;
    if CostArea18Value <> 0 then
    begin
      Reset(WritArea122View2, 81);                                    { Open an existing file. }
      KeysArea22 := IOResult;
      if KeysArea22 <> 0 then
      begin
        Rewrite(WritArea122View2, 81);
        KeysArea22 := IOResult;
        if KeysArea22 = 0 then
        begin
          UpdateWritRese('Logfile for user: '+PbSeArea351, 1);
        end;
      end
      else
      begin
        Seek(WritArea122View2, FileSize(WritArea122View2));           { Position the file before the next transfer. }
      end;
      if KeysArea22 = 0 then
      begin
        UpdateWritRese(Arg, 1);
        Close(WritArea122View2);
        KeysArea22 := IOResult;
      end;
    end;
  end;
end;

{$F+}
procedure WritReseUpdateWritRese2(Arg: Byte);
begin
  if Arg <> 0 then
  begin
    WritArea55 := WritArea35;
    WritArea56 := WritArea36;
    WritArea57 := WritArea37;
  end
  else
  begin
    WritArea35 := WritArea55;
    WritArea36 := WritArea56;
    WritArea37 := WritArea57;
    WritArea55 := 0;
    WritArea56 := 0;
    WritArea57 := 0;
  end;
end;

{$F+}
procedure WritReseUpdateWritRese3(Arg2: Byte; Arg: Byte);
begin
  Inc(Arg2, WritArea61);
  if Arg2 > ScreenCols then                                           { Allow for the width of the current screen. }
  begin
    Arg2 := ScreenCols;
  end;
  MoveCursor(Arg2, Arg);
end;

{$F+}
procedure ClearWritRese;
var
  Temp: TByteArray2;
begin
  if (WritArea26 <> 0) and (WritArea106 = 0) then
  begin
    LogCArea2 := ScreenCols;                                          { Allow for the width of the current screen. }
    Move(Mem[Seg(PFields(SetuArea10Ptr)^[WritArea75Word]): Ofs(PFields(SetuArea10Ptr)^[Word(WritArea61 + WritArea75)])],
  Mem[DSeg:
5747], ScreenCols);
    WriteLn(KeysArea39, StriMessGetStriMess17(LogCArea2Text));
    KeysArea22 := IOResult;
  end;
  Inc(WritArea75, ScreenCols);
  if WritArea75 - ScreenCols>=(MainArea8Word - ScreenCols shl 2) div ScreenCols * ScreenCols then
  begin
    WritArea75Ptr := nil;
  end;
  { Initialise the work area. }
  FillChar(PFields(SetuArea10Ptr)^[WritArea75Word], ScreenCols shl 2, 32);
  FillChar(PFields(BaudRatesPtr)^[WritArea75Word], ScreenCols shl 2, KeysArea10);
end;

{$F+}
procedure WritReseUpdateWritRese4(Arg3: Byte; Arg4: Byte; Arg2: Byte; Arg: Byte);
begin
  Inc(Arg3, WritArea61);
  if Arg3 > ScreenCols then
  begin
    Arg3 := ScreenCols;                                               { Allow for the width of the current screen. }
  end;
  if PhonArea28 <> 0 then
  begin
    if OpCrArea13 <> 0 then
    begin
      ColoSeleUpdateColoSele7;
    end;
    MemW[VideoSeg: GetColoSele(Arg3, Arg4)] := Arg + Arg2 shl 8;
  end
  else
  begin
    MoveCursor(Arg3, Arg4);                                           { Position the cursor in the window. }
    asm
      mov ah,9
      mov al,byte ptr Arg
      mov bh,0
      mov bl,byte ptr Arg2
      mov cx,1
      int $10
    end;
  end;
  if WritArea2Value <> Arg4 then
  begin
    ClearWritRese;
    WritArea2Value := Arg4;
  end;
  PFields(SetuArea10Ptr)^[Word(Arg3 + WritArea75 - 1)] := Arg;
  PFields(BaudRatesPtr)^[Word(Arg3 + WritArea75 - 1)] := Arg2;
end;

{$F+}
procedure WritReseUpdateWritRese5(Arg5: Byte; Arg6: Byte; Arg7: Byte; Arg3: Byte; Arg4: Byte; Arg2: Byte; Arg: Byte);
begin
  Inc(Arg6, WritArea61);
  if Arg6 > ScreenCols then                                           { Allow for the width of the current screen. }
  begin
    Arg6 := ScreenCols;
  end;
  Inc(Arg3, WritArea61);
  if Arg3 > ScreenCols then
  begin
    Arg3 := ScreenCols;
  end;
  ColoSeleUpdateColoSele33(Arg5, Arg6, Arg7, Arg3, Arg4, Arg2, Arg);
  if Arg5 = 1 then
  begin
    ClearWritRese;
  end;
end;

{$F+}
procedure WritReseUpdateWritRese6(Arg6: Byte; Arg7: Byte; var Arg4; var Arg);
begin
  Inc(Arg6, WritArea61);
  if Arg6 > ScreenCols then                                           { Allow for the width of the current screen. }
  begin
    Arg6 := ScreenCols;
  end;
  WritArea39Word := MemW[VideoSeg: GetColoSele(Arg6, Arg7)];
  Byte(Arg) := WritArea39;
  Byte(Arg4) := WritArea40;
end;

{$F+}
procedure WritReseUpdateWritRese7(Arg7: Byte; Arg3: Byte; Arg4: Byte; Arg2: Byte; Arg: Byte);
var
  Temp2: Byte;
  Temp: Byte;
  Value6: Byte;
  Temp10: Byte;
begin
  Inc(Arg7, WritArea61);
  if Arg7 > ScreenCols then                                           { Allow for the width of the current screen. }
  begin
    Arg7 := ScreenCols;
  end;
  Inc(Arg4, WritArea61);
  if Arg4 > ScreenCols then
  begin
    Arg4 := ScreenCols;
  end;
  if Arg7 > Arg4 then
  begin
    Arg7 := Arg4;
  end;
  if Arg3 > Arg2 then
  begin
    Arg3 := Arg2;
  end;
  for Temp2 := Arg7 to Arg4 do
  begin
    for Temp := Arg3 to Arg2 do
    begin
      WritReseUpdateWritRese6(Temp2, Temp, Value6, Temp10);
      WritReseUpdateWritRese4(Temp2, Temp, Arg, Temp10);
    end;
  end;
end;

{$F+}
procedure WritReseUpdateWritRese8(Arg6: Byte; Arg7: Byte; Arg3: Byte; Arg4: Byte; Arg2: Byte; Arg: Byte);
begin
  Inc(Arg6, WritArea61);
  if Arg6 > ScreenCols then                                           { Allow for the width of the current screen. }
  begin
    Arg6 := ScreenCols;
  end;
  Inc(Arg3, WritArea61);
  if Arg3 > ScreenCols then
  begin
    Arg3 := ScreenCols;
  end;
  ColoSeleUpdateColoSele12(Arg6, Arg7, Arg3, Arg4, Arg2, Arg);
end;

{$F+}
procedure WritReseUpdateWritRese9(Arg: Word);
begin
  for Arg := Arg downto 1 do
  begin
    UpdateDosUti28(10);
    if KeyReady <> 0 then
    begin
      Arg := 1;
    end;
  end;
end;

{$F+}
procedure WritReseUpdateWritRese10(Arg: Byte);
begin
  case Arg of
    4:
      begin
        ColoSeleUpdateColoSele21;
      end;
    8:
      begin
        ColoSeleUpdateColoSele23;
      end;
    12:
      begin
        ColoSeleUpdateColoSele22;
      end;
  end;
end;

{$F+}
procedure WritReseUpdateWritRese11;
begin
  WritArea84 := @WritReseUpdateWritRese9;
  WritArea83Ptr := @WritReseUpdateWritRese7;
  WritArea82 := @WritReseUpdateWritRese6;
  EmulArea73Ptr := @WritReseUpdateWritRese8;
  WritArea81 := @WritReseUpdateWritRese5;
  EmulArea72Ptr := @WritReseUpdateWritRese3;
  WritArea80 := @WritReseUpdateWritRese4;
  WritArea85 := @WritReseUpdateWritRese10;
end;

{$F+}
procedure WritReseUpdateWritRese12;
begin
  if WritArea105 = 0 then
  begin
    Exit;
  end;
  RunSoundQ3(800);
  WaitMillis(8);
  RunSoundQ3(250);
  WaitMillis(8);
  SoundQUpdateSoundQ18;
  WaitMillis(18);
end;

{$F+}
procedure WritReseUpdateWritRese13;
begin
  if (SetuArea24 <> 0) and (SetuArea25 <> 0) then
  begin
    WritArea38 := SetuArea24;
    SetuArea9 := SetuArea25;
    if WritArea38 > SetuArea9 then
    begin
      SetuArea9 := SetuArea9 + 1440;
    end;
    DownArea21Word := DosUti28ReadTimeDosUti284;
    if DownArea21Word < WritArea38 then
    begin
      DownArea21Word := DownArea21Word + 1440;
    end;
    if (DownArea21Word > SetuArea9) or (DownArea21Word < WritArea38) then
    begin
      WritArea8 := 0;
      WritArea11 := 0;
      WritArea105 := 0;
      PhonArea5 := 0;
    end
    else
    begin
      WritArea8 := WritArea109View[DownArea29].v;
      WritArea11 := HostArea18;
      WritArea105 := 1;
      PhonArea5 := 1;
      if WritArea8 <> 0 then
      begin
        PhonArea5 := PhonArea5 or 2;
      end;
    end;
  end;
end;

{$F+}
procedure WritReseOpenReset;
begin
  DosUti28ReadTimeDosUti28(7);
  GetDate(WritArea31, WritArea32, PhonArea27, PbFiArea);              { Read the system date. }
  WritArea128 := WritArea31;
  LogCArea21 := WritArea32;
  LogCArea22 := PhonArea27;
  KeysArea20 := DosUti31GetDosUti314(WritArea128View);
  if KeysArea20 <> PhonArea35 then
  begin
    WritArea114Ptr := nil;
  end;
  WritReseUpdateWritRese13;
  if (ConnArea9>0) and (WritArea28 = 0) and (KeysArea21>ConnArea9) and (ConnArea19 <> 0) then
  begin
    for WritArea38Index := 1 to 3 do
    begin
      UpdateTransfer(3);
    end;
    if DialogsGetDialogs11('Max costs has been exceeded, do you want to hang up', 0, 0) <> 0 then
    begin
      DialogsUpdateCarrier2(0);
    end;
    WritArea28 := 1;
  end;
  if (WritArea113>0) and (WritArea29 = 0) and (WritArea114 + KeysArea21>WritArea113) and (ConnArea19 <> 0) then
  begin
    TermKeysUpdateTermKeys9('Maximum costs was exceeded, you have used '+StriMessGetStriMess43(WritArea114 + KeysArea21),
  40, 1);
    if DialogsGetDialogs11('Reset costs used today ?', 0, 0) <> 0 then
    begin
      WritArea114Ptr := nil;
    end;
    if DialogsGetDialogs11('Would you like hangup now ?', 0, 0) <> 0 then
    begin
      DialogsUpdateCarrier2(0);
    end;
    WritArea29 := 1;
  end;
  if (WritArea101 > 0) and (WritArea24 = 0) and (ConnArea19 <> 0) and (WritArea101<=DosUti28GetDosUti28(1) div 60) then
  begin
    TermKeysUpdateTermKeys7('You have now been online for '+StriMessGetStriMess2(DosUti28GetDosUti28(1) div 60)+
  ' minutes');
    WritArea38 := 0;
    LastKey := 0;                                                     { Check the keyboard input. }
    while (WritArea38 < 4) and (LastKey <> 27) and (LastKey <> 13) do
    begin
      UpdateTransfer(3);
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;
      end;
      Inc(WritArea38);
    end;
    if KeyReady <> 0 then
    begin
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
    end
    else
    begin
      DosUti28UpdateDosUti28(200);
    end;
    ColoSeleUpdateColoSele28;
    WritArea24 := 1;
  end;
  if SetuArea7 = 139 then
  begin
    if (WritArea14 = 0) and (DosUti28GetDosUti28(1)>StriMessGetStriMess41(15) + 720) and (DosUti24GetDosUti249(
  WritArea15) <> 0) then
    begin
      WritArea14 := 1;
      TermKeysUpdateTermKeys7(StriMessGetStriMess37((#142#12#253'B,'#211'.uG'#204#26'&'+
  '['#208#218#153#159#207't'#210','#187#7#185'%'+
#236#245'CY7'#169'}'#191#26#234#31#131#163+#241'el?'#10'P'#236#14#252#156#252'W'#190), 17883, -1161907621));
      ClosArea72 := WritArea105;
      WritArea105 := 1;
      for WritArea38Index := 1 to 3 do
      begin
        UpdateTransfer(3);
      end;
      WritArea105 := ClosArea72;
      ColoSeleUpdateColoSele28;
    end;
  end
  else if (WritArea13 = 0) and (KeysArea5 = 3) and (DosUti28GetDosUti28(1)>StriMessGetStriMess41(5) + 119) then
  begin
    WritArea13 := 1;
    WritArea38 := 1001;
    WritArea128 := WritArea38 + 991;
    LogCArea21 := WritArea38 - 989;
    LogCArea22 := WritArea38 - 976;
    WritArea38 := DosUti31GetDosUti314(WritArea128View);
    WriteReset;
    WritArea128 := WritArea38 + 123;
    LogCArea21 := WritArea38 - 124;
    LogCArea22 := WritArea38 - 122;
    DownArea15 := StartupGetStartup3;
  end;
  if (WritArea102 > 0) and (WritArea102<DosUti28GetDosUti28(6)) then
  begin
    FileArea47 := 250;
  end;
  if (WritArea98 > 0) and (WritArea98<DosUti28GetDosUti28(6)) then
  begin
    TermScrUpdateTermScr7(1, 1);
  end;
  if FindWritRese <> 0 then
  begin
    FileArea47 := 249;
  end;
end;

{$F+}
procedure WritReseUpdateWritRese14;
var
  Temp10: Longint;
begin
  if WritArea100>0 then
  begin
    Temp10 := ClosRe10GetClosRe104(WritArea19Value - 64);
    if (Temp10<>1) and (Temp10<WritArea100) then
    begin
      FileArea47 := 251;
    end;
  end;
  if (KeysArea6 < 140) and (DosUti28GetDosUti28(1)>Random(25) + 360) then
  begin
    KeysArea38 := 2;
    KeysArea6 := 143;
  end;
end;

{$F+}
function WritReseGetWritRese(Arg: Longint): String;
begin
  WritReseGetWritRese := StriMessClearStriMess(StriMessGetStriMess(Arg div 3600, 3)+WritArea103Text+StriMessGetStriMess3(
  Arg div 60 mod 60, 2)+WritArea103Text+StriMessGetStriMess3(Arg mod
60, 2), 9);
end;

{$F+}
procedure WritReseReadRead;
var
  Temp: Integer;
  Num: Word absolute Temp;
  Value7: Byte absolute Temp;
begin
  InfoArea2Value := 0;
  if InfoArea5Value <> 0 then
  begin
    { Associate the file with its DOS name. }
    Assign(ImpoArea17, StriMessGetStriMess38(PbFiArea19+InfoArea5)+'.XLT');
    Reset(ImpoArea17, 1);
    if IOResult = 0 then
    begin
      {$I+}BlockRead(ImpoArea17, InfoArea2Value, 55);
      BlockRead(ImpoArea17, WritArea120Value, 256);
      BlockRead(ImpoArea17, WritArea121Value, 256);
      {$I-}Close(ImpoArea17);
      KeysArea22 := IOResult;
    end
    else
    begin
      TermKeysUpdateTermKeys8('Could not read translation tables ('+InfoArea5+'.XLT)', 1);
    end;
  end
  else
  begin
    for Temp := 0 to 255 do
    begin
      InfoArea2View := 'Default translation tables for terminate';
      WritArea120View[Num] := Value7;
      WritArea121View[Num] := Value7;
    end;
  end;
end;

{$F+}
function WritReseGetWritRese2(Arg6: Byte; Arg7: Byte; Arg3: Byte; var Arg: OpenString): Word;
begin
  WritReseGetWritRese2 := DosUti26GetDosUti2611(Arg6, Arg7, CostArea22, SetuArea17, Arg3, Arg, AllCharsView);
end;

{$F+}
procedure WritReseWriteWrite(Arg: Byte);
var
  Temp2: Byte;
  Temp: Byte;
  Value6: Byte;
  Temp11: TByteArray3;
  Idx: Integer absolute Temp11;
  Num2: Word absolute Temp11;
begin
  MousAsseUpdateMousAsse;
  SetWindow(1, (ScreenRows - 4) shr 1 + 2 + ScreenRows mod 2, ScreenCols, ScreenRows - 4);
  CostArea99 := InfoArea17;
  if (WritArea107 <> 0) and (WritArea73 = ScreenCols) then            { Allow for the width of the current screen. }
  begin
    Temp := (ScreenRows - 4) shr 1 + 1 + ScreenRows mod 2;
    Temp2 := ScreenCols - 1;
    while (ColoSeleGetColoSele(Temp2, WritArea74 + Temp - 1) <> 32) and (Temp2 > 0) do
    begin
      Dec(Temp2);
    end;
    if Temp2 > 0 then
    begin
      LogCArea2 := 0;
      for Value6 := Lo(Temp2 + 1) to Lo(ScreenCols - 1) do            { Allow for the width of the current screen. }
      begin
        LogCArea2Text := LogCArea2Text+Chr(ColoSeleGetColoSele(Value6, WritArea74 + Temp - 1));
      end;
      ColoSeleUpdateColoSele11(Temp2 + 1, WritArea74 + Temp - 1, ScreenCols - 1, WritArea74 + Temp - 1, 32);
      MoveCursor(WritArea73, WritArea74);
      {$I+}Write(#13#10+LogCArea2Text);
      WritArea73 := CursorCol;
      WritArea74 := OpCrtGetOpCrt10;
    end;
  end;
  MoveCursor(WritArea73, WritArea74);                                 { Position the cursor in the window. }
  Arg := WritArea121View[Arg];
  if WritArea26 <> 0 then
  begin
    if Arg = 13 then
    begin
      {$I-}WriteLn(KeysArea39, Chr(Arg));
      KeysArea22 := IOResult;
    end
    else
    begin
      Write(KeysArea39, Chr(Arg));                                    { Send the next part of the output. }
      KeysArea22 := IOResult;
    end;
  end;
  case Arg of
    13:
      begin
        {$I+}WriteLn;
        WritReseUpdateDial(#13#10, 0);
        if FileArea45 <> 0 then
        begin
          for Idx := 1000 to 1100 do
          begin
            RunSoundQ3(Num2);
            WaitMillis(4);
          end;
          SoundQUpdateSoundQ18;
        end;
      end;
    8:
      begin
        Write(#8' '#8);                                               { Send the next part of the output. }
        WritReseUpdateWritRese16(8, 0);
      end;
  else
    Write(Chr(Arg));
    WritReseUpdateWritRese16(Arg, 1);
  end;
  WritArea73 := CursorCol;
  WritArea74 := OpCrtGetOpCrt10;
  if SetuArea71 <> 0 then
  begin
    UpdateMousAsse;
  end;
end;

{$F+}
procedure WritReseWriteWrite2(Arg: Byte);
begin
  if GetTermEmul = 0 then
  begin
    asm
      mov bx,$CC36
      mov al,byte ptr Arg
      xlat
      mov byte ptr Arg,al
      mov al,byte ptr WritArea60
      and byte ptr Arg,al
    end;
    if (DownArea27 <> 0) and (Arg = 13) then
    begin
      DispatchTermEmul8(13);
      DispatchTermEmul8(10);
    end;
  end;
  if WritArea27 <> 0 then
  begin
    {$I-}Write(LogCArea20, Chr(Arg));
    KeysArea22 := IOResult;                                           { Check the file operation. }
    Inc(WritArea21);
  end;
  if (WritArea26 <> 0) and (WritArea106 <> 0) then
  begin
    Write(KeysArea39, Chr(Arg));
    KeysArea22 := IOResult;
  end;
  case KeysArea24 of
    1..2:
      begin
        EmulArea70View(Arg);
      end;
    3..8:
      begin
        DispatchTermEmul8(Arg);
      end;
  else
    DispatchTermEmul4(Arg);
  end;
end;

{$F+}
procedure WritReseWriteWrite3(Arg: Byte);
begin
  if WritArea27 <> 0 then
  begin
    Write(LogCArea20, Chr(Arg));                                      { Send the next part of the output. }
    KeysArea22 := IOResult;
    Inc(WritArea21);
  end;
  if (WritArea26 <> 0) and (WritArea106 <> 0) then
  begin
    Write(KeysArea39, Chr(Arg));
    KeysArea22 := IOResult;
  end;
  if (DownArea27 <> 0) and (Arg = 13) then
  begin
    AnceOfUpdateAnceOf26(13, PByte(PhonArea3Ptr)^);
    AnceOfUpdateAnceOf26(10, PByte(PhonArea3Ptr)^);
  end
  else
  begin
    AnceOfUpdateAnceOf26(Arg, PByte(PhonArea3Ptr)^);
  end;
end;

{$F+}
procedure WritReseWriteWrite4(Arg: Byte);
var
  Total: TStr11;
  vCb: Byte absolute Total;
  Temp12: TStr10 absolute Total;
begin
  asm
    mov bx,$CC36
    mov al,byte ptr Arg
    xlat
    mov byte ptr Arg,al
    mov al,byte ptr WritArea60
    and byte ptr Arg,al
  end;
  vCb := 0;
  if (Arg = 10) or (DownArea27 <> 0) and (Arg = 13) then
  begin
    Temp12 := Total+#13#10;
  end;
  case KeysArea24 of
    13:
      begin
        Temp12 := Total+'['+DosUti29GetDosUti293(Arg)+']';
      end;
    14:
      begin
        Temp12 := Total+GetConnStri(Arg);
      end;
  end;
  {$I+}Write(Total);
  if WritArea26 <> 0 then
  begin
    {$I-}Write(KeysArea39, Total);
    KeysArea22 := IOResult;                                           { Check the file operation. }
  end;
end;

{$F+}
procedure WritReseWriteWrite5(Arg: Byte);
var
  Temp: Word;
  Temp10: Word;
  Value8: Byte absolute Temp10;
  Value7: Byte absolute Temp;
begin
  MousAsseUpdateMousAsse;
  SetWindow(1, 3, ScreenCols, (ScreenRows - 4) shr 1 - 0 + ScreenRows mod 2);
  CostArea99 := InfoArea16;
  { Allow for the width of the current screen. }
  if (WritArea107 <> 0) and (WritArea71 = ScreenCols) and (Arg <> 8) then
  begin
    Temp10 := ScreenCols - 1;
    while (ColoSeleGetColoSele(Value8, WritArea72 + 1) <> 32) and (Temp10 > 0) do
    begin
      Dec(Temp10);
    end;
    if Temp10 > 0 then
    begin
      LogCArea2 := 0;
      for Temp := Temp10 + 1 to ScreenCols - 1 do                     { Allow for the width of the current screen. }
      begin
        LogCArea2Text := LogCArea2Text+Chr(ColoSeleGetColoSele(Value7, WritArea72 + 1));
      end;
      ColoSeleUpdateColoSele11(Temp10 + 1, WritArea72 + 1, ScreenCols - 1, WritArea72 + 1, 32);
      MoveCursor(WritArea71, WritArea72);
      {$I+}Write(#13#10+LogCArea2Text);
      WritArea71 := CursorCol;
      WritArea72 := OpCrtGetOpCrt10;
    end;
  end;
  MoveCursor(WritArea71, WritArea72);                                 { Position the cursor in the window. }
  Arg := WritArea120View[Arg];
  if WritArea26 <> 0 then
  begin
    {$I-}Write(KeysArea39, Chr(Arg));
    KeysArea22 := IOResult;
  end;
  if Arg = 8 then
  begin
    {$I+}Write(#8' '#8);
  end
  else
  begin
    Write(Chr(Arg));                                                  { Send the next part of the output. }
  end;
  WritArea71 := CursorCol;
  WritArea72 := OpCrtGetOpCrt10;
  if SetuArea71 <> 0 then
  begin
    UpdateMousAsse;
  end;
end;

{$F+}
procedure WritReseUpdateWritRese15;
begin
  if DownArea11 <> 0 then
  begin
    WritArea79Ptr := @WritReseWriteWrite5;
  end
  else
  begin
    case KeysArea24 of
      10, 11:
        begin
          WritArea79Ptr := @WritReseWriteWrite3;
        end;
      13, 14:
        begin
          WritArea79Ptr := @WritReseWriteWrite4;
        end;
    else
      WritArea79Ptr := @WritReseWriteWrite2;
    end;
  end;
end;

{$F+}
procedure WritReseUpdateDial(Arg2: String; Arg: Byte);
var
  Value9: Byte;
  Value10: Byte;
  Value11: Byte;
  Value12: Byte absolute Arg2;
  Temp13: TFields absolute Arg2;
  Temp14: TItems absolute Arg2;
begin
  if WritArea15<>0 then
  begin
    Value11 := Value12;
    if Value11 <> 0 then
    begin
      if Temp13.v = 64 then
      begin
        Value10 := Pos('@DIAL', StriHelpGetStriHelp12(Arg2));         { Locate the text in the string. }
        if Value10 <> 0 then
        begin
          if DownArea13 <> 0 then
          begin
            if ClosArea65 = 0 then
            begin
              SetSize;
            end;
            if ClosArea65 <> 0 then
            begin
              EntrUserUpdateEntrUser4(Copy(Arg2, 6, 249));
              EntrUserUpdateEntrUser15(1);
            end;
          end;
          Value11 := 0;
        end;
      end;
      if Arg <> 0 then
      begin
        for Value9 := 1 to Value11 do
        begin
          Temp14[Value9] := WritArea121View[Temp14[Value9]];
        end;
      end;
      Value9 := 1;
      while Value9 <= Value11 do
      begin
        if not (Temp14[Value9] in [60, 62, 94, 124, 126]) then
        begin
          FaxCArea26(WritArea15, Temp14[Value9]);
          if WritArea59 <> 0 then
          begin
            WritArea79(Temp14[Value9]);
          end;
        end
        else if Temp14[Value9] = 126 then
        begin
          UpdateDosUti28(50);
        end
        else if Temp14[Value9] = 124 then
        begin
          if (Value9 = Value11) or (Temp14[Value9 + 1] <> 124) then
          begin
            FaxCArea26(WritArea15, 13);
            if WritArea59 <> 0 then
            begin
              WritArea79(13);
            end;
          end
          else
          begin
            FaxCArea26(WritArea15, 124);
            if WritArea59 <> 0 then
            begin
              WritArea79(124);
            end;
            Inc(Value9);
          end;
        end
        else if Value9 < Value11 then
        begin
          case Temp14[Value9] of
            60:
              begin
                if Temp14[Value9 + 1] = 60 then
                begin
                  DosUti24UpdateDosUti2420(WritArea15Ptr, 0);
                  Inc(Value9);
                end
                else
                begin
                  FaxCArea26(WritArea15, Temp14[Value9]);
                  if WritArea59 <> 0 then
                  begin
                    WritArea79(Temp14[Value9]);
                  end;
                end;
              end;
            62:
              begin
                if Temp14[Value9 + 1] = 62 then
                begin
                  DosUti24UpdateDosUti2420(WritArea15Ptr, 1);
                  Inc(Value9);
                end
                else
                begin
                  FaxCArea26(WritArea15, Temp14[Value9]);
                  if WritArea59 <> 0 then
                  begin
                    WritArea79(Temp14[Value9]);
                  end;
                end;
              end;
            94:
              begin
                if Temp14[Value9 + 1] = 126 then
                begin
                  FaxCArea26(WritArea15, 126);
                  if WritArea59 <> 0 then
                  begin
                    WritArea79(126);
                  end;
                  Inc(Value9);
                end
                else if Temp14[Value9 + 1] <> 94 then
                begin
                  FaxCArea26(WritArea15, Temp14[Value9 + 1] - 64);
                  if WritArea59 <> 0 then
                  begin
                    WritArea79(Temp14[Value9 + 1] - 64);
                  end;
                  Inc(Value9);
                end
                else
                begin
                  FaxCArea26(WritArea15, 94);
                  if WritArea59 <> 0 then
                  begin
                    WritArea79(94);
                  end;
                  Inc(Value9);
                end;
              end;
          end;
        end
        else
        begin
          FaxCArea26(WritArea15, Temp14[Value9]);
          if WritArea59 <> 0 then
          begin
            WritArea79(Temp14[Value9]);
          end;
        end;
        Inc(Value9);
        if ModeArea66 > 0 then
        begin
          UpdateDosUti28(ModeArea66);
        end
        else
        begin
          WaitMillis(3);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure WritReseUpdateWritRese16(Arg2: Word; Arg: Byte);
var
  Value12: Byte absolute Arg2;
  Temp13: TFields absolute Arg2;
begin
  if (WritArea25 <> 0) and (Arg2 >= 255) and (Arg2 <= 65280) and (Value12 = 0) then
  begin
    FaxCArea26(WritArea15, 0);
    FaxCArea26(WritArea15, Temp13.v);
  end
  else
  begin
    if (Arg <> 0) and (WritArea25 = 0) then
    begin
      FidoArea4 := WritArea121View[Value12];
    end
    else
    begin
      FidoArea4 := Value12;
    end;
    FaxCArea26(WritArea15, FidoArea4);
  end;
end;

{$F+}
procedure WritReseClearWritRese;
begin
  FillChar(DownArea7, 256, 0);                                        { Initialise the work area. }
  DownArea7 := 255;
  DosUti24UpdateDosUti2412(WritArea15);
end;

{$F+}
procedure WritReseUpdateWritRese17(Arg: String);
begin
  UpdateDosUti28(25);
  if (SetuArea73 <> 0) and (KeysArea24 <> 12) then
  begin
    WritReseUpdateDial(Arg, 0);
  end;
end;

{$F+}
procedure WritReseSetWrite(Arg: Byte);
var
  Temp: Word;
begin
  if (WritArea22 = 0) and (CostArea25 <> 0) then
  begin
    if SetuArea7 = 139 then
    begin
      Assign(WritArea119, 'PRN');                                     { Associate the file with its DOS name. }
    end
    else
    begin
      Assign(WritArea119, CostArea26);
    end;
    {$I-}Rewrite(WritArea119);
    WritArea22Flag := IOResult = 0;
  end;
  if WritArea22 <> 0 then
  begin
    Write(WritArea119, Chr(Arg));                                     { Send the next part of the output. }
    Temp := IOResult;
  end;
  Dec(WritArea6Value);
  if WritArea6Value = 0 then
  begin
    Close(WritArea119);
    if IOResult = 0 then
    begin
    end;
    WritArea22 := 0;
  end;
end;

{$F+}
function WritReseGetWritRese3(Arg: Longint): Longint;
var
  Value13: Longint;
  Total: Longint;
  Dispatch3: Longint;
begin
  if WritArea33Value <> 0 then
  begin
    Inc(Arg, WritArea34Value);
  end;
  if ConnArea7 > 0 then
  begin
    Dispatch3 := ConnArea7;
    Value13 := Arg div Dispatch3;
    if Arg mod Dispatch3>0 then
    begin
      Inc(Value13);
    end;
    Arg := Value13 * Dispatch3;
  end;
  Total := ConnArea5;
  if WritArea33Value <> 0 then
  begin
    Inc(Total, ConnArea11);
  end;
  if Arg<>0 then
  begin
    if ConnArea10 = 0 then
    begin
      Inc(Total, ConnArea3 * Arg * 100 div 6000);
    end
    else if ConnArea3<>0 then
    begin
      Inc(Total, ConnArea10 * (Arg div ConnArea3));
    end;
  end;
  if (WritArea33Value <> 0) and (Total<ConnArea6) then
  begin
    Total := ConnArea6;
  end;
  if ConnArea12 > 0 then
  begin
    Value13 := ConnArea12;
    Total := Total - Total * Value13 div 100;
  end;
  WritReseGetWritRese3 := Total;
end;

{$F+}
procedure WritReseUpdateWritRese18(Arg2: Word; Arg: Word);
var
  Value12: Byte absolute Arg2;
  Value3: Byte absolute Arg;
begin
  CostArea99 := WritArea97;
  LogCArea2Text := (' F1'#250'     F2'#250'     F3'#250'     F4'#250'     F5'#250'    '+
' F6'#250'     F7'#250'     F8'#250'     F9'#250'     F0'#250'    ');
  for WritArea38Index := 1 to 10 do
  begin
    WritArea39Word := WritArea99View[WritArea38].v;
    { Remove characters from the string. }
    Delete(LogCArea2Text, (WritArea38 - 1) shl 3 + 5, WritArea39Word);
    Insert(Copy(WritArea99View2[WritArea38], 1, WritArea39Word), LogCArea2Text, (WritArea38 - 1) shl 3 + 5);
  end;
  ColoSeleUpdateColoSele14(Value12, Value3, LogCArea2Text);
  if Value12 = 0 then
  begin
    for WritArea38Index := 1 to 10 do
    begin
      ColoSeleUpdateColoSele10((WritArea38 - 1) shl 3 + 2 - 1, Value3, (WritArea38 - 1) shl 3 + 3 - 1, Value3, InfoArea9);
    end;
  end
  else
  begin
    for WritArea38Index := 1 to 10 do
    begin
      ColoSeleUpdateColoSele10((WritArea38 - 1) shl 3 + 2 + (ScreenCols - 80) shr 1, Value3, (WritArea38 - 1) shl 3 + 3 +
  (ScreenCols - 80) shr 1,
Value3, InfoArea9);
    end;
  end;
end;

{$F+}
function WritReseGetWritRese4(var Arg4; var Arg): Byte;
var
  Value13: TStr6;
  Dispatch5: TStr15;
  Dispatch6: TStr3;
  Value14: Byte;
  Dispatch14: TStr30;
  Value15: Byte;
  Value16: Byte;
  Value17: Byte;
  Dispatch16: TByteArray5;
  Value18: Byte;
  Temp15: TStr148;
  Temp16: TFields absolute Dispatch14;
  Temp17: TFields3 absolute Dispatch14;
  Temp18: TFields4 absolute Dispatch14;
  Temp19: TFields5 absolute Dispatch14;
  Temp20: TFields6 absolute Dispatch14;
  Temp21: TFields7 absolute Dispatch14;
  Temp22: TFields8 absolute Dispatch14;
  Temp23: TFields9 absolute Dispatch14;
  Temp24: TFields10 absolute Dispatch14;
  Temp25: TFields11 absolute Dispatch14;
  Temp26: TFields12 absolute Dispatch14;
  Temp27: TFields13 absolute Dispatch14;
  Temp28: TFields14 absolute Dispatch14;
  Temp29: TFields15 absolute Dispatch14;
  Temp30: TFields16 absolute Dispatch14;
  Temp31: TFields17 absolute Dispatch14;
  Temp32: TFields18 absolute Dispatch14;
  Temp33: TFields19 absolute Dispatch14;
  Temp34: TFields20 absolute Dispatch14;
  Temp35: TFields21 absolute Dispatch14;
  Temp36: TStr5 absolute Value13;
  Temp37: TFields absolute Value13;
  Temp38: TFields3 absolute Value13;
  Temp39: TFields5 absolute Value13;
  Temp40: TFields6 absolute Value13;
  Total2: Longint absolute Dispatch16;
  {$F-}
  procedure WritReseUpdateHelp;
  begin
    ColoArea11 := WritArea86View[ColoArea4].v;
    WritArea10Value := WritArea87View[ColoArea4].v;
    OpCrArea14Word := WritArea89View[ColoArea4].v;
    OpCrArea16Word := WritArea90View[ColoArea4].v;
    { Position the cursor in the window. }
    MoveCursor(ColoArea28View[ColoArea4].v, PhonArea33View[ColoArea4].v);
    CostArea99 := WritArea88View[ColoArea4].v;
  end;

begin
  DialArea3 := 0;
  KeysArea21 := WritReseGetWritRese3(DosUti28GetDosUti28(1));
  Value17 := (ScreenCols - 80) shr 1;
  if ClosArea157(WritArea15) = 0 then
  begin
    if WritArea55 <> 0 then
    begin
      if (DosUti26GetDosUti262 <> 0) and (DosUti26GetDosUti266 <> 0) then
      begin
        WritArea23 := 1;
        Value18 := WritArea11;
        WritArea11 := 0;
        WriteMemory(1, ScreenRows, ScreenCols, ScreenRows, WritArea97, WritArea97, 0, 0, 0, '');
        CostArea99 := WritArea97;
        Temp15 := (' F1'#250'     F2'#250'     F3'#250'     F4'#250'     F5'#250'    '+
' F6'#250'     F7'#250'     F8'#250'     F9'#250'     F0'#250'    ');
        for Value15 := 1 to 10 do
        begin
          Value16 := WritArea123View2[Value15 + 38].v;
          if Value16 > 4 then
          begin
            Value16 := 4;
          end;
          Delete(Temp15, (Value15 - 1) shl 3 + 5, Value16);           { Remove characters from the string. }
          Insert(Copy(WritArea123View[Value15 + 38], 1, Value16), Temp15, (Value15 - 1) shl 3 + 5);
        end;
        ColoSeleUpdateColoSele14(Value17 + 1, 1, Temp15);
        for Value15 := 1 to 10 do
        begin
          ColoSeleUpdateColoSele10(Value17 + (Value15 - 1) shl 3 + 2, 1, Value17 + (Value15 - 1) shl 3 + 3, 1, InfoArea9);
        end;
        WritReseUpdateHelp;
        while (DosUti26GetDosUti262 <> 0) and (DosUti26GetDosUti266 <> 0) and (KeyReady = 0) and (ClosArea157(WritArea15)
  = 0) do
        begin
          TimeSlicUpdateTimeSlic;
        end;
        ColoSeleUpdateColoSele28;
        WritArea11 := Value18;
        WritArea64Value := 0;
      end
      else if (WritArea23 = 0) and (DosUti26GetDosUti264 <> 0) and (DosUti26GetDosUti265 <> 0) then
      begin
        WritArea23 := 1;
        Value18 := WritArea11;
        WritArea11 := 0;
        WriteMemory(1, ScreenRows, ScreenCols, ScreenRows, WritArea97, WritArea97, 0, 0, 0, '');
        CostArea99 := WritArea97;
        Temp15 := (' F1'#250'     F2'#250'     F3'#250'     F4'#250'     F5'#250'    '+
' F6'#250'     F7'#250'     F8'#250'     F9'#250'     F0'#250'    ');
        for Value15 := 1 to 10 do
        begin
          Value16 := WritArea123View2[Value15 + 16].v;
          if Value16 > 4 then
          begin
            Value16 := 4;
          end;
          Delete(Temp15, (Value15 - 1) shl 3 + 5, Value16);           { Remove characters from the string. }
          Insert(Copy(WritArea123View[Value15 + 16], 1, Value16), Temp15, (Value15 - 1) shl 3 + 5);
        end;
        ColoSeleUpdateColoSele14(Value17 + 1, 1, Temp15);
        for Value15 := 1 to 10 do
        begin
          ColoSeleUpdateColoSele10(Value17 + (Value15 - 1) shl 3 + 2, 1, Value17 + (Value15 - 1) shl 3 + 3, 1, InfoArea9);
        end;
        WritReseUpdateHelp;
        while (DosUti26GetDosUti265 <> 0) and (DosUti26GetDosUti264 <> 0) and (KeyReady = 0) and (ClosArea157(WritArea15)
  = 0) do
        begin
          TimeSlicUpdateTimeSlic;
        end;
        ColoSeleUpdateColoSele28;
        WritArea11 := Value18;
        WritArea64Value := 0;
      end
      else if (WritArea23 = 0) and (DosUti26GetDosUti263 <> 0) and (DosUti26GetDosUti266 = 0) then
      begin
        WritArea23 := 1;
        Value18 := WritArea11;
        WritArea11 := 0;
        WriteMemory(1, ScreenRows, ScreenCols, ScreenRows, WritArea97, WritArea97, 0, 0, 0, '');
        CostArea99 := WritArea97;
        Temp15 := (' F1'#250'     F2'#250'     F3'#250'     F4'#250'     F5'#250'    '+
' F6'#250'     F7'#250'     F8'#250'     F9'#250'     F0'#250'    ');
        for Value15 := 1 to 10 do
        begin
          Value16 := WritArea126View2[Value15].v;
          if Value16 > 4 then
          begin
            Value16 := 4;
          end;
          Delete(Temp15, (Value15 - 1) shl 3 + 5, Value16);           { Remove characters from the string. }
          Insert(Copy(WritArea126View[Value15], 1, Value16), Temp15, (Value15 - 1) shl 3 + 5);
        end;
        ColoSeleUpdateColoSele14(Value17 + 1, 1, Temp15);
        for Value15 := 1 to 10 do
        begin
          ColoSeleUpdateColoSele10(Value17 + (Value15 - 1) shl 3 + 2, 1, Value17 + (Value15 - 1) shl 3 + 3, 1, InfoArea9);
        end;
        WritReseUpdateHelp;
        while (DosUti26GetDosUti263 <> 0) and (DosUti26GetDosUti266 = 0) and (KeyReady = 0) and (ClosArea157(WritArea15) =
  0) do
        begin
          TimeSlicUpdateTimeSlic;
        end;
        ColoSeleUpdateColoSele28;
        WritArea11 := Value18;
        WritArea64Value := 0;
      end;
    end;
    if (WritArea56 <> 0) and (DosUti26GetDosUti262 <> 0) and (DosUti26GetDosUti266 = 0) then
    begin
      Value18 := WritArea11;
      WritArea11 := 0;
      WriteMemory(1, ScreenRows, ScreenCols, ScreenRows, WritArea97, WritArea97, 0, 0, 0, '');
      CostArea99 := WritArea97;
      Temp15 := ' '+WritArea65+'F1'+WritArea66+#250'< '+WritArea65+'F2'+WritArea66+#250'> '+WritArea65+'F3'+WritArea66+
  #250'Pause '+WritArea65+'F4'+WritArea66+
#250'IEMSI '+WritArea65+'F5'+WritArea66+#250'Tag '+WritArea65+'F6'+WritArea66+#250'TagMenu '+WritArea65+'F7'+WritArea66+
  #250'Point '+WritArea65+'F8'+
WritArea66+#250'Host '+WritArea65+'F9'+WritArea66+#250'Histo '+WritArea65+'F10'+WritArea66+#250'CD';
      ColoSeleUpdateColoSele17(Value17 + 1, 1, Temp15);
      WritReseUpdateHelp;
      while (DosUti26GetDosUti262 <> 0) and (DosUti26GetDosUti266 = 0) and (KeyReady = 0) and (ClosArea157(WritArea15) =
  0) do
      begin
        TimeSlicUpdateTimeSlic;
      end;
      ColoSeleUpdateColoSele28;
      WritArea11 := Value18;
      WritArea64Value := 0;
    end
    else if (WritArea57 <> 0) and (DosUti26GetDosUti266 <> 0) and (DosUti26GetDosUti263 <> 0) then
    begin
      WritArea23 := 1;
      Value18 := WritArea11;
      WritArea11 := 0;
      WriteMemory(1, ScreenRows, ScreenCols, ScreenRows, WritArea97, WritArea97, 0, 0, 0, '');
      WritReseUpdateWritRese18(Value17 + 1, 1);
      WritReseUpdateHelp;
      while (DosUti26GetDosUti266 <> 0) and (DosUti26GetDosUti263 <> 0) and (KeyReady = 0) and (ClosArea157(WritArea15) =
  0) do
      begin
        TimeSlicUpdateTimeSlic;
      end;
      ColoSeleUpdateColoSele28;
      WritArea11 := Value18;
      WritArea64Value := 0;
    end;
  end;
  if (DosUti26GetDosUti266 = 0) and (DosUti26GetDosUti263 <> 0) or (DosUti26GetDosUti264 <> 0) and (DosUti26GetDosUti265
  <> 0) then
  begin
    WritArea23 := 1;
  end
  else
  begin
    WritArea23 := 0;
  end;
  if DownArea26 <> 0 then
  begin
    if WritArea27 <> 0 then
    begin
      { Allow for the width of the current screen. }
      WritArea63View := StriMessClearStriMess(' ESC to stop  Received'+StriMessGetStriMess(WritArea21, 7)+' bytes in '+
  DownArea43, ScreenCols);
    end
    else if DownArea10 = 0 then
    begin
      if WritArea25 <> 0 then
      begin
        Dispatch14 := ' Doorway (Scroll-Lock) ';
      end
      else
      begin
        case DownArea30 of
          1:
            begin
              Dispatch14 := ' Alt-Z Help '+Chr(CostArea5)+' Terminate';
            end;
          2:
            begin
              Dispatch14 := 'dsrdtr cd sdrd ctsrtsri';
              if DosUti24GetDosUti248(WritArea15) <> 0 then
              begin
                Temp16.v := 68;
                Temp17.v := 83;
                Temp18.v := 82;
              end;
              WritArea131View(WritArea15, WritArea69, WritArea70);
              if WritArea69 <> 0 then
              begin
                Temp19.v := 68;
                Temp20.v := 84;
                Temp21.v := 82;
              end;
              Value18 := ConnArea18;
              ConnArea18 := 0;
              if DosUti24GetDosUti249(WritArea15) <> 0 then
              begin
                Temp22.v := 67;
                Temp23.v := 68;
              end;
              ConnArea18 := Value18;
              if WritArea67 <> 0 then
              begin
                Temp24.v := 83;
                Temp25.v := 68;
              end;
              if WritArea68 <> 0 then
              begin
                Temp26.v := 82;
                Temp27.v := 68;
              end;
              if DosUti24GetDosUti2410(WritArea15) <> 0 then
              begin
                Temp28.v := 82;
                Temp29.v := 73;
              end;
              if DosUti24GetDosUti247(WritArea15) <> 0 then
              begin
                Temp30.v := 67;
                Temp31.v := 84;
                Temp32.v := 83;
              end;
              if WritArea70 <> 0 then
              begin
                Temp33.v := 82;
                Temp34.v := 84;
                Temp35.v := 83;
              end;
            end;
          3:
            begin
              if SendAreaIndex > 0 then
              begin
                { Allow for the width of the current screen. }
                Dispatch14 := ' '+Copy(PFields2(PbFiArea8View[SendArea])^.v, 1, ScreenCols - 58);
              end
              else
              begin
                Dispatch14 := ' '+ModeArea46View[FileArea52];
              end;
            end;
          4:
            begin
              Dispatch14 := ' '+ModeArea46View[FileArea52];
            end;
        end;
      end;
      Temp36 := '     ';
      if WritArea58 <> 0 then
      begin
        Temp37.v := 76;
      end;
      if WritArea26 <> 0 then
      begin
        Temp38.v := 67;
      end;
      if WritArea105 <> 0 then
      begin
        Temp39.v := 13;
      end;
      if WritArea8 <> 0 then
      begin
        Temp40.v := 14;
      end;
      case DownArea31 of
        1:
          begin
            Dispatch5 := 'Time '+DosUti28ReadTimeDosUti283;
          end;
        2:
          begin
            if DownArea16 <> 0 then
            begin
              Dispatch5 := ' Online '+Copy(GetDosUti28(1), 4, 5);     { Extract the required part of the string. }
            end
            else
            begin
              Dispatch5 := ' Offline';
            end;
          end;
        3:
          begin
            Dispatch5 := StriMessClearStriMess(WritArea112, 5)+StriMessGetStriMess43(KeysArea21);
          end;
        4:
          begin
            if DownArea16 <> 0 then
            begin
              Dispatch5 := ' Online '+Copy(GetDosUti28(1), 1, 5);     { Extract the required part of the string. }
            end
            else
            begin
              Dispatch5 := ' Offline';
            end;
          end;
        5:
          begin
            Dispatch5 := StriMessClearStriMess(HostArea34, 5)+StriMessGetStriMess43(KeysArea21 * HostArea35 div 1000);
          end;
        6:
          begin
            Dispatch5 := ' x='+StriMessGetStriMess(CursorCol, 3)+'  y='+StriMessGetStriMess(OpCrtGetOpCrt10, 3);
          end;
      end;
      if WritArea59 <> 0 then
      begin
        Dispatch6 := 'HX';
      end
      else
      begin
        Dispatch6 := 'FX';
      end;
      if DownArea18Value > 0 then
      begin
        Value14 := 65;
      end
      else
      begin
        Value14 := 32;
      end;
      if SetuArea70 <> 0 then
      begin
        Total2 := ConnArea17;
      end
      else
      begin
        Total2 := ModeArea8;
      end;
      WritArea63View := StriMessClearStriMess(StriMessClearStriMess(Dispatch14, CentreCol - 16)+Chr(CostArea5)+' COM'+
  StriMessGetStriMess2(WritArea47Value)+':'+StriMessGetStriMess(Total2, 6)+
#250+StriMessGetStriMess2(ModeArea9)+Chr(ModeArea11)+StriMessGetStriMess2(ModeArea10)+' '+Dispatch6+Chr(Value14)+Chr(
  CostArea5)+' '+StriMessClearStriMess(Copy(DialogsGetTerminal(KeysArea24,
1), 1, 12), 12)+Chr(CostArea5)+Value13+ClearStriMess(32, Value17)+Chr(CostArea5)+Dispatch5, ScreenCols);
    end
    else
    begin
      { Allow for the width of the current screen. }
      WritArea63View := StriMessClearStriMess(ClearStriMess(32, (ScreenCols - 80) shr 1)+ModemExtRatesView[DownArea10],
  ScreenCols);
    end;
    if WritArea63<>WritArea64 then
    begin
      WritArea64View := WritArea63;
      UpdateColoSele;
      CostArea99 := WritArea97;
      ColoArea12 := 0;
      Value18 := MousArea10Value;
      MousAsseUpdateMousAsse;
      ColoSeleUpdateColoSele14(1, ScreenRows, WritArea63);
      if (WritArea27 = 0) and (DownArea10 = 0) then
      begin
        if DownArea18Value > 0 then
        begin
          ColoSeleUpdateColoSele9(Value17 + 45, ScreenRows, InfoArea9 or 128);
        end;
        if DownArea30 = 2 then
        begin
          if WritArea67 <> 0 then
          begin
            WritArea67 := 0;
          end;
          if WritArea68 <> 0 then
          begin
            WritArea68 := 0;
          end;
        end;
        if GetSoundQ <> 0 then
        begin
          ColoSeleUpdateColoSele9(Value17 + 65, ScreenRows, InfoArea9);
        end;
        if (WritArea24 <> 0) or (WritArea28 <> 0) or (WritArea29 <> 0) then
        begin
          ColoSeleUpdateColoSele10(ScreenCols - 13, ScreenRows, ScreenCols, ScreenRows, InfoArea9 or 128);
        end;
      end;
      ColoArea12 := 1;
      ColoSeleUpdateColoSele;
      if Value18 <> 0 then
      begin
        UpdateMousAsse;
      end;
      MousAsseUpdateMousAsse18(MousAsseGetMousAsse3, MousAsseGetMousAsse4);
    end;
  end;
  DialArea3Flag := HostArea19 <> 0;
end;

{$F+}
procedure WritReseUpdateWritRese19(Arg4: TStr12; var Arg);
begin
  Arg4 := StriMessGetStriMess12(Arg4, [58]);
  { Extract the required part of the string. }
  Word(Arg) := Word(StriMessGetStriMess5(Copy(Arg4, 1, 2)) * 60 + StriMessGetStriMess5(Copy(Arg4, 3, 2)));
  if Word(Arg) > 1440 then
  begin
    Word(Arg) := 1440;
  end;
end;

{$F+}
function WritReseGetDownload: Byte;
var
  Temp: Byte;
  Temp11: TByteArray4;
begin
  WritReseGetDownload := 1;
  Temp := 0;
  case DosUArea21Word of
    14122:
      begin
        Temp := 1;
      end;
    18989:
      begin
        Temp := 2;
      end;
    20011:
      begin
        Temp := 3;
      end;
    21292:
      begin
        Temp := 4;
      end;
    57391:
      begin
        Temp := 5;
      end;
    57357:
      begin
        if DownArea11 = 0 then
        begin
          Temp := 6;
        end
        else
        begin
          WritReseGetDownload := 0;
        end;
      end;
    3852:
      begin
        Temp := 7;
      end;
    3840:
      begin
        Temp := 8;
      end;
    20992:
      begin
        Temp := 9;
      end;
    21248:
      begin
        Temp := 10;
      end;
    3592:
      begin
        if DownArea11 = 0 then
        begin
          Temp := 11;
        end
        else
        begin
          WritReseGetDownload := 0;
        end;
      end;
    30464:
      begin
        Temp := 12;
      end;
    29952:
      begin
        Temp := 13;
      end;
    33792:
      begin
        Temp := 14;
      end;
    30208:
      begin
        Temp := 15;
      end;
    3711:
      begin
        Temp := 16;
      end;
    21040:
      begin
        Temp := 29;
      end;
    20273:
      begin
        Temp := 30;
      end;
    20530:
      begin
        Temp := 31;
      end;
    20787:
      begin
        Temp := 32;
      end;
    19252:
      begin
        Temp := 33;
      end;
    19509:
      begin
        Temp := 34;
      end;
    19766:
      begin
        Temp := 35;
      end;
    18231:
      begin
        Temp := 36;
      end;
    18488:
      begin
        Temp := 37;
      end;
    18745:
      begin
        Temp := 38;
      end;
    18656:
      begin
        Temp := 51;
      end;
    20704:
      begin
        Temp := 52;
      end;
    19424:
      begin
        Temp := 53;
      end;
    19936:
      begin
        Temp := 54;
      end;
    21216:
      begin
        Temp := 55;
      end;
    21472:
      begin
        Temp := 56;
      end;
    18400:
      begin
        Temp := 57;
      end;
    20448:
      begin
        Temp := 58;
      end;
    18688, 18912:
      begin
        if WritArea124Value <> 0 then
        begin
          Temp := 59;
        end
        else
        begin
          UpdateDownUplo;
          Temp := 0;
        end;
      end;
    20736, 20960:
      begin
        if WritArea125Value <> 0 then
        begin
          Temp := 60;
        end
        else
        begin
          DownUploWriteDownload;
          Temp := 0;
        end;
      end;
    18432:
      begin
        Temp := 61;
      end;
    20480:
      begin
        Temp := 62;
      end;
    19200:
      begin
        Temp := 63;
      end;
    19712:
      begin
        Temp := 64;
      end;
    18176:
      begin
        Temp := 65;
      end;
    20224:
      begin
        Temp := 66;
      end;
    7181:
      begin
        if DownArea11 = 0 then
        begin
          Temp := 67;
        end
        else
        begin
          WritReseGetDownload := 0;
        end;
      end;
  else
    WritReseGetDownload := 0;
  end;
  if Temp <> 0 then
  begin
    if (Temp = 59) and (WritArea124Value = 0) or (WritArea123View[Temp]='@UPLOAD') then
    begin
      UpdateDownUplo;
    end
    else if (Temp = 60) and (WritArea125Value = 0) or (WritArea123View[Temp]='@DOWNLOAD') then
    begin
      DownUploWriteDownload;
    end
    else
    begin
      DownArea13 := 1;
      WritReseUpdateDial(WritArea123View[Temp], 0);
      DownArea13 := 0;
    end;
    LastKey := 0;                                                     { Check the keyboard input. }
  end;
end;

{$F+}
procedure WritReseUpdateWritRese20(Arg: Byte);
begin
  if (Arg < 1) or (Arg > 10) then
  begin
    Exit;
  end;
  FileArea52 := Arg;
  with CfgArea5View[Arg] do
  begin
    WritArea46 := FieldValue;
    WritArea47Value := FieldValue2;
    ModeArea8 := FieldCount;
    ObjeArea5 := FieldValue3;
    ConnArea17 := FieldCount;
    ModeArea9 := FieldValue4;
    ModeArea11 := FieldValue5;
    ModeArea10 := FieldValue6;
    WritArea48 := FieldWord;
    WritArea49 := FieldWord2;
    ObjeArea6 := FieldValue7;
    WritArea50 := FieldValue8;
    WritArea51 := FieldValue9;
    WritArea52 := FieldValue10;
    WritArea53Value := FieldValue11;
    ParityOptionsValue := FieldValue12;
    ScrArea40 := FieldValue13;
    ConnArea16 := FieldValue15;
    WritArea54 := FieldValue14;
  end;
end;

{$F+}
procedure WritReseUpdateWritRese21;
begin
  if WritArea15=0 then
  begin
    Exit;
  end;
  if (WritArea53Value = 0) and (WritArea46 = 1) and (AsynProfGetAsynProf8(DosUti24GetDosUti2411(WritArea15Ptr), 0) = 4)
  then
  begin
    AsynProfUpdateAsynProf23(DosUti24GetDosUti2411(WritArea15Ptr), Ord(WritArea52 <> 0), 0);
  end;
  WritArea130View(WritArea15Value);
  AsynPro8UpdateAsynPro823;
  BusySpinnerValue := 0;
  SpeakerHzValue := 0;
end;

{$F+}
function WritReseGetWritRese5(Arg: Byte): Byte;
var
  Temp: TByteArray1;
begin
  case Arg of
    79:
      begin
        WritReseGetWritRese5 := 1;
      end;
    69:
      begin
        WritReseGetWritRese5 := 2;
      end;
    77:
      begin
        WritReseGetWritRese5 := 3;
      end;
    83:
      begin
        WritReseGetWritRese5 := 4;
      end;
  else
    WritReseGetWritRese5 := 0;
  end;
end;

{$F+}
procedure WritReseUpdateOpen(Arg: Byte);
var
  Temp11: TByteArray6;
  Value19: Byte;
  Value13: Byte;
  Total: Longint;
  Num2: Word absolute Temp11;
begin
  Total := ModeArea8;
  Value13 := WritReseGetWritRese5(ModeArea11);
  if WritArea15=0 then
  begin
    case WritArea46 of
      0:
        begin
          AsynPro8UpdateAsynPro823;
          Exit;
        end;
      1:
        begin
          AsynProfUpdateAsynProf27;
          Num2 := WritArea77Word;
        end;
      2:
        begin
          SetApInt143;
          Num2 := WritArea77Word;
        end;
      3:
        begin
          if Total>38400 then
          begin
            Total := 38400;
          end;
          SetApFossil10;
          Num2 := WritArea77Word or WritArea4 or 4096;
          SpeakerHzValue := 1;
        end;
      4:
        begin
          UartPortUpdateUartPort27;
          Num2 := WritArea77Word or WritArea3 or 4096;
        end;
    end;
    Num2 := Num2 and 65503;
    if WritArea54 = 0 then
    begin
      Num2 := Num2 and 65519;
    end;
    Value19 := WritArea47Value - 1;
    UpdateAsynPro9(0);
    if PortResult = 0 then
    begin
      WritArea129View(WritArea15Value, Value19, Total, Value13, ModeArea9, ModeArea10, WritArea48, WritArea49 + 100,
  Num2);
    end;
    if PortResult = 0 then
    begin
      DosUti24UpdateDosUti2417(WritArea15);
      if ObjeArea6 <> 0 then
      begin
        DosUti24UpdateDosUti2415(WritArea15, WritArea48 shr 2 * 3, WritArea48 shr 2);
      end;
      DosUti24UpdateDosUti2419(WritArea15);
      if (WritArea50 <> 0) and (WritArea51 <> 0) then
      begin
        DosUti24UpdateDosUti2418(WritArea15, WritArea48 div 10 * 9, WritArea48 div 10, 15);
      end
      else if WritArea50 <> 0 then
      begin
        DosUti24UpdateDosUti2418(WritArea15, WritArea48 div 10 * 9, WritArea48 div 10, 10);
      end
      else if WritArea51 <> 0 then
      begin
        DosUti24UpdateDosUti2418(WritArea15, WritArea48 div 10 * 9, WritArea48 div 10, 5);
      end;
      DosUti24UpdateDosUti2420(WritArea15Ptr, 1);
      DosUti24UpdateDosUti2421(WritArea15Ptr, 1);
      FaxCArea25(WritArea15, 1, 1);
      if (WritArea46 = 1) and (AsynProfGetAsynProf8(DosUti24GetDosUti2411(WritArea15Ptr), 0) = 4) then
      begin
        AsynProfUpdateAsynProf23(DosUti24GetDosUti2411(WritArea15Ptr), Ord(WritArea52 <> 0), WritArea52);
      end;
      if WritArea46 = 3 then
      begin
        ScrArea44Word := 36864;
        Intr(20, Registers(ScrArea44View));                           { Call the Serial BIOS. }
        if ScrArea44Word = 6505 then
        begin
          BusySpinnerValue := DialArea58Value;
          if (DialArea59 = 25414) and (WritArea127Word = 28531) then
          begin
            DownArea19 := 1;
          end;
        end;
      end;
    end
    else
    begin
      if (WritArea46 = 1) and (AsynProfGetAsynProf8(DosUti24GetDosUti2411(WritArea15Ptr), 0) = 0) then
      begin
        if Arg <> 0 then
        begin
          TermKeysUpdateTermKeys8('No serial chip found at address: $'+DosUti29GetDosUti292(DosUti24GetDosUti2411(
  WritArea15Ptr)), 1);
        end;
      end
      else if Arg <> 0 then
      begin
        TermKeysUpdateTermKeys8('Could not open port ('+DosUti29GetDosUti292(PortResult)+') '+GetAsynPro9(PortResult), 1);
      end;
      AsynPro8UpdateAsynPro823;
      WritArea15Ptr := nil;
    end;
  end
  else
  begin
    DosUArea46(WritArea15, ModeArea8, Value13, ModeArea9, ModeArea10);
  end;
end;

{$F+}
procedure WritReseUpdateWritRese22;
begin
  DosUti28ReadTimeDosUti28(6);
end;

{$F+}
procedure WritReseUpdateWritRese23;
begin
  if (WritArea98 > 0) and (WritArea98<DosUti28GetDosUti28(6)) then
  begin
    TermScrUpdateTermScr7(1, 1);
  end;
end;

{$F+}
procedure WritReseUpdateWritRese24;
var
  Temp2: TByteArray1;
begin
  LastKey := 65535;                                                   { Check the keyboard input. }
  if SetuArea65 <> 0 then
  begin
    if DialogsGetDialogs11('Are you sure you want to Terminate', 0, 1) <> 0 then
    begin
      LastKey := 65535;
    end
    else
    begin
      LastKey := 0;
    end;
  end;
end;

{$F+}
function WritReseGetRing: Byte;
var
  Temp: TByteArray1;
begin
  LogCArea2 := 0;
  { Locate the text in the string. }
  WritArea38 := Pos(TermKeysGetTermKeys19(ModeArea61), DownArea7Text);
  if WritArea38 = 0 then
  begin
    WritArea38 := Pos('RING ', StriHelpGetStriHelp12(DownArea7Text));
    if WritArea38 <> 0 then
    begin
      LogCArea2Text := Copy(DownArea7Text, WritArea38 + 5, 255);
      SetuArea9 := Pos(#13, LogCArea2Text);
      if (SetuArea9 = 0) or not (CostArea8 in [48..57]) then
      begin
        WritArea38 := 0;
      end
      else
      begin
        LogCArea2Text := Copy(LogCArea2Text, 1, SetuArea9 - 1);       { Extract the required part of the string. }
      end;
    end;
  end;
  WritReseGetRing := Ord(WritArea38 <> 0);
end;

{$F+}
function WritReseGetWritRese6(Arg3: Word; Arg4: Word; Arg2: Word; Arg: Word): Byte;
var
  Temp10: TByteArray3;
begin
  WritReseGetWritRese6 := 0;
  DosUti28ReadTimeDosUti28(7);
  WritReseGetWritRese4(ConnArea14, ConnArea15);
end;

{$F+}
function FindWritRese: Byte;
var
  Dispatch10: TByteArray43;
  Temp41: TFields22 absolute Dispatch10;
begin
  FindWritRese := 0;
  if SetuArea93Value = 0 then
  begin
    Exit;
  end;
  { Start the directory search. }
  FindFirst(StriMessGetStriMess38(SetuArea92+SetuArea93), 32, SearchRec(Dispatch10));
  if DosStatus <> 0 then
  begin
    Exit;
  end;
  if WritArea20<>Temp41.v then
  begin
    FindWritRese := 1;
  end;
end;

end.
