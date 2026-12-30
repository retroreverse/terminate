{ Object initialisation and cleanup. }
{$G+,A+}
unit TwoObje;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, DosUti31, TermKeys, LineTime, DosUti26, ColoSele,
  DosUti28, WritRese, DosUti27, StriMess, StriHelp, OpCrt;
type TTwoObjeObject=object F: array[1..128] of Byte;
  constructor InitTwoObje(Arg: TStr79);
  destructor DoneTwoObje;
end; PTwoObjeObject=^TTwoObjeObject;
type TTwoObjeObject2=object F: array[1..304] of Byte;
  constructor InitTwoObje2(Arg: TStr79);
  destructor DoneTwoObje2;
end; PTwoObjeObject2=^TTwoObjeObject2;
type
  PTFile = ^TFile;
  PTFileB = ^TFileB;
  PPointer = ^Pointer;
  PLongint = ^Longint;
  TFields = record x: array[1..244] of Byte; v: Byte end;
  PFields = ^TFields;
  TFields2 = record x: array[1..245] of Byte; v: Pointer end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..249] of Byte; v: Pointer end;
  PFields3 = ^TFields3;
  TFields4 = record x: array[1..253] of Byte; v: Byte end;
  PFields4 = ^TFields4;
  TItems = array[0..16249] of Pointer;
  PFields5 = ^TItems;
  PDataFields = ^PTwoObjeObject;
  PByte = ^Byte;
  TFields5 = record x: array[1..245] of Byte; v: Longint end;
  TFields6 = record x: array[1..249] of Byte; v: Longint end;
  TView = record case Byte of 0: (FieldText: String);
    1: (Filler: array[1..76] of Byte; FieldValue: Byte);
    2: (Filler2: array[1..77] of Byte; FieldText2: String);
    3: (Filler3: array[1..128] of Byte; FieldText3: String);
    4: (Filler4: array[1..179] of Byte; FieldText4: String);
    5: (Filler5: array[1..230] of Byte; FieldText5: String);
    6: (Filler6: array[1..425] of Byte; FieldValue2: Byte) end;
  PFields6 = ^TView;
  TFields7 = record x: array[1..253] of Byte; v: String end;
  TItems2 = array[0..6499] of TStr9;
  PString = ^String;
  TFields8 = record x: array[1..425] of Byte; v: Byte end;
  PFields7 = ^TFields8;
  TItems3 = array[0..64999] of Byte;
  TFields9 = record x: array[1..384] of Byte; v: Word end;
  TFields10 = record x: array[1..386] of Byte; v: Word end;
  TFields11 = record x: array[1..388] of Byte; v: Word end;
  TFields12 = record x: array[1..390] of Byte; v: Word end;
  TFields13 = record x: array[1..51] of Byte; v: String end;
  TFields14 = record x: array[1..76] of Byte; v: Byte end;
  TFields15 = record x: array[1..77] of Byte; v: String end;
  TFields16 = record x: array[1..128] of Byte; v: String end;
  TFields17 = record x: array[1..179] of Byte; v: String end;
  TFields18 = record x: array[1..230] of Byte; v: String end;
  TFields19 = record x: array[1..281] of Byte; v: String end;
  TFields20 = record x: array[1..332] of Byte; v: String end;
  TFields21 = record x: array[1..358] of Byte; v: String end;
  TFields22 = record x: array[1..392] of Byte; v: Word end;
  TFields23 = record x: array[1..423] of Byte; v: Word end;
  TFields24 = record x: array[1..394] of Byte; v: Byte end;
  TItems4 = array[0..1249] of TStr51;
  TFields25 = record x: array[1..395] of Byte; v: Byte end;
  TFields26 = record x: array[1..396] of Byte; v: Byte end;
  TFields27 = record x: array[1..51] of Byte; v: Byte end;
  TFields28 = record x: array[1..51] of Byte; v: TStr24 end;
  TFields29 = record x: array[1..77] of Byte; v: TStr50 end;
  TFields30 = record x: array[1..128] of Byte; v: TStr50 end;
  TFields31 = record x: array[1..179] of Byte; v: TStr50 end;
  TFields32 = record x: array[1..230] of Byte; v: TStr50 end;
  TFields33 = record x: array[1..281] of Byte; v: TStr50 end;
  TFields34 = record x: array[1..332] of Byte; v: TStr25 end;
  TFields35 = record x: array[1..358] of Byte; v: TStr25 end;
  TFields36 = record x: array[1..384] of Byte; v: Byte end;
  TFields37 = record x: array[1..386] of Byte; v: Byte end;
  TFields38 = record x: array[1..388] of Byte; v: Byte end;
  TFields39 = record x: array[1..390] of Byte; v: Byte end;
  TFields40 = record x: array[1..392] of Byte; v: Byte end;
  TFields41 = record x: array[1..423] of Byte; v: Byte end;
  TFields42 = record x: array[1..397] of Byte; v: String end;
  TFields43 = record x: array[1..397] of Byte; v: TStr25 end;
  TFields44 = record x: array[1..39] of Byte; v: String end;
var
  AllCharsView: TSet32 absolute AllChars;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  SetuArea13Ptr: Pointer absolute SetuArea13;
  LogCArea2Text: String absolute LogCArea2;
  ModeArea40Count: Longint absolute ModeArea40;
  WritArea38Value: Byte absolute WritArea38;
  CostArea27Text: String absolute CostArea27;
  WeekdayNamesView: TItems2 absolute WeekdayNames;
  ModeArea26View: TItems3 absolute ModeArea26;
  ModeArea52View: TItems4 absolute ModeArea52;
  ModeArea55View: TItems4 absolute ModeArea55;
