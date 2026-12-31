{ Phonebook import/export. }
{$G+,A+}
unit PbFiles;
interface
uses TTypes, TermVars, Dos, TermCnst, Dialogs, TermScr, PhoneUI, LogCfg, TermKeys, CpuProbe, DosUti26, ColoSele, DosUti28,
  DosUti27, StriMess, OpCrt;
type
  TItems = array[0..16249] of Pointer;
  PByte = ^Byte;
  TFields = record x: array[1..2] of Byte; v: Byte end;
  PFields = ^TFields;
  PWord = ^Word;
  TFields2 = record x: array[1..229] of Byte; v: Longint end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..229] of Byte; v: Pointer end;
  PFields3 = ^TFields3;
  TFields4 = record x: array[1..33] of Byte; v: Byte end;
  PFields4 = ^TFields4;
  TFields5 = record x: array[1..58] of Byte; v: Byte end;
  PFields5 = ^TFields5;
  TFields6 = record x: array[1..33] of Byte; v: String end;
  PFields6 = ^TFields6;
  TFields7 = record x: array[1..76] of Byte; v: Byte end;
  PFields7 = ^TFields7;
  TFields8 = record x: array[1..75] of Byte; v: Byte end;
  PFields8 = ^TFields8;
  TFields9 = record x: array[1..63] of Byte; v: Byte end;
  PFields9 = ^TFields9;
  TItems2 = array[0..16249] of Longint;
  TFields10 = record x: array[1..245] of Byte; v: Longint end;
  PFields10 = ^TFields10;
  TFields11 = record x: array[1..245] of Byte; v: Pointer end;
  PFields11 = ^TFields11;
  TFields12 = record x: array[1..108] of Byte; v: TStr40 end;
  PFields12 = ^TFields12;
  TFields13 = record x: array[1..2] of Byte; v: TStr30 end;
  PFields13 = ^TFields13;
  TFields14 = record x: array[1..33] of Byte; v: TStr24 end;
  PFields14 = ^TFields14;
  TFields15 = record x: array[1..59] of Byte; v: Longint end;
  PFields15 = ^TFields15;
  TFields16 = record x: array[1..149] of Byte; v: TStr40 end;
  PFields16 = ^TFields16;
  TView = record case Byte of 0: (FieldValue: Byte);
    1: (FieldText: String);
    2: (FieldData: TStr30);
    3: (Filler: array[1..31] of Byte; FieldValue2: Byte);
    4: (Filler2: array[1..31] of Byte; FieldText2: String);
    5: (Filler3: array[1..31] of Byte; FieldData2: TStr24);
    6: (Filler4: array[1..64] of Byte; FieldValue3: Byte);
    7: (Filler5: array[1..64] of Byte; FieldText3: String);
    8: (Filler6: array[1..64] of Byte; FieldData3: TStr8);
    9: (Filler7: array[1..76] of Byte; FieldValue4: Byte);
    10: (Filler8: array[1..76] of Byte; FieldText4: String);
    11: (Filler9: array[1..76] of Byte; FieldData4: TStr24);
    12: (Filler10: array[1..106] of Byte; FieldValue5: Byte);
    13: (Filler11: array[1..106] of Byte; FieldText5: String);
    14: (Filler12: array[1..106] of Byte; FieldData5: TStr40);
    15: (Filler13: array[1..147] of Byte; FieldValue6: Byte);
    16: (Filler14: array[1..147] of Byte; FieldText6: String);
    17: (Filler15: array[1..147] of Byte; FieldData6: TStr40);
    18: (Filler16: array[1..190] of Byte; FieldValue7: Byte);
    19: (Filler17: array[1..190] of Byte; FieldText7: String);
    20: (Filler18: array[1..190] of Byte; FieldData7: TStr8);
    21: (Filler19: array[1..199] of Byte; FieldValue8: Byte);
    22: (Filler20: array[1..199] of Byte; FieldText8: String);
    23: (Filler21: array[1..199] of Byte; FieldData8: TStr8);
    24: (Filler22: array[1..208] of Byte; FieldValue9: Byte);
    25: (Filler23: array[1..208] of Byte; FieldText9: String);
    26: (Filler24: array[1..208] of Byte; FieldData9: TStr8) end;
  TFields17 = record x: array[1..2] of Byte; v: TView end;
  PFields17 = ^TFields17;