function TwoObjeClearWrite(Arg2: Byte): TStr20;
function TwoObjeSeekRead(var Arg3; Arg4: Longint; var Arg2): Word;
function TwoObjeSeekWrite(var Arg3; Arg4: Longint; var Arg2): Word;
procedure SeekTwoObje(var Arg2);
function TwoObjeGetUser(var Arg2): Longint;
procedure UpdateTwoObje(Arg4: Longint; var Arg2);
procedure TwoObjeUpdateTwoObje(var Arg2);
procedure ClearTwoObje(Arg4: Longint; var Arg2);
function GetTwoObje(Arg4: Byte; var Arg2): TStr50;
procedure TwoObjeUpdateTwoObje3(var Arg2);
function TwoObjeGetTwoObje(var Arg4; Arg2: Longint): Byte;
function TwoObjeGetTwoObje2(Arg2: Byte): TStr50;
implementation

{$F+}
function TwoObjeClearWrite(Arg2: Byte): TStr20;
begin
  case Arg2 of
    83:
      begin
        TwoObjeClearWrite := 'Supervisor';
      end;
    67:
      begin
        TwoObjeClearWrite := 'Co-Sysop';
      end;
    80:
      begin
        TwoObjeClearWrite := 'Privileged';
      end;
  else
    TwoObjeClearWrite := 'Normal';
  end;
end;

{$F+}
constructor TTwoObjeObject.InitTwoObje(Arg: TStr79);
var
  Temp: TByteArray86;
  Value: Byte;
  Temp2: TByteArray29;
  Value2: Byte;
  Temp3: TByteArray37;
  Temp4: TByteArray282;
  Temp5: TByteArray76;
  Value3: Byte absolute Temp5;
  Temp6: TStr50 absolute Temp5;
  Value4: Byte absolute Temp4;
  Temp7: TFields28 absolute Temp5;
  Temp8: TStr25 absolute Temp3;
  Value5: Byte absolute Temp2;
begin
  FileMode := 194;
  Assign(PTFile(@Self)^, Arg);                                        { Associate the file with its DOS name. }
  Reset(PTFile(@Self)^, 512);
  if IOResult <> 0 then
  begin
    Rewrite(PTFile(@Self)^, 512);
    if IOResult <> 0 then
    begin
      Fail;
    end
    else
    begin
      FillChar(Value3, 512, 0);                                       { Initialise the work area. }
      Temp6 := PbSeArea351;
      Value4 := 83;
      Temp7.v := DialogsGetDialogs10;
      Temp8 := CostArea50;
      Value2 := 1;
      Value5 := 1;
      Write(PTFileB(@Self)^, Value3);
      FillChar(Value3, 512, 0);
      Temp6 := 'Guest';
      Value := 2;
      Value4 := 78;
      Value2 := 1;
      Value5 := 1;
      Write(PTFileB(@Self)^, Value3);                                 { Send the next part of the output. }
    end;
  end;
end;

{$F+}
destructor TTwoObjeObject.DoneTwoObje;
begin
  Close(PTFile(@Self)^);
  if IOResult <> 0 then
  begin
  end;
end;

{$F+}
function TwoObjeSeekRead(var Arg3; Arg4: Longint; var Arg2): Word;
begin
  TwoObjeSeekRead := 65535;
  Seek(TFile(Arg2), Arg4);                                            { Position the file before the next transfer. }
  if IOResult = 0 then
  begin
    Read(TFileB(Arg2), Byte(Arg3));
    if IOResult = 0 then
    begin
      TwoObjeSeekRead := 0;
    end;
  end;
end;

{$F+}
function TwoObjeSeekWrite(var Arg3; Arg4: Longint; var Arg2): Word;
begin
  TwoObjeSeekWrite := 65535;
  Seek(TFile(Arg2), Arg4);                                            { Position the file before the next transfer. }
  if IOResult = 0 then
  begin
    Write(TFileB(Arg2), Byte(Arg3));
    if IOResult = 0 then
    begin
      TwoObjeSeekWrite := 0;
    end;
  end;
end;

{$F+}
procedure SeekTwoObje(var Arg2);
var
  Addr: Longint;
  Temp9: Longint;
  Temp10: TByteArray86;
  Value6: Byte;
  Temp11: TByteArray425;
  Addr2: Pointer absolute Addr;
  Addr3: Pointer absolute Temp9;
  Value7: Byte absolute Temp11;
begin
  Addr2 := nil;
  Addr3 := nil;
  {$I+}for Addr := 0 to FileSize(TFile(Arg2)) - 1 do                  { Get the file length in records. }
  begin
    TwoObjeSeekRead(Value7, Addr, Byte(Arg2));
    if Value6 and 1 = 0 then
    begin
      TwoObjeSeekWrite(Value7, Temp9, Byte(Arg2));
      Inc(Temp9);
    end;
  end;
  Seek(TFile(Arg2), Temp9);
  Truncate(TFile(Arg2));
end;

{$F+}
function TwoObjeGetUser(var Arg2): Longint;
begin
  TwoObjeGetUser := FileSize(TFile(Arg2));                            { Get the file length in records. }
end;

{$F+}
constructor TTwoObjeObject2.InitTwoObje2(Arg: TStr79);
var
  Value8: Byte;
begin
  PPointer(@Self)^ := nil;
  PLongint(@Self)^ := Longint(New(PTwoObjeObject, InitTwoObje(Arg)));
  if PLongint(@Self)^=0 then
  begin
    Fail;
    Exit;
  end;
  PFields(@Self)^.v := ScreenRows - 6;                                { Allow for the current screen height. }
  if PFields(@Self)^.v shl 9 + 10000>MaxAvail then
  begin
    Fail;
    Exit;
  end;
  PFields2(@Self)^.v := nil;
  PFields3(@Self)^.v := nil;
  PFields4(@Self)^.v := 0;
  for Value8 := 1 to PFields(@Self)^.v do
  begin
    GetMem(PFields5(@Self)^[Value8], 512);                            { Allocate the work area. }
  end;
  WriteMemory(1, 1, ScreenCols, ScreenRows, CostArea20, CostArea21, 0, 0, HostArea15, '');
  ColoSeleUpdateColoSele16(1, 1, ModeArea44, 'Terminate User Editor');
  ColoSeleUpdateColoSele16(1, 2, InfoArea10, ClearStriMess(196, ScreenCols));
  ColoSeleUpdateColoSele16(1, ScreenRows - 3, InfoArea10, ClearStriMess(196, ScreenCols));
  ColoSeleUpdateColoSele16(1, ScreenRows - 2, ModeArea44, (' Enter=Edit  A=Add user  C=Copy user  D'+
  'el=Delete user  S=Search,N=Next  P=Pack'));
end;

{$F+}
destructor TTwoObjeObject2.DoneTwoObje2;
var
  Value9: Byte;
begin
  for Value9 := 1 to PFields(@Self)^.v do
  begin
    FreeMem(PFields5(@Self)^[Value9], 512);                           { Return the work area to the heap. }
  end;
  ColoSeleUpdateColoSele28;
  Dispose(PDataFields(@Self)^, DoneTwoObje);
end;

{$F+}
procedure UpdateTwoObje(Arg4: Longint; var Arg2);
var
  Value10: Word;
  Value11: Byte;
  Addr: TByteArray1;
begin
  if Arg4<0 then
  begin
    Pointer(Arg4) := nil;
  end;
  Value11 := 0;
  Value10 := 0;
  while (Value10 = 0) and (Value11 < TFields(Arg2).v) do
  begin
    Value10 := TwoObjeSeekRead(PByte(TItems(Arg2)[Value11 + 1])^, Value11 + Arg4, PByte(Pointer(Arg2))^);
    if Value10 = 0 then
    begin
      Inc(Value11);
    end;
  end;
  TFields5(Arg2).v := Arg4;
  TFields6(Arg2).v := Value11;
end;

{$F+}
procedure TwoObjeUpdateTwoObje(var Arg2);
var
  Value9: Byte;
  Value10: Byte;
  Temp12: TStr51;
  Temp13: TStr50 absolute Temp12;
  Value12: Byte absolute Temp12;
begin
  for Value9 := 1 to TFields(Arg2).v do
  begin
    if Value9<=TFields6(Arg2).v then
    begin
      with PFields6(TItems(Arg2)[Value9])^ do
      begin
        if FieldValue2 and 1 = 1 then
        begin
          Value10 := ClosArea99;
        end
        else
        begin
          Value10 := 32;
        end;
        Temp13 := FieldText2;
        if Value12 = 0 then
        begin
          Temp13 := FieldText3;
        end;
        if Value12 = 0 then
        begin
          Temp13 := FieldText4;
        end;
        if Value12 = 0 then
        begin
          Temp13 := FieldText5;
        end;
        ColoSeleUpdateColoSele16(1, Value9 + 2, CostArea21, Chr(Value10)+StriMessGetStriMess(Value9 + TFields5(Arg2).v,
  6)+' '+StriMessClearStriMess(Copy(FieldText, 1,
30), 31)+StriMessClearStriMess(Copy(Temp12, 1, 30), 31)+StriMessClearStriMess(TwoObjeClearWrite(FieldValue), 11));
      end;
    end
    else
    begin
      ColoSeleUpdateColoSele16(1, Value9 + 2, CostArea21, ClearStriMess(32, ScreenCols));
    end;
  end;
end;

{$F+}
procedure ClearTwoObje(Arg4: Longint; var Arg2);
var
  Dispatch28: TByteArray116;
  Value13: Byte;
  Dispatch29: TByteArray3;
  Temp14: TByteArray316;
  Temp15: TByteArray76;
  Value14: Byte absolute Temp15;
  Value15: Byte absolute Dispatch28;
  Value16: Byte absolute Temp14;
  Num: Word absolute Dispatch29;
begin
  if Arg4=-1 then
  begin
    FillChar(Value14, 512, 0);                                        { Initialise the work area. }
    Value13 := 1;
    Value15 := 1;
    Value16 := 78;
    Value16 := CostArea39;
    Num := CostArea40;
  end
  else
  begin
    TwoObjeSeekRead(Value14, Arg4, PByte(Pointer(Arg2))^);
  end;
  TwoObjeSeekWrite(Value14, TwoObjeGetUser(PByte(Pointer(Arg2))^), PByte(Pointer(Arg2))^);
end;