var
  PbFiArea8Value: Byte absolute PbFiArea8;
  EntrArea12Value: Byte absolute EntrArea12;
  WritArea95Count: Longint absolute WritArea95;
  PbFiArea7Value: Byte absolute PbFiArea7;
  WritArea32Value: Byte absolute WritArea32;
  WritArea41Word: Word absolute WritArea41;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  LogCArea3Index: Integer absolute LogCArea3;
  WritArea91Value: Byte absolute WritArea91;
  PbFiArea6Ptr: Pointer absolute PbFiArea6;
  PbFiArea6Count: Longint absolute PbFiArea6;
  PbFiArea8Ptr: Pointer absolute PbFiArea8;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  DownArea21Index: Integer absolute DownArea21;
  DownArea21Word: Word absolute DownArea21;
  WritArea94Ptr: Pointer absolute WritArea94;
  SetuArea9Index: Integer absolute SetuArea9;
  WritArea96Word: Word absolute WritArea96;
  PbFiArea17Ptr: Pointer absolute PbFiArea17;
  PbFiArea18Ptr: Pointer absolute PbFiArea18;
  PbFiArea8View: TItems absolute PbFiArea8;
  WritArea92View: TItems2 absolute WritArea92;
procedure ClearPbFiles;
procedure UpdatePbFiles;
procedure PbFilesSetClose(Arg: Longint);
procedure SetSize;
function ClearSave(Arg: Byte): Byte;
implementation

{$F+}
procedure ClearPbFiles;
begin
  FillChar(PbFiArea3, 101, 0);                                        { Initialise the work area. }
  FillChar(PbFiArea8Value, 2004, 0);
  EntrArea13 := 1;
  EntrArea12Value := 1;
  EntrArea11 := 1;
  WritArea95Count := 65537;
  GetDate(WritArea31, WritArea32, PhonArea27, PbFiArea);
  PbFiArea7Value := WritArea32Value;
end;

{$F+}
procedure UpdatePbFiles;
var
  Num: Word;
  Total: Integer;
  Num2: Word absolute Total;
begin
  RandSeed := PbFiArea4 + 3456;
  for Num := 1 to LogCArea3 do
  begin
    for Total := 0 to 246 do
    begin
      Mem[Seg(PByte(PbFiArea8View[Num])^): Ofs(PFields(PbFiArea8View[Num])^.v) + Num2] := Mem[Seg(
PByte(PbFiArea8View[Num])^): Ofs(PFields(PbFiArea8View[Num])^.v) + Num2] xor StriMessGetStriMess41(256);
    end;
  end;
end;

{$F+}
procedure PbFilesSetClose(Arg: Longint);
var
  Dispatch31: TFile;
  Temp: TByteArray248;
  Temp2: TByteArray4;
  Temp3: TByteArray2;
  Value: Byte absolute Temp;
  Num3: Word absolute Temp2;