{$F+}
function GetTwoObje(Arg4: Byte; var Arg2): TStr50;
var
  Addr: Longint;
  Temp9: Longint;
  Value17: Byte;
  Value18: Byte absolute Addr;
  Value19: Byte absolute Temp9;
  {$F+}
  procedure TwoObjeUpdateTwoObje2;
  var
    Temp16: TStr153;
    Temp17: TStr25;
    Temp18: TStr101;
    Temp19: TStr101;
    Temp20: TStr127;
    Value20: Byte;
    Temp21: TByteArray5;
    Total: Longint absolute Temp21;
    Value21: Byte absolute Temp20;
    Temp22: Boolean absolute Value20;
    Temp23: TFields13 absolute Temp20;
    Temp24: TFields15 absolute Temp20;
    Temp25: TFields13 absolute Temp19;
    Temp26: TFields13 absolute Temp18;
    Temp27: TFields44 absolute Temp16;
  begin
    if (Addr<=1) or (Temp9>=Addr) then
    begin
      Exit;
    end;
    Total := Temp9;
    repeat
      Inc(Total);
      TwoObjeSeekRead(Value21, Total - 1, PByte(Pointer(Arg2))^);
      { Locate the text in the string. }
      Temp22 := (Integer(Pos(TFields7(Arg2).v, StriHelpGetStriHelp12(Temp20))) > 0) or (Integer(Pos(TFields7(Arg2).v,
  StriHelpGetStriHelp12(
Temp23.v))) > 0) or (Integer(Pos(TFields7(Arg2).v, StriHelpGetStriHelp12(Temp24.v))) > 0) or (Integer(Pos(
TFields7(Arg2).v, StriHelpGetStriHelp12(Temp19))) > 0) or (Integer(Pos(TFields7(Arg2).v, StriHelpGetStriHelp12(
  Temp25.v))) > 0)
or (Integer(Pos(TFields7(Arg2).v, StriHelpGetStriHelp12(Temp18))) > 0) or (Integer(Pos(TFields7(Arg2).v,
  StriHelpGetStriHelp12(
Temp26.v))) > 0) or (Integer(Pos(TFields7(Arg2).v, StriHelpGetStriHelp12(Temp17))) > 0) or (Integer(Pos(TFields7(
Arg2).v, StriHelpGetStriHelp12(Temp16))) > 0) or (Integer(Pos(TFields7(Arg2).v, StriHelpGetStriHelp12(Temp27.v))) > 0);
    until (Total>=Addr) or (KeyReady <> 0) or (Value20 <> 0);
    if Value20 <> 0 then
    begin
      Temp9 := Total;
      if TFields(Arg2).v>=Addr then
      begin
        Value17 := Value19;
      end
      else if Addr - Temp9>=TFields(Arg2).v then
      begin
        Value17 := 1;
      end
      else
      begin
        Value17 := Word(TFields(Arg2).v - (Addr - Temp9));
      end;
      UpdateTwoObje(Temp9 - Value17, Byte(Arg2));
      TwoObjeUpdateTwoObje(Byte(Arg2));
    end;
  end;

  {$F+}
  procedure TwoObjeUpdateSearch;
  var
    Temp28: TByteArray1;
  begin
    CostArea := 1;
    if TermKeysGetTermKeys17(TFields4(Arg2).v, 'Search users', 50, AllCharsView) = 13 then
    begin
      TwoObjeUpdateTwoObje2;
    end;
    CostArea := 0;
  end;

  {$F+}
  procedure TwoObjeUpdateUser;
  begin
    if TFields(Arg2).v<Addr then
    begin
      Value17 := TFields(Arg2).v;
    end
    else
    begin
      Value17 := Value18;
    end;
    Temp9 := Addr;
    UpdateTwoObje(Temp9 - TFields(Arg2).v, Byte(Arg2));
    TwoObjeUpdateTwoObje(Byte(Arg2));
  end;

begin
  GetTwoObje := '';
  LastKey := 0;                                                       { Check the keyboard input. }
  Value17 := 1;
  Temp9 := 1;
  UpdateTwoObje(TFields5(Arg2).v, Byte(Arg2));
  TwoObjeUpdateTwoObje(Byte(Arg2));
  repeat
    DosUti26UpdateDosUti2611('HOSTSETT.HLP', 'User database manager^n');
    ColoArea12 := 0;
    ColoSeleUpdateColoSele16(ScreenCols - 24, 1, CostArea22, DosUti28ReadTimeDosUti282+' ('+Copy(
  WeekdayNamesView[DosUti28ReadDateDosUti28], 1, 3)+')  '+ReadDateDosUti28);
    ColoArea12 := 1;
    Addr := TwoObjeGetUser(PByte(Pointer(Arg2))^);
    MoveCursor(9, Value17 + 2);                                       { Position the cursor in the window. }
    ColoSeleUpdateColoSele10(1, Value17 + 2, ScreenCols, Value17 + 2, CostArea23);
    LastKey := DosUti26GetDosUti2619(GetDosUti27);
    ColoSeleUpdateColoSele10(1, Value17 + 2, ScreenCols, Value17 + 2, CostArea21);
    case LastKey of
      315:
        begin
          SetupIntlUpdateSetupIntl9;
        end;
      13:
        begin
          if Addr>0 then
          begin
            if Arg4 <> 0 then
            begin
              GetTwoObje := PString(TItems(Arg2)[Value17])^;
              LastKey := 27;                                          { Check the keyboard input. }
            end
            else if (TwoObjeGetTwoObje(PByte(TItems(Arg2)[Value17])^, Temp9) <> 0) and (DialogsGetDialogs11(
  'Save changes', 0, 1) <>
0) then
            begin
              TwoObjeSeekWrite(PByte(TItems(Arg2)[Value17])^, Temp9 - 1, PByte(Pointer(Arg2))^);
              UpdateTwoObje(Temp9 - Value17, Byte(Arg2));
              TwoObjeUpdateTwoObje(Byte(Arg2));
            end;
          end;
        end;
      327:
        begin
          Value17 := 1;
          Temp9 := 1;
          UpdateTwoObje(0, Byte(Arg2));
          TwoObjeUpdateTwoObje(Byte(Arg2));
        end;
      335:
        begin
          TwoObjeUpdateUser;
        end;
      336:
        begin
          if (Addr>0) and (Temp9<Addr) then
          begin
            Inc(Temp9);
            if Value17 = TFields(Arg2).v then
            begin
              UpdateTwoObje(Temp9 - Value17, Byte(Arg2));
              TwoObjeUpdateTwoObje(Byte(Arg2));
            end
            else
            begin
              Inc(Value17);
            end;
          end;
        end;
      328:
        begin
          if (Addr>0) and (Temp9>1) then
          begin
            Dec(Temp9);
            if Value17 = 1 then
            begin
              UpdateTwoObje(Temp9 - Value17, Byte(Arg2));
              TwoObjeUpdateTwoObje(Byte(Arg2));
            end
            else
            begin
              Dec(Value17);
            end;
          end;
        end;
      329:
        begin
          if Temp9>1 then
          begin
            Dec(Temp9, TFields(Arg2).v);
            if Temp9<1 then
            begin
              Temp9 := 1;
            end;
            Value17 := 1;
            UpdateTwoObje(Temp9 - Value17, Byte(Arg2));
            TwoObjeUpdateTwoObje(Byte(Arg2));
          end;
        end;
      337:
        begin
          if Temp9<Addr then
          begin
            Inc(Temp9, TFields(Arg2).v);
            if Temp9>Addr then
            begin
              Temp9 := Addr;
            end;
            if TFields(Arg2).v<Addr then
            begin
              Value17 := TFields(Arg2).v;
            end
            else
            begin
              Value17 := Value18;
            end;
            UpdateTwoObje(Temp9 - TFields(Arg2).v, Byte(Arg2));
            TwoObjeUpdateTwoObje(Byte(Arg2));
          end;
        end;
      339:
        begin
          if Temp9>0 then
          begin
            PFields7(TItems(Arg2)[Value17])^.v := PFields7(TItems(Arg2)[Value17])^.v xor 1;
            TwoObjeSeekWrite(PByte(TItems(Arg2)[Value17])^, Temp9 - 1, PByte(Pointer(Arg2))^);
            UpdateTwoObje(Temp9 - Value17, Byte(Arg2));
            TwoObjeUpdateTwoObje(Byte(Arg2));
          end;
        end;
      65, 338:
        begin
          ClearTwoObje(-1, Byte(Arg2));
          Addr := TwoObjeGetUser(PByte(Pointer(Arg2))^);
          TwoObjeUpdateUser;
        end;
      67, 302:
        begin
          ClearTwoObje(Temp9 - 1, Byte(Arg2));
          Addr := TwoObjeGetUser(PByte(Pointer(Arg2))^);
          TwoObjeUpdateUser;
        end;
      80:
        begin
          if (Addr>0) and (DialogsGetDialogs11('Pack user base', 0, 0) <> 0) then
          begin
            SeekTwoObje(PByte(Pointer(Arg2))^);
            Value17 := 1;
            Temp9 := 1;
            UpdateTwoObje(0, Byte(Arg2));
            TwoObjeUpdateTwoObje(Byte(Arg2));
          end;
        end;
      78, 305:
        begin
          if TFields4(Arg2).v = 0 then
          begin
            TwoObjeUpdateSearch;
          end
          else
          begin
            TwoObjeUpdateTwoObje2;
          end;
        end;
      83, 287:
        begin
          TwoObjeUpdateSearch;
        end;
    end;
  until (LastKey = 27) or (LastKey = 301);                            { Check the keyboard input. }
  LastKey := 0;
end;

{$F+}
procedure TwoObjeUpdateTwoObje3(var Arg2);
var
  Value9: Byte;
  Value10: Byte;
  Temp9: TStr5;
  Temp29: TStr4 absolute Temp9;
  Temp30: TItems3 absolute Temp9;
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - 10, 11, CentreCol + 10, 16, CostArea20, CostArea21, 3, 1, HostArea15, ' Change security ');
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, TwoObjeClearWrite(78));
  ColoSeleUpdateColoSele14(2, 2, TwoObjeClearWrite(80));
  ColoSeleUpdateColoSele14(2, 3, TwoObjeClearWrite(67));
  ColoSeleUpdateColoSele14(2, 4, TwoObjeClearWrite(83));
  ColoSeleUpdateColoSele10(2, 1, 2, 4, ModeArea44);
  Temp29 := 'NPCS';
  Value9 := Pos(Chr(Byte(Arg2)), Temp9);                              { Locate the text in the string. }
  for Value10 := 1 to 4 do
  begin
    ModeArea26View[Value10] := Temp30[Value10];
  end;
  DosUti26UpdateDosUti2611('HOSTSETT.HLP', '');
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  LastKey := DosUti26ClearDosUti26(1, 4, Value9, CostArea23, 1, 0, 0);
  if LastKey = 13 then
  begin
    Byte(Arg2) := Temp30[Value9];
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
function TwoObjeGetTwoObje(var Arg4; Arg2: Longint): Byte;
  {$F+}
  procedure TwoObjeUpdateDial;
  var
    Total2: Longint;
    Total3: Longint;
  begin
    CostArea99 := CostArea22;
    Total3 := ReadDateDosUti31;
    Total2 := TFields9(Arg4).v;
    if TFields9(Arg4).v = 0 then
    begin
      ColoSeleUpdateColoSele14(20, 11, ClearStriMess(32, 50));
    end
    else
    begin
      ColoSeleUpdateColoSele14(20, 11, DialogsGetDialogs23(TFields9(Arg4).v)+'  '+StriMessGetStriMess(Total2 - Total3, 6)+
  ' days left');
    end;
    Total2 := TFields10(Arg4).v;
    if TFields10(Arg4).v = 0 then
    begin
      ColoSeleUpdateColoSele14(20, 12, ClearStriMess(32, 50));
    end
    else
    begin
      ColoSeleUpdateColoSele14(20, 12, DialogsGetDialogs23(TFields10(Arg4).v)+'  '+StriMessGetStriMess(Total3 - Total2,
  6)+' days since');
    end;
    Total2 := TFields11(Arg4).v;
    if TFields11(Arg4).v = 0 then
    begin
      ColoSeleUpdateColoSele14(20, 13, ClearStriMess(32, 50));
    end
    else
    begin
      ColoSeleUpdateColoSele14(20, 13, DialogsGetDialogs23(TFields11(Arg4).v)+'  '+StriMessGetStriMess(Total3 - Total2,
  6)+' days since');
      ColoSeleUpdateColoSele14(52, 13, DosUti28GetDosUti285(TFields12(Arg4).v));
    end;
  end;