begin
  { Associate the file with its DOS name. }
  Assign(Dispatch31, StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.BAD');
  Erase(Dispatch31);
  KeysArea22 := IOResult;
  Assign(Dispatch31, StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.REC');
  Rewrite(Dispatch31, 1);
  KeysArea22 := IOResult;
  BlockRead(PbFiArea20, PbFiArea3, 101);
  KeysArea22 := IOResult;
  EntrArea13 := 1;
  EntrArea12Value := 1;
  EntrArea11 := 1;
  WritArea95Count := 65537;
  GetDate(WritArea31, WritArea32, PhonArea27, PbFiArea);              { Read the system date. }
  PbFiArea7Value := WritArea32Value;
  WritArea41 := Arg;
  WritArea42 := 101;
  WritArea41 := WritArea41 - WritArea42;
  WritArea43 := 247;
  WritArea41 := WritArea41 div WritArea43;
  LogCArea3 := WritArea41Word;
  BlockWrite(Dispatch31, PbFiArea3, 101);
  KeysArea22 := IOResult;
  repeat
    ClearLogCfg(Value);
    BlockRead(PbFiArea20, Value, 247, Num3);                          { Read the next block. }
    KeysArea22 := IOResult;
    BlockWrite(Dispatch31, Value, 247);
    KeysArea22 := IOResult;
  until (Num3 = 0) or (Num3 <> 247);
  Close(Dispatch31);
  KeysArea22 := IOResult;
  Close(PbFiArea20);
  KeysArea22 := IOResult;
  Rename(PbFiArea20, StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.BAD');
  KeysArea22 := IOResult;                                             { Check the file operation. }
  Rename(Dispatch31, StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.FON');
  KeysArea22 := IOResult;
  Assign(PbFiArea20, StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.FON');
  Reset(PbFiArea20, 1);
  KeysArea22 := IOResult;
end;

{$F+}
procedure SetSize;
var
  Total: Longint;
  Num4: Word;
  Value2: Byte;
  Temp4: TByteArray5;
  Temp5: TStr17;
  Temp6: TStr16 absolute Temp5;
  vCl: Longint absolute Temp4;
  vCp: Pointer absolute Temp4;
  Idx: Integer absolute Num4;
begin
  if ClosArea65 <> 0 then
  begin
    ClearSave(0);
  end;
  ClosArea65 := 0;
  FillChar(PbFiArea3, 101, 0);                                        { Initialise the work area. }
  Assign(PbFiArea20, StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.FON');
  Reset(PbFiArea20, 1);
  KeysArea22 := IOResult;
  if KeysArea22 <> 0 then
  begin
    FindFirst(StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.PBK', 32, SearchRec(ModeArea76View));
    if (DosStatus = 0) and (DialogsGetDialogs11('Phonebook not found, but backup was found, load instead ?', 0, 1) <> 0)
  then
    begin
      Assign(PbFiArea20, StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.PBK');
      Reset(PbFiArea20, 1);                                           { Open an existing file. }
      KeysArea22 := IOResult;
    end;
  end;
  if KeysArea22 = 0 then
  begin
    Total := FileSize(PbFiArea20);
    if Total<101 then
    begin
      if DialogsGetDialogs11('Bad phonebook (Size: '+StriMessGetStriMess2(Total)+'), Delete ?', 0, 1) <> 0 then
      begin
        {$I+}Erase(PbFiArea20);
        KeysArea22 := 2;
      end
      else
      begin
        TermKeysUpdateTermKeys8('You cannot use the phonebook with this header', 1);
        Exit;
      end;
    end
    else if (Total - 101) mod 247<>0 then
    begin
      Num4 := DialogsGetDialogs13('Phonebook has an incorrect size ?', 'Recover as much as possible',
  'Delete and create new',
'Exit and fix yourself', 3, 1);
      case Num4 of
        1:
          begin
            PbFilesSetClose(Total);
          end;
        2:
          begin
            Erase(PbFiArea20);                                        { Remove the file from disk. }
            KeysArea22 := 1;
          end;
        3:
          begin
            Exit;
          end;
      end;
    end;
  end;
  if KeysArea22 = 0 then
  begin
    {$I-}BlockRead(PbFiArea20, PbFiArea3, 101);
    if LogCArea3Index * 247 + 8192>MaxAvail then                      { Check the largest free heap block. }
    begin
      TermKeysUpdateTermKeys8('Not enough memory to load phonebook', 1);
      Exit;
    end;
    if WritArea91Value > 26 then
    begin
      WritArea91Value := 26;
      PbFiArea6Ptr := nil;
    end;
    if PbFiArea6Count<>0 then
    begin
      Temp6 := DialogsGetDialogs19('Phonebook request');
      vCl := GetPhoneUI(Temp5);
      if PbFiArea6Count<>vCl then
      begin
        TermKeysUpdateTermKeys8('Password did not match', 1);
        Exit;
      end;
      DosUti26UpdateDosUti2610;
    end;
    if (SetuArea44 <> 0) and (LogCArea3 <> 0) then
    begin
      EntrArea12Value := 1;
      EntrArea11 := 1;
    end;
    if LogCArea3Index > 500 then
    begin
      LogCArea3 := 500;
    end;
    Value2 := 0;
    for SetuArea9 := 0 to LogCArea3 do
    begin
      GetMem(PbFiArea8View[SetuArea9], 249);                          { Allocate the work area. }
      PWord(PbFiArea8View[SetuArea9])^ := 0;
      ClearLogCfg(PFields(PbFiArea8View[SetuArea9])^.v);
      BlockRead(PbFiArea20, PFields(PbFiArea8View[SetuArea9])^.v, 247);
      if IOResult <> 0 then
      begin
        if Value2 = 0 then
        begin
          TermKeysUpdateTermKeys8('Error in phonebook adjusting size', 1);
        end;
        Value2 := 1;
        FreeMem(PbFiArea8View[SetuArea9], 249);                       { Return the work area to the heap. }
        Dec(LogCArea3);
      end;
    end;
    Close(PbFiArea20);
    KeysArea22 := IOResult;
    Assign(PbFiArea20, StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.FON');
    ClosArea65 := 1;
    if PbFiArea3 <> 0 then
    begin
      TermKeysUpdateTermKeys7('Decrypting phone directory');
      UpdatePbFiles;
      ColoSeleUpdateColoSele28;
    end;
    if (PFields2(PbFiArea8Ptr)^.v>864000) or (PFields2(PbFiArea8Ptr)^.v<0) then
    begin
      PFields3(PbFiArea8Ptr)^.v := nil;
    end;
    { Locate the text in the string. }
    if (Pos('.9', PbFiArea5) = 0) and (Pos('1.', PbFiArea5) = 0) then
    begin
      for SetuArea9 := 1 to LogCArea3 do
      begin
        if (PFields4(PbFiArea8View[SetuArea9])^.v = 25) or (PFields5(PbFiArea8View[SetuArea9])^.v
> 12) and (PFields5(PbFiArea8View[SetuArea9])^.v < 255) then
        begin
          Delete(PFields6(PbFiArea8View[SetuArea9])^.v, 1, 1);
          PFields5(PbFiArea8View[SetuArea9])^.v := 0;
        end;
        if (PFields7(PbFiArea8View[SetuArea9])^.v < 1) or (PFields7(PbFiArea8View[SetuArea9])^.v
> 3) then
        begin
          PFields7(PbFiArea8View[SetuArea9])^.v := 1;
        end;
        Inc(PFields8(PbFiArea8View[SetuArea9])^.v);
      end;
    end;
    if Pos('1.51', PbFiArea5) = 1 then                                { Locate the text in the string. }
    begin
      for SetuArea9 := 1 to LogCArea3 do
      begin
        FillChar(PFields9(PbFiArea8View[SetuArea9])^.v, 3, 0);
      end;
    end;
    GetDate(WritArea31, WritArea32, PhonArea27, PbFiArea);
    if (PbSeArea368 <> 0) and (PbFiArea7Value <> WritArea32) then
    begin
      LastKey := 89;                                                  { Check the keyboard input. }
      TermKeysUpdateTermKeys7('Update monthly costs ?  Y/n    ');
      DosUti28ReadTimeDosUti28(8);
      while (KeyReady = 0) and (DosUti28GetDosUti28(8)<30) do
      begin
        ColoSeleUpdateColoSele14(33, 2, StriMessGetStriMess(30 - DosUti28GetDosUti28(8), 2));
      end;
      ColoSeleUpdateColoSele28;
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;                                       { Check the keyboard input. }
      end;
      if (DosUti26GetDosUti2619(LastKey) = 89) or (LastKey = 13) then
      begin
        if PbFiArea7Value > WritArea32 then
        begin
          Num4 := WritArea32 + 12 - PbFiArea7Value;
        end
        else
        begin
          Num4 := WritArea32 - PbFiArea7Value;
        end;
        for SetuArea9 := 1 to Num4 do
        begin
          for DownArea21Index := 2 to 12 do
          begin
            WritArea92View[DownArea21Word - 1] := WritArea92View[DownArea21Word];
          end;
        end;
        vCp := nil;
        for Num4 := 0 to LogCArea3 do
        begin
          Inc(vCl, PFields10(PbFiArea8View[Num4])^.v);
          PFields11(PbFiArea8View[Num4])^.v := nil;
        end;
        Inc(WritArea93, vCl);
        WritArea94Ptr := nil;
        PbFiArea7Value := WritArea32Value;
      end;
      DosUti26UpdateDosUti2610;
    end;
  end
  else
  begin
    TermKeysUpdateTermKeys8('No phone directory found, creating new', 1);
    ClearPbFiles;
    WritArea91 := 'Private phonebook';
    GetMem(PbFiArea8Ptr, 249);                                        { Allocate the work area. }
    ClearLogCfg(PFields(PbFiArea8Ptr)^.v);
    PWord(PbFiArea8Ptr)^ := 0;
    PFields12(PbFiArea8Ptr)^.v := 'Manual dial';
    ClosArea72 := 1;
    if SetuArea7 <> 139 then
    begin
      ClosArea72 := DialogsGetDialogs11('Insert DAN BBS in top', 0, 0);
    end;
    if ClosArea72 <> 0 then
    begin
      for SetuArea9Index := 1 to 14 do
      begin
        Inc(LogCArea3);
        GetMem(PbFiArea8View[LogCArea3], 249);                        { Allocate the work area. }
        PWord(PbFiArea8View[LogCArea3])^ := 0;
        ClearLogCfg(PFields(PbFiArea8View[LogCArea3])^.v);
      end;
      WritArea96Word := LogCArea3;
      PFields13(PbFiArea9)^.v := #196'Get newest Terminate here'#196;
      PFields14(PbFiArea9)^.v := (#196#196#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196#196#196#196);
      PFields13(PbFiArea10)^.v := ' '#218#196#196#196#196#196#196#196#196#191;
      PFields13(PbFiArea11)^.v := ' '#179'        '#192#191'     V34, ZyXEL';
      PFields13(PbFiArea12)^.v := ' '#179'  '#218#196#196#191'   '#179'  VFC/HST/TERBO';
      PFields13(PbFiArea13)^.v := ' '#179'  '#192#196#196#217'   '#179'           ISDN';
      PFields13(PbFiArea14)^.v := ' '#179' AN BBS '#218#217;
      PFields13(PbFiArea15)^.v := ' '#192#196#196#196#196#196#196#196#196#217;
      PFields13(PbFiArea17Ptr)^.v := (#196#196#196#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196#196#196#196#196#196);
      PFields14(PbFiArea17Ptr)^.v := (#196#196#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196#196#196#196);
      PFields14(PbFiArea11)^.v := '43623990';
      PFields14(PbFiArea12)^.v := '43621655';
      PFields14(PbFiArea13)^.v := '43661070';
      PFields15(PbFiArea11)^.v := 19200;
      PFields15(PbFiArea12)^.v := 14400;
      PFields15(PbFiArea13)^.v := 64000;
      if PbSeArea53 <> 45 then
      begin
        for Idx := 4 to 6 do
        begin
          PFields14(PbFiArea8View[Num4])^.v := ModeArea55+'45 '+PFields6(PbFiArea8View[Num4])^.v;
        end;
      end;
      PFields12(PbFiArea11)^.v := '20 ZyXEL 28800 lines ring-down';
      PFields12(PbFiArea12)^.v := 'V34, VFC, Hst, v32bis, v32';
      PFields12(PbFiArea13)^.v := 'ISDN data lines = 15000 CPS,1mb/min';
      if PbSeArea53 <> 45 then
      begin
        PFields16(PbFiArea9)^.v := (#218#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#191);
        PFields16(PbFiArea10)^.v := #179' This is how a ring-down number works '#179;
        PFields16(PbFiArea11)^.v := (#195#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#180);
        PFields16(PbFiArea12)^.v := #179' If star number is busy, it will      '#179;
        PFields16(PbFiArea13)^.v := #179' connect you to another free line.    '#179;
        PFields16(PbFiArea14)^.v := #179' It''s handled automatically by the    '#179;
        PFields16(PbFiArea15)^.v := #179' phonecompany, to insure you to always'#179;
        PFields16(PbFiArea16)^.v := #179' get through if not all lines are busy'#179;
        PFields16(PbFiArea17Ptr)^.v := (#192#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#217);
      end
      else
      begin
        PFields16(PbFiArea9)^.v := (#218#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#191);
        PFields16(PbFiArea10)^.v := #179'    S'#134'dan virker et stjerne nummer    '#179;
        PFields16(PbFiArea11)^.v := (#195#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#180);
        PFields16(PbFiArea12)^.v := #179' Hvis hovednummeret er optaget vil du '#179;
        PFields16(PbFiArea13)^.v := #179'  automatisk blive omstillet til den  '#179;
        PFields16(PbFiArea14)^.v := #179' f'#155'rste frie linie hos DAN BBS, s'#134' du '#179;
        PFields16(PbFiArea15)^.v := #179' altid kan v'#145're sikker p'#134' at komme ind'#179;
        PFields16(PbFiArea16)^.v := #179'   hvis ikke alle linier er optaget   '#179;
        PFields16(PbFiArea17Ptr)^.v := (#192#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#217);
      end;
      PFields13(PbFiArea18Ptr)^.v := 'Press P for reg./support-sites';
    end;
    ClearSave(1);
    ClosArea65 := 1;
  end;
end;

{$F+}
function ClearSave(Arg: Byte): Byte;
var
  Temp7: TStr100;
begin
  ClearSave := 0;
  if SetuArea53 <> 0 then
  begin
    if SetuArea54 <> 0 then
    begin
      { Associate the file with its DOS name. }
      Assign(ImpoArea17, StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.2BK');
      Erase(ImpoArea17);
      KeysArea22 := IOResult;
      Assign(ImpoArea17, StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.PBK');
      Rename(ImpoArea17, StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.2BK');
    end;
    Assign(ImpoArea17, StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.PBK');
    Erase(ImpoArea17);
    KeysArea22 := IOResult;
    Assign(ImpoArea17, StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.FON');
    { Change the DOS filename. }
    Rename(ImpoArea17, StriMessGetStriMess38(PbFiArea19+PbFiArea2)+'.PBK');
    KeysArea22 := IOResult;
  end;
  Rewrite(PbFiArea20, 1);
  if IOResult = 0 then
  begin
    PbFiArea3 := 0;
    PbFiArea5 := KeysArea4;
    for SetuArea9 := 0 to LogCArea3 do
    begin
      with PFields17(PbFiArea8View[SetuArea9])^.v do
      begin
        Temp7 := FieldText;
        FillChar(FieldValue, 31, 0);                                  { Initialise the work area. }
        FieldData := Temp7;
        Temp7 := FieldText2;
        FillChar(FieldValue2, 25, 0);
        FieldData2 := Temp7;
        Temp7 := FieldText3;
        FillChar(FieldValue3, 9, 0);
        FieldData3 := Temp7;
        Temp7 := FieldText4;
        FillChar(FieldValue4, 25, 0);
        FieldData4 := Temp7;
        Temp7 := FieldText5;
        FillChar(FieldValue5, 41, 0);                                 { Initialise the work area. }
        FieldData5 := Temp7;
        Temp7 := FieldText6;
        FillChar(FieldValue6, 41, 0);
        FieldData6 := Temp7;
        Temp7 := FieldText7;
        FillChar(FieldValue7, 9, 0);
        FieldData7 := Temp7;
        Temp7 := FieldText8;
        FillChar(FieldValue8, 9, 0);
        FieldData8 := Temp7;
        Temp7 := FieldText9;
        FillChar(FieldValue9, 9, 0);                                  { Initialise the work area. }
        FieldData9 := Temp7;
      end;
    end;
    if SetuArea64 <> 0 then
    begin
      PbFiArea3 := 1;
      Randomize;
      PbFiArea4 := StriMessGetStriMess41(40000);
      UpdatePbFiles;
    end;
    BlockWrite(PbFiArea20, PbFiArea3, 101);                           { Write the buffered data. }
    if IOResult <> 0 then
    begin
      WriteTermScr('Error saving phonebook', 1);
    end;
    for SetuArea9 := 0 to LogCArea3 do
    begin
      BlockWrite(PbFiArea20, PFields(PbFiArea8View[SetuArea9])^.v, 247);
      if IOResult <> 0 then
      begin
        WriteTermScr('Error saving phonebook', 1);
      end;
      if Arg = 0 then
      begin
        FreeMem(PbFiArea8View[SetuArea9], 249);                       { Return the work area to the heap. }
        PbFiArea8View[SetuArea9] := nil;
      end;
    end;
    if Arg = 0 then
    begin
      ClosArea65 := 0;
      LogCArea3 := 0;
    end
    else if SetuArea64 <> 0 then
    begin
      UpdatePbFiles;
    end;
    Close(PbFiArea20);                                                { Release the file handle. }
    KeysArea22 := IOResult;
    if SetuArea74 <> 0 then
    begin
      CpuProbeUpdateCpuProbe15;
    end;
    ClearSave := 1;
  end
  else
  begin
    TermKeysUpdateTermKeys8('Could not save phonebook', 1);
  end;
end;

end.