begin
  TwoObjeGetTwoObje := 0;
  WriteMemory(1, 1, ScreenCols, ScreenRows, 0, 0, 0, 0, 0, '');
  WriteMemory(1, 3, ScreenCols, 21, CostArea20, CostArea21, 1, 0, HostArea15, ' Record '+StriMessGetStriMess2(Arg2)+' ');
  ColoSeleUpdateColoSele16(18, 0, CostArea20, #194);
  ColoSeleUpdateColoSele11(18, 1, 18, 17, 179);
  ColoSeleUpdateColoSele14(18, 18, #193);
  ColoSeleUpdateColoSele16(2, 19, ModeArea44, 'Alt-D Dial user');
  TermKeysUpdateTermKeys16(2, 1, 'N', 'Name');
  TermKeysUpdateTermKeys16(2, 2, 'P', 'Password');
  TermKeysUpdateTermKeys16(2, 3, 'S', 'Security');
  TermKeysUpdateTermKeys16(2, 4, 'O', 'Organisation');
  TermKeysUpdateTermKeys16(2, 5, 'A', 'Address');
  TermKeysUpdateTermKeys16(2, 6, 'D', 'Address');
  TermKeysUpdateTermKeys16(2, 7, 'R', 'Address');
  TermKeysUpdateTermKeys16(2, 8, 'C', 'Comment');
  TermKeysUpdateTermKeys16(2, 9, 'T', 'Data phone');
  TermKeysUpdateTermKeys16(2, 10, 'V', 'Voice phone');
  TermKeysUpdateTermKeys16(2, 11, 'E', 'Expire date');
  TermKeysUpdateTermKeys16(2, 12, 'F', 'First call');
  TermKeysUpdateTermKeys16(2, 13, 'L', 'Last call');
  TermKeysUpdateTermKeys16(2, 14, 'I', 'Time per day');
  TermKeysUpdateTermKeys16(2, 15, 'M', 'Time used today');
  TermKeysUpdateTermKeys16(2, 16, 'G', 'Guest');
  TermKeysUpdateTermKeys16(2, 17, 'K', 'Callback');
  ColoSeleUpdateColoSele16(20, 1, CostArea22, String(Arg4));
  ColoSeleUpdateColoSele14(20, 2, TermKeysGetTermKeys14(TFields13(Arg4).v));
  ColoSeleUpdateColoSele14(20, 3, TwoObjeClearWrite(TFields14(Arg4).v));
  ColoSeleUpdateColoSele14(20, 4, TFields15(Arg4).v);
  ColoSeleUpdateColoSele14(20, 5, TFields16(Arg4).v);
  ColoSeleUpdateColoSele14(20, 6, TFields17(Arg4).v);
  ColoSeleUpdateColoSele14(20, 7, TFields18(Arg4).v);
  ColoSeleUpdateColoSele14(20, 8, TFields19(Arg4).v);
  ColoSeleUpdateColoSele14(20, 9, TFields20(Arg4).v);
  ColoSeleUpdateColoSele14(20, 10, TFields21(Arg4).v);
  ColoSeleUpdateColoSele14(20, 14, StriMessGetStriMess2(TFields22(Arg4).v));
  ColoSeleUpdateColoSele14(20, 15, StriMessGetStriMess2(TFields23(Arg4).v));
  ColoSeleUpdateColoSele14(20, 16, StriMessGetStriMess28(Ord(TFields8(Arg4).v and 2 = 2)));
  if TFields24(Arg4).v <> 0 then
  begin
    ColoSeleUpdateColoSele14(20, 17, Chr(ClosArea99));
  end;
  repeat
    LogCArea2Text := 'NPSOADRCTVEFLIMGK';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    TwoObjeUpdateDial;
    LineTimeOpenLine(29);
    DosUti26UpdateDosUti2611('HOSTSETT.HLP', 'User database manager^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    ModeArea4 := 1;
    ModeArea40Count := 18874707;
    LastKey := DosUti26ClearDosUti26(1, 17, TwoOArea2, CostArea23, 1, 17, 1);
    if LastKey = 288 then
    begin
      WritArea38 := DialogsGetDialogs13('Send dial command to device', 'Dial voice', 'Dial data', 'Exit', 0, 1);
      if WritArea38Value in [1..2] then
      begin
        if WritArea38 = 1 then
        begin
          WritReseUpdateDial(ModeArea52View[TFields25(Arg4).v]+TFields21(Arg4).v+
ModeArea55View[TFields26(Arg4).v], 0);
        end
        else if WritArea38 = 2 then
        begin
          WritReseUpdateDial(ModeArea52View[TFields25(Arg4).v]+TFields20(Arg4).v+
ModeArea55View[TFields26(Arg4).v], 0);
        end;
        TermKeysUpdateTermKeys7('Press SPACE after picking up phone');
        LastKey := GetDosUti27;                                       { Check the keyboard input. }
        if (WritArea38 = 1) or (WritArea38 = 2) and (DialogsGetDialogs11('Hangup line', 1, 1) <> 0) then
        begin
          DialogsUpdateCarrier2(0);
        end;
        ColoSeleUpdateColoSele28;
        LastKey := 0;
      end;
    end
    else if LastKey = 339 then
    begin
      case TwoOArea2 of
        11:
          begin
            TFields9(Arg4).v := 0;
            ColoSeleUpdateColoSele14(20, 11, ClearStriMess(32, 50));
          end;
        12:
          begin
            TFields10(Arg4).v := 0;
            ColoSeleUpdateColoSele14(20, 12, ClearStriMess(32, 50));
          end;
        13:
          begin
            TFields11(Arg4).v := 0;
            TFields12(Arg4).v := 0;
            ColoSeleUpdateColoSele14(20, 13, ClearStriMess(32, 50));
          end;
      end;
    end
    else if LastKey = 13 then
    begin
      TwoObjeGetTwoObje := 1;
      case TwoOArea2 of
        1:
          begin
            { Check the keyboard input. }
            LastKey := WritReseGetWritRese2(20, TwoOArea2, 51, TStr50(Arg4));
          end;
        2:
          begin
            CostArea2 := 0;
            SetDialogsPassword(TFields27(Arg4).v);
            repeat
              LastKey := WritReseGetWritRese2(20, TwoOArea2, 25, TFields28(Arg4).v);
            until (LastKey = 27) or (DialogsAllocBufferPassword(TFields27(Arg4).v, 24, 1) <> 0);
            CostArea2 := 1;
            ColoSeleUpdateColoSele16(20, 2, CostArea22, StriMessClearStriMess(TermKeysGetTermKeys14(TFields13(Arg4).v),
  24));
          end;
        3:
          begin
            TwoObjeUpdateTwoObje3(TFields14(Arg4).v);
            if (TFields14(Arg4).v = 83) and (TFields27(Arg4).v = 0) then
            begin
              TermKeysUpdateTermKeys9('Disabling Supervisor flag, must have password defined', 30, 1);
              TFields14(Arg4).v := 78;
            end;
            ColoSeleUpdateColoSele16(20, 3, CostArea22, StriMessClearStriMess(TwoObjeClearWrite(TFields14(Arg4).v), 30));
          end;
        4:
          begin
            { Check the keyboard input. }
            LastKey := WritReseGetWritRese2(20, TwoOArea2, 51, TFields29(Arg4).v);
          end;
        5:
          begin
            LastKey := WritReseGetWritRese2(20, TwoOArea2, 51, TFields30(Arg4).v);
          end;
        6:
          begin
            LastKey := WritReseGetWritRese2(20, TwoOArea2, 51, TFields31(Arg4).v);
          end;
        7:
          begin
            { Check the keyboard input. }
            LastKey := WritReseGetWritRese2(20, TwoOArea2, 51, TFields32(Arg4).v);
          end;
        8:
          begin
            LastKey := WritReseGetWritRese2(20, TwoOArea2, 51, TFields33(Arg4).v);
          end;
        9:
          begin
            LastKey := WritReseGetWritRese2(20, TwoOArea2, 26, TFields34(Arg4).v);
          end;
        10:
          begin
            { Check the keyboard input. }
            LastKey := WritReseGetWritRese2(20, TwoOArea2, 26, TFields35(Arg4).v);
          end;
        11:
          begin
            if TFields9(Arg4).v = 0 then
            begin
              TFields9(Arg4).v := ReadDateDosUti31 + 365;
            end;
            UpdateDigits(TFields36(Arg4).v, ' User record expiration date ');
          end;
        12:
          begin
            if TFields10(Arg4).v = 0 then
            begin
              TFields10(Arg4).v := ReadDateDosUti31;
            end;
            UpdateDigits(TFields37(Arg4).v, ' Date for first call ');
          end;
        13:
          begin
            if TFields11(Arg4).v = 0 then
            begin
              TFields11(Arg4).v := ReadDateDosUti31;
            end;
            if TFields12(Arg4).v = 0 then
            begin
              TFields12(Arg4).v := DosUti28ReadTimeDosUti284;
            end;
            UpdateDigits(TFields38(Arg4).v, ' Date for last call ');
            TwoObjeUpdateDial;
            if (LastKey <> 27) and (TFields11(Arg4).v <> 0) then      { Check the keyboard input. }
            begin
              DosUti26GetDosUti2618(52, TwoOArea2, CostArea22, SetuArea17, TFields39(Arg4).v);
            end;
          end;
        14:
          begin
            LastKey := DosUti26GetDosUti2614(20, TwoOArea2, CostArea22, SetuArea17, 4, 9999, TFields40(Arg4).v);
            ColoSeleUpdateColoSele16(20, TwoOArea2, CostArea22, StriMessGetStriMess2(TFields22(Arg4).v));
          end;
        15:
          begin
            { Check the keyboard input. }
            LastKey := DosUti26GetDosUti2614(20, TwoOArea2, CostArea22, SetuArea17, 4, 9999, TFields41(Arg4).v);
            ColoSeleUpdateColoSele16(20, TwoOArea2, CostArea22, StriMessGetStriMess2(TFields23(Arg4).v));
          end;
        16:
          begin
            TFields8(Arg4).v := TFields8(Arg4).v xor 2;
            ColoSeleUpdateColoSele14(20, 16, StriMessGetStriMess28(Ord(TFields8(Arg4).v and 2 = 2)));
          end;
        17:
          begin
            ColoSeleUpdateColoSele30;
            WriteMemory(CentreCol - 12, 6, CentreCol + 38, 11, CostArea20, CostArea21, 3, 1, HostArea15,
  ' Callback setting ');
            CostArea99 := CostArea20;
            ColoSeleUpdateColoSele11(17, 1, 17, 4, CostArea5);
            ColoSeleUpdateColoSele14(17, 0, Chr(CostArea3));
            ColoSeleUpdateColoSele14(17, 5, Chr(CostArea4));
            CostArea99 := CostArea21;
            TermKeysUpdateTermKeys16(2, 1, 'C', 'Callback');
            TermKeysUpdateTermKeys16(2, 2, 'D', 'Dial prefix');
            TermKeysUpdateTermKeys16(2, 3, 'I', 'Dial suffix');
            TermKeysUpdateTermKeys16(2, 4, 'P', 'Phone number');
            CostArea99 := CostArea22;
            ColoSeleUpdateColoSele14(19, 1, TermKeysGetTermKeys21(TFields24(Arg4).v));
            ColoSeleUpdateColoSele14(19, 2, ModeArea52View[TFields25(Arg4).v]);
            ColoSeleUpdateColoSele14(19, 3, ModeArea55View[TFields26(Arg4).v]);
            ColoSeleUpdateColoSele14(19, 4, TFields42(Arg4).v);
            repeat
              LogCArea2Text := 'CDIP';
              Move(CostArea8, CostArea9, LogCArea2);                  { Copy the data to the destination. }
              LineArea := ('Do you want to call back when this '+'username is entered in the hostmode');
              LineArea2 := 'Which dial prefix do you want to use for callback and Alt-D';
              LineArea3 := 'Which dial suffix do you want to use for callback and Alt-D';
              LineArea4 := 'Which phone number this user has';
              DosUti26UpdateDosUti2611('HOSTSETT.HLP', '^hCallback settings^n');
              SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
              LastKey := DosUti26ClearDosUti26(1, 4, TwoOArea, CostArea23, 1, 16, 1);
              if LastKey = 13 then
              begin
                case TwoOArea of
                  1:
                    begin
                      Inc(TFields24(Arg4).v);
                      if TFields24(Arg4).v > 2 then
                      begin
                        TFields24(Arg4).v := 0;
                      end;
                      ColoSeleUpdateColoSele16(19, 1, CostArea22, TermKeysGetTermKeys21(TFields24(Arg4).v));
                    end;
                  2:
                    begin
                      ModemEdUpdateDial(TFields25(Arg4).v);
                      CostArea99 := CostArea22;
                      ColoSeleUpdateColoSele14(19, 2, StriMessClearStriMess(ModeArea52View[TFields25(Arg4).v], 30));
                    end;
                  3:
                    begin
                      ModemEdUpdateDial2(TFields26(Arg4).v);
                      CostArea99 := CostArea22;
                      ColoSeleUpdateColoSele14(19, 3, StriMessClearStriMess(ModeArea55View[TFields26(Arg4).v], 25));
                    end;
                  4:
                    begin
                      { Check the keyboard input. }
                      LastKey := WritReseGetWritRese2(19, 4, 25, TFields43(Arg4).v);
                    end;
                end;
              end;
            until LastKey = 27;
            ColoSeleUpdateColoSele28;
            ColoSeleUpdateColoSele31;
            LastKey := 0;
            if TFields24(Arg4).v <> 0 then
            begin
              ColoSeleUpdateColoSele16(20, TwoOArea2, CostArea22, Chr(ClosArea99));
            end
            else
            begin
              ColoSeleUpdateColoSele16(20, TwoOArea2, CostArea22, ' ');
            end;
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
    ColoArea12 := 0;
    ColoSeleUpdateColoSele14(1, ScreenRows, ClearStriMess(32, ScreenCols));
    ColoArea12 := 1;
  until (LastKey = 27) or (LastKey = 301);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele28;
  LastKey := 0;
end;

{$F+}
function TwoObjeGetTwoObje2(Arg2: Byte): TStr50;
var
  Addr: Pointer;
  Total4: Longint absolute Addr;
  Temp31: PTwoObjeObject2 absolute Addr;
begin
  Addr := nil;
  Total4 := Longint(New(PTwoObjeObject2, InitTwoObje2(CostArea27Text+'T-USERS.BBS')));
  if Total4=0 then
  begin
    Exit;
  end;
  TwoObjeGetTwoObje2 := GetTwoObje(Arg2, PByte(Addr)^);
  Dispose(Temp31, DoneTwoObje2);                                      { Release the heap storage. }
end;

end.
