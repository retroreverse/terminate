{ File transfers. }
{$G+,A+}
unit FileTran;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, TermScr, AsynPro9, TermKeys, DownUplo, ClosRe10,
  ClosUser, DosUti23, AsynPro2, AsynPro3, AsynPro4, AsynPro5, AsynPro6, ConnStri, DosUti24, AsynPro7, DosUti26, ColoSele,
  DosUti28, WritRese, DosUti27, TimeSlic, StriMess, StriHelp, OpCrt;
type
  TFields = record x: array[1..258] of Byte; v: Byte end;
  PPointer = ^Pointer;
  PFields = ^TFields;
  TFields2 = record x: array[1..260] of Byte; v: Byte end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..259] of Byte; v: Byte end;
  PFields3 = ^TFields3;
  TFields4 = record x: array[1..258] of Byte; v: String end;
  PFields4 = ^TFields4;
  TItem = record v: Byte; x: array[1..46] of Byte end;
  TItems = array[0..1381] of TItem;
  TItems2 = array[0..1381] of TStr46;
  TFields5 = record x: array[1..6] of Byte; v: Word end;
  TFields6 = record x: array[1..4] of Byte; v: Word end;
  TFields7 = record x: array[1..16] of Byte; v: Word end;
  TFields8 = record x: array[1..2] of Byte; v: Word end;
  TItems3 = array[0..1159] of TStr55;
  PLongint = ^Longint;
  TItem2 = record v: Byte; x: array[1..55] of Byte end;
  TItems4 = array[0..1159] of TItem2;
  TView = record case Byte of 0: (Filler: Byte) end;
  PFields5 = ^TView;
  TFields9 = record x: array[1..249] of Byte; v: Byte end;
  PFields6 = ^TFields9;
  TFields10 = record x: array[1..254] of Byte; v: Word end;
  PFields7 = ^TFields10;
  TItems5 = array[0..5908] of TStr10;
  TView2 = record case Byte of 0: (Filler: array[1..33] of Byte; FieldWord: Word) end;
  PFields8 = ^TView2;
  TItems6 = array[0..1082] of TStr59;
  TFields11 = record x: array[1..237] of Byte; v: Longint end;
  TItems7 = array[0..16249] of Pointer;
  PFields9 = ^TFields11;
  TFields12 = record x: array[1..233] of Byte; v: Longint end;
  PFields10 = ^TFields12;
  TItems8 = array[0..4999] of TStr12;
  TItem3 = record v: Byte; x: array[1..59] of Byte end;
  TItems9 = array[0..1082] of TItem3;
  TItems10 = array[0..21665] of TStr2;
  TItems11 = array[0..64999] of Byte;
  TItems12 = array[0..16249] of TStr3;
  TFields13 = record x: array[1..9] of Byte; v: Longint end;
  PFields11 = ^TFields13;
var
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  FileArea17Ptr: Pointer absolute FileArea17;
  AllCharsView: TSet32 absolute AllChars;
  ModemCharsView: TSet32 absolute ModemChars;
  PhonArea18Text: String absolute PhonArea18;
  FileArea42Value: Byte absolute FileArea42;
  FileArea64Value: Byte absolute FileArea64;
  LogCArea2Text: String absolute LogCArea2;
  WritArea47Value: Byte absolute WritArea47;
  FileArea28Rate: Real absolute FileArea28;
  FileArea13Value: Byte absolute FileArea13;
  FileArea16Value: Byte absolute FileArea16;
  SetupTabValue: Byte absolute SetupTab;
  BusySpinnerValue: Byte absolute BusySpinner;
  FileArea21Ptr: Pointer absolute FileArea21;
  FileArea22Ptr: Pointer absolute FileArea22;
  ClosArea51Ptr: Pointer absolute ClosArea51;
  FileArea65Value: Byte absolute FileArea65;
  FileArea34Count: Longint absolute FileArea34;
  FileArea29Rate: Real absolute FileArea29;
  WritArea39Word: Word absolute WritArea39;
  FileArea27Value: Byte absolute FileArea27;
  FileArea12Flag: Boolean absolute FileArea12;
  FileArea42Flag: Boolean absolute FileArea42;
  ClosArea51Count: Longint absolute ClosArea51;
  FileArea14Value: Byte absolute FileArea14;
  ClosArea51Value: Byte absolute ClosArea51;
  OtherProtocolsView: TStr10 absolute OtherProtocols;
  ClosArea60Word: Word absolute ClosArea60;
  ClosArea70Value: Byte absolute ClosArea70;
  WritArea15Ptr: Pointer absolute WritArea15;
  FileArea25Value: Byte absolute FileArea25;
  DownArea40View2: TItems absolute DownArea40;
  DownArea40View: TItems2 absolute DownArea40;
  ModeArea46View: TItems3 absolute ModeArea46;
  PbSeArea25View: TItems4 absolute PbSeArea25;
  FileArea70View: TItems4 absolute FileArea70;
  FileArea71View: TItems4 absolute FileArea71;
  BlockProtocolsView: TItems5 absolute BlockProtocols;
  FileArea72View: TItems4 absolute FileArea72;
  SetuArea81View2: TItems6 absolute SetuArea81;
  MainArea7View: TItems4 absolute MainArea7;
  PbFiArea8View: TItems7 absolute PbFiArea8;
  FileArea74View: TItems8 absolute FileArea74;
  SetuArea80View3: TItems9 absolute SetuArea80;
  SetuArea80View: TItems6 absolute SetuArea80;
  WeekdayCodesView: TItems10 absolute WeekdayCodes;
  ArchiveTypesView: TItems12 absolute ArchiveTypes;
  ImageTypesView: TItems12 absolute ImageTypes;
  MediaTypesView: TItems12 absolute MediaTypes;
procedure FileTranUpdateEscape(Arg: Byte);
procedure FileTranFindDownload(Arg: Pointer);
procedure UpdateFileTran(Arg: Pointer);
procedure FileTranUpdateFileTran(Arg2: Word; Arg: Word);
procedure FileTranUpdateFile(Arg3: Byte; Arg2: Byte; Arg: Word);
procedure FileTranUpdateFileTran5(Arg3: Pointer; Arg2: Byte; Arg: Byte);
procedure FindFileTran(Arg: Longint);
function FileTranWriteRemove: Byte;
procedure FileTranSetDownload(Arg3: Word; Arg2: Word; Arg: Byte);
function FileTranGetArchive(Arg: TStr79): Byte;
function FileTranSetReset(Arg: Pointer): Byte;
procedure FileTranUpdateFileTran6(Arg4: Word; Arg3: Word; var Arg);
procedure FileTranUpdateFileTran8(Arg5: Longint; Arg6: Byte; Arg4: Byte; Arg3: Byte; Arg: TStr79);
procedure LinkFileTran;
implementation
{$F-} procedure ClearFileTran(Arg6: Byte; Arg4: Byte; Arg3: Byte; Arg7: Real); forward;
{$F-} function GetFileTran(Arg7: Byte): TStr4; forward;
{$F-} procedure FileTranUpdateFileTran2; forward;
{$F-} procedure FileTranUpdateFileTran3; forward;
{$F-} procedure FileTranUpdateFileTran4; forward;
{$F-} function FileTranGetFileTran: Byte; forward;

{$F+}
procedure FileTranUpdateEscape(Arg: Byte);
begin
  if (DosUti24GetDosUti249(WritArea15) <> 0) and (FileArea12 <> 0) then
  begin
    ColoSeleUpdateColoSele30;
    TermKeysUpdateTermKeys7('Press Escape to abort hangup     ');
    DosUti28ReadTimeDosUti28(6);
    while (KeyReady = 0) and (Arg>DosUti28GetDosUti28(6)) do
    begin
      ColoSeleUpdateColoSele14(33, 2, StriMessGetStriMess(Arg - DosUti28GetDosUti28(6), 2));
    end;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
    if KeyReady <> 0 then
    begin
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
      if LastKey <> 27 then
      begin
        DialogsUpdateCarrier2(0);
      end;
    end
    else
    begin
      DialogsUpdateCarrier2(0);
    end;
    LastKey := 27;                                                    { Check the keyboard input. }
  end;
end;

{$F+}
procedure FileTranFindDownload(Arg: Pointer);
var
  Value: Byte;
  Value2: TByteArray1;
begin
  repeat
    if (PFields(PPointer(Arg)^)^.v > 1) and (PFields2(PPointer(Arg)^)^.v = 58) then
    begin
      FileArea17 := ClosRe10GetClosRe104(PFields3(PPointer(Arg)^)^.v - 64);
    end
    else
    begin
      FileArea17 := ClosRe10GetClosRe104(0);
    end;
    { Start the directory search. }
    FindFirst(StriMessGetStriMess23(PFields4(PPointer(Arg)^)^.v)+'*.*', 32, SearchRec(ModeArea76View));
    if DosStatus = 3 then
    begin
      FileArea17Ptr := nil;
    end;
    if FileArea17<=1 then
    begin
      UpdateTransfer(3);
      TermKeysUpdateTermKeys9('Path not available for download', 40, 1);
      Value := FileArea12;
      FileArea12 := 1;
      FileTranUpdateEscape(30);
      FileArea12 := Value;
      if DosUti24GetDosUti249(WritArea15) <> 0 then
      begin
        repeat
          { Check the keyboard input. }
          LastKey := TermKeysGetTermKeys17(DownArea40View2[FileArea51].v, 'New download path', 45,
  AllCharsView-ModemCharsView);
          DownArea40View[FileArea51] := StriMessGetStriMess23(StriMessGetStriMess12(DownArea40View[SetuArea82], [32]));
        until (LastKey = 27) or (TermScrFindDirectory(DownArea40View[SetuArea82]) <> 0);
      end;
      AsynPro6UpdateAsynPro68(Arg, DownArea40View[FileArea51]);
    end;
  until (LastKey = 27) or (FileArea17>=1) or (DosUti24GetDosUti249(WritArea15) = 0);
end;

{$F+}
procedure UpdateFileTran(Arg: Pointer);
begin
  if (FileArea45 <> 0) and (FileArea73 <> 0) then
  begin
    Exit;
  end;
  if PFields(PPointer(Arg)^)^.v = 0 then
  begin
    ColoSeleUpdateColoSele14(13, 16, StriMessClearStriMess(Copy(PhonArea18Text, 1, 45), 45));
  end
  else
  begin
    ColoSeleUpdateColoSele14(13, 16, StriMessClearStriMess(StriMessGetStriMess22(PFields4(PPointer(Arg)^)^.v, 46), 46));
  end;
end;

{$F+}
procedure FileTranUpdateFileTran(Arg2: Word; Arg: Word);
var
  Value: Byte;
  Temp: TByteArray9;
  Addr: Pointer absolute Arg;
begin
  if (FileArea42Value = 0) or (FileArea45 <> 0) and (FileArea73 <> 0) or (AsynPro7GetAsynPro72(FileArea64) = 0) or (
  AsynPro6GetAsynPro64(Addr)=0) then
  begin
    Exit;
  end;
  if SetuArea77 <> 0 then
  begin
    TimeSlicUpdateTimeSlic;
    TimeSlicUpdateTimeSlic;
    TimeSlicUpdateTimeSlic;
    TimeSlicUpdateTimeSlic;
    TimeSlicUpdateTimeSlic;
  end
  else
  begin
    TimeSlicUpdateTimeSlic;
  end;
  UpdateAsynPro7(FileArea64Value, 1);
  CostArea99 := CostArea22;
  if FileArea32 < 40 then
  begin
    if FileArea31 < FileArea32 then
    begin
      FileArea31 := FileArea32;
    end;
    if FileArea24 <> 0 then
    begin
      if FileArea31 <= 40 then
      begin
        ColoSeleUpdateColoSele14(FileArea31 + 17, 12, #177);
        Inc(FileArea31);
      end;
      if FileArea31 > 40 then
      begin
        FileArea31 := FileArea32;
        FileArea24 := 0;
      end;
    end
    else
    begin
      if FileArea31 <= 40 then
      begin
        ColoSeleUpdateColoSele14(FileArea31 + 17, 12, #176);
        Inc(FileArea31);
      end;
      if FileArea31 > 40 then
      begin
        FileArea31 := FileArea32;
        FileArea24 := 1;
      end;
    end;
  end;
  if DosUti28GetDosUti28(1) mod 5=0 then
  begin
    Value := WritReseGetWritRese4(ConnArea14, ConnArea15);
  end;
end;

{$F-}
procedure ClearFileTran(Arg6: Byte; Arg4: Byte; Arg3: Byte; Arg7: Real);
var
  Temp2: Real;
  Value3: Byte;
  Dispatch13: TByteArray49;
  Value4: Byte;
  Value5: Byte;
  TextBuf: String absolute Value5;
begin
  Temp2 := 100.0/(Arg3);
  Value3 := Word(Trunc(Arg7 * 100.0/Temp2));
  if Value3 > Arg3 then
  begin
    Value3 := Arg3;
  end;
  FillChar(Value4, Value3, 219);                                      { Initialise the work area. }
  Value5 := Value3;
  if Value3 <> 0 then
  begin
    ColoSeleUpdateColoSele14(Arg4, Arg6, TextBuf);
  end;
  FileArea32 := Value3 + 1;
end;

{$F+}
procedure FileTranUpdateFile(Arg3: Byte; Arg2: Byte; Arg: Word);
var
  Dispatch12: TStr51;
  Temp3: TStr50 absolute Dispatch12;
begin
  if ((FileArea45 = 0) or (FileArea73 = 0)) and (PortResult <> FileArea33) then
  begin
    ColoSeleUpdateColoSele14(Arg2, Arg3, ClearStriMess(32, 45));
    case PortResult of
      5000:
        begin
          Temp3 := 'Sending unpacked netmail';
        end;
      5001:
        begin
          Temp3 := 'Nothing to send';
        end;
      5002:
        begin
          Temp3 := 'Making file request';
        end;
      5003:
        begin
          Temp3 := 'Sending files';
        end;
      5004:
        begin
          Temp3 := Copy('File not found '+LogCArea2Text, 1, 45);      { Extract the required part of the string. }
        end;
      5005:
        begin
          Temp3 := Copy('Skipping nul file '+LogCArea2Text, 1, 45);
        end;
      5006:
        begin
          Temp3 := Copy('Truncating '+LogCArea2Text, 1, 45);
        end;
      5007:
        begin
          Temp3 := Copy('Deleting '+LogCArea2Text, 1, 45);            { Extract the required part of the string. }
        end;
      6000:
        begin
          Temp3 := 'Auto RTS low while writing activated';
        end;
      9950:
        begin
          Temp3 := 'Skipping file';
        end;
      9951:
        begin
          Temp3 := 'Out of diskspace, skipping file';
        end;
    else
      Temp3 := GetAsynPro9(PortResult mod 10000);
    end;
    ColoSeleUpdateColoSele14(Arg2, Arg3, Dispatch12);
  end;
end;

{$F-}
function GetFileTran(Arg7: Byte): TStr4;
begin
  if Arg7 = 0 then
  begin
    GetFileTran := 'sent';
  end
  else
  begin
    GetFileTran := 'rcvd';
  end;
end;

{$F-}
procedure FileTranUpdateFileTran2;
begin
  if (FileArea45 <> 0) and (FileArea73 <> 0) then
  begin
    Exit;
  end;
  ColoSeleUpdateColoSele14(18, 12, ClearStriMess(176, 40));
  FileArea24 := 1;
  FileArea31 := 1;
  FileArea32 := 1;
  UpdateAsynPro7(FileArea64Value, 1);
end;

{$F-}
procedure FileTranUpdateFileTran3;
begin
  if (FileArea45 <> 0) and (FileArea73 <> 0) then
  begin
    Exit;
  end;
  ColoSeleUpdateColoSele14(18, 12, ClearStriMess(219, 40));
end;

{$F-}
procedure FileTranUpdateFileTran4;
var
  Value: Byte;
begin
  if (FileArea45 = 0) or (FileArea73 = 0) then
  begin
    for Value := 0 to 11 do
    begin
      ColoSeleUpdateColoSele16(0, Value, 7, ClearStriMess(32, 80));
      ColoSeleUpdateColoSele14(0, 22 - Value, ClearStriMess(32, 80));
      AsynPro7UpdateAsynPro73(10);
      if KeyReady <> 0 then
      begin
        Break;
      end;
    end;
    ColoSeleUpdateColoSele16(0, 10, 1, ClearStriMess(196, 80));
    for Value := 0 to 39 do
    begin
      ColoSeleUpdateColoSele16(Value, 10, 1, ' '#196);
      ColoSeleUpdateColoSele14(79 - Value, 10, #196' ');
      AsynPro7UpdateAsynPro73(10);
      if KeyReady <> 0 then
      begin
        Break;
      end;
    end;
  end;
end;

{$F-}
function FileTranGetFileTran: Byte;
var
  Temp4: TByteArray7;
  Temp5: TByteArray6;
  Temp6: TByteArray20;
  Num: Word absolute Temp6;
  Temp7: TFields5 absolute Temp6;
  Temp8: TFields6 absolute Temp6;
  Temp9: TFields7 absolute Temp6;
  Temp10: TFields8 absolute Temp6;
  vEb: Byte absolute Temp5;
  Value6: Byte absolute Temp4;
begin
  Num := 36866;
  Temp7.v := WritArea47Value - 1;
  Temp8.v := 13;
  Temp9.v := SSeg;
  Temp10.v := Ofs(vEb);
  Intr(20, Registers(Temp6));                                         { Call the Serial BIOS. }
  if (Num = 0) and (Temp8.v = 13) then
  begin
    FileTranGetFileTran := Value6;
  end
  else
  begin
    FileTranGetFileTran := 1;
  end;
end;

{$F+}
procedure FileTranUpdateFileTran5(Arg3: Pointer; Arg2: Byte; Arg: Byte);
var
  Value2: Word;
  Temp4: Real;
  Temp5: Real;
  Dispatch3: Word;
  Dispatch4: Longint;
  Dispatch5: Longint;
  Num2: Word;
  Value7: Byte;
  Dispatch11: TStr20;
  Num3: Word;
  Temp11: Boolean;
  Temp12: TByteArray3;
  Temp13: TByteArray20;
  Num4: Word absolute Temp12;
  Value8: Byte absolute Temp11;
  Idx: Integer absolute Value2;
  {$F+}
  procedure FileTranWriteFile;
  begin
    if Dispatch5>0 then
    begin
      Temp5 := FileArea19 - AsynPro6GetAsynPro612(Arg3);
      FileArea28Rate := Temp5/((Dispatch5)/18.2);
    end
    else
    begin
      FileArea28Rate := ConnArea17 div 10;
    end;
    FileArea28Rate := (Int(ProtArea33)/100.0 + 1.0) * FileArea28Rate;
    AsynPro6UpdateAsynPro615(Arg3, Trunc(FileArea28Rate) * 10);
  end;

begin
  if (Arg2 <> 0) and ((FileArea15 <> 1) or (FileArea41 <> 0)) then
  begin
    FileArea13Value := 1;
    if (FileArea45 <> 0) and (FileArea73 <> 0) then
    begin
      ColoSeleUpdateColoSele30;
      WriteMemory(1, 1, 32, 8, CostArea20, CostArea21, 3, 0, HostArea15, ' Blind transfer ');
      ColoSeleUpdateColoSele14(2, 1, 'Filename');
      ColoSeleUpdateColoSele14(2, 2, 'Filesize');
      ColoSeleUpdateColoSele14(2, 4, 'CPS');
      ColoSeleUpdateColoSele14(2, 5, 'H Hangup');
      case AsynPro6GetAsynPro67(Arg3) of
        6, 10:
          begin
            if FileArea69 = 1 then
            begin
              ColoSeleUpdateColoSele14(18, 5, 'S Skip file');
            end;
          end;
      end;
      ColoSeleUpdateColoSele14(11, 5, StriMessGetStriMess28(FileArea12));
      ColoSeleUpdateColoSele14(2, 6, 'Errors');
    end
    else
    begin
      if ScreenRows = 25 then                                         { Allow for the current screen height. }
      begin
        FileArea16Value := 1;
        WriteMemory(1, 1, ScreenCols, 1, 7, 7, 0, 0, 0, '');
      end;
      UpdateConnStri(1);
      WriteMemory(ScreenCols - 79, ScreenRows - 23, ScreenCols, ScreenRows - 1, CostArea20, CostArea21, 3, 0, HostArea15,
  '');
      ColoSeleUpdateColoSele22;
      SetWindow(ScreenCols - 18, ScreenRows - 21, ScreenCols - 2, ScreenRows - 2);
      CostArea99 := CostArea20;
      ColoSeleUpdateColoSele11(59, 1, 59, 21, CostArea5);
      ColoSeleUpdateColoSele8(59, 0, CostArea3);
      ColoSeleUpdateColoSele8(59, 22, CostArea4);
      ColoSeleUpdateColoSele14(0, 7, Chr(CostArea6)+ClearStriMess(InfoArea, 58)+Chr(CostArea7));
      ColoSeleUpdateColoSele14(0, 11, Chr(CostArea6)+ClearStriMess(InfoArea, 58)+Chr(CostArea7));
      ColoSeleUpdateColoSele14(0, 18, Chr(CostArea6)+ClearStriMess(InfoArea, 58)+Chr(CostArea7));
      ColoSeleUpdateColoSele11(15, 1, 15, 10, CostArea5);
      ColoSeleUpdateColoSele8(15, 0, CostArea3);
      ColoSeleUpdateColoSele8(15, 11, 193);
      ColoSeleUpdateColoSele8(15, 7, SetupTabValue);
      ColoSeleUpdateColoSele11(30, 1, 30, 10, CostArea5);
      ColoSeleUpdateColoSele8(30, 0, CostArea3);
      ColoSeleUpdateColoSele8(30, 11, 193);
      ColoSeleUpdateColoSele8(30, 7, SetupTabValue);
      ColoSeleUpdateColoSele11(48, 1, 48, 10, CostArea5);
      ColoSeleUpdateColoSele8(48, 0, CostArea3);
      ColoSeleUpdateColoSele8(48, 11, 193);
      ColoSeleUpdateColoSele8(48, 7, SetupTabValue);
      ColoSeleUpdateColoSele11(11, 12, 11, 17, CostArea5);
      ColoSeleUpdateColoSele8(11, 11, 194);
      ColoSeleUpdateColoSele8(11, 18, SetupTabValue);
      ColoSeleUpdateColoSele11(11, 19, 11, 21, CostArea5);
      ColoSeleUpdateColoSele8(11, 22, CostArea4);
      ColoSeleUpdateColoSele11(31, 19, 31, 21, CostArea5);
      ColoSeleUpdateColoSele8(31, 18, 194);
      ColoSeleUpdateColoSele8(31, 22, CostArea4);
      ColoSeleUpdateColoSele14(61, 0, Chr(ModeArea6)+' File transfer '+Chr(ModeArea5));
      ColoSeleUpdateColoSele10(62, 0, 76, 0, HostArea15);
      CostArea99 := CostArea21;
      ColoSeleUpdateColoSele14(2, 1, 'Protocol');
      ColoSeleUpdateColoSele14(2, 2, 'Check/size');
      ColoSeleUpdateColoSele14(2, 3, 'File name');
      ColoSeleUpdateColoSele14(2, 4, 'File size');
      ColoSeleUpdateColoSele14(2, 5, 'Bytes '+GetFileTran(FileArea69));
      ColoSeleUpdateColoSele14(2, 6, 'Bytes left');
      ColoSeleUpdateColoSele14(2, 8, 'Throughput');
      ColoSeleUpdateColoSele14(2, 9, 'Efficiency');
      ColoSeleUpdateColoSele14(2, 10, 'Diskspace');
      ColoSeleUpdateColoSele14(32, 1, 'Total errors');
      ColoSeleUpdateColoSele14(32, 2, 'Total blocks');
      ColoSeleUpdateColoSele14(32, 3, 'Blocks '+GetFileTran(FileArea69));
      ColoSeleUpdateColoSele14(32, 4, 'Blocks left');
      ColoSeleUpdateColoSele14(32, 5, 'Total '+StriMessClearStriMess2(WritArea112, 5));
      ColoSeleUpdateColoSele14(32, 6, 'Costs '+StriMessClearStriMess2(WritArea112, 5));
      ColoSeleUpdateColoSele14(32, 8, 'Estimated time');
      ColoSeleUpdateColoSele14(32, 9, 'Elapsed time');
      ColoSeleUpdateColoSele14(32, 10, 'Remaining time');
      ColoSeleUpdateColoSele14(2, 12, 'Progress');
      ColoSeleUpdateColoSele14(2, 13, 'Connect');
      ColoSeleUpdateColoSele14(2, 14, 'Status');
      ColoSeleUpdateColoSele14(2, 15, 'Log');
      ColoSeleUpdateColoSele14(2, 16, 'Path');
      ColoSeleUpdateColoSele14(2, 17, 'Device');
      if (FileArea15 <> 1) and (FileArea69 = 1) then
      begin
        ColoSeleUpdateColoSele9(2, 16, ModeArea44);
      end;
      ColoSeleUpdateColoSele14(2, 19, 'Info');
      ColoSeleUpdateColoSele14(2, 20, 'Hangup');
      ColoSeleUpdateColoSele14(2, 21, 'Skip');
      ColoSeleUpdateColoSele14(13, 19, 'RTS write');
      ColoSeleUpdateColoSele14(13, 20, 'Hardflow');
      ColoSeleUpdateColoSele14(13, 21, 'Softflow');
      ColoSeleUpdateColoSele14(33, 19, 'ISDN B-channels');
      ColoSeleUpdateColoSele14(33, 20, #24' Add');
      ColoSeleUpdateColoSele14(33, 21, #25' Remove');
      if BusySpinnerValue > 0 then
      begin
        Num4 := FileTranGetFileTran;
        if (DosUti24GetDosUti249(WritArea15) <> 0) and (Num4 = 0) then
        begin
          Num4 := 1;
        end;
        ColoSeleUpdateColoSele16(49, 19, CostArea22, StriMessGetStriMess2(Num4));
        if DownArea19 <> 0 then
        begin
          ColoSeleUpdateColoSele14(51, 19, '(cFos)');
        end;
        ColoSeleUpdateColoSele10(33, 20, 33, 21, ModeArea44);
      end;
      ColoSeleUpdateColoSele10(2, 19, 2, 20, ModeArea44);
      case AsynPro6GetAsynPro67(Arg3) of
        6, 10:
          begin
            if FileArea69 = 1 then
            begin
              ColoSeleUpdateColoSele9(2, 21, ModeArea44);
            end;
          end;
      end;
      CostArea99 := CostArea22;
      ColoSeleUpdateColoSele14(26, 8, 'CPS');
      with PFields5(PPointer(PPointer(Arg3)^)^)^ do
      begin
        ColoSeleUpdateColoSele14(13, 17, ModeArea46View[FileArea52]);
        ColoSeleUpdateColoSele14(13, 13, StriMessGetStriMess22(ConnArea2, 46));
        Temp11 := DosUti24GetDosUti244(PLongint(PPointer(Arg3)^)^) <> 0;
        if Value8 <> 0 then
        begin
          ColoSeleUpdateColoSele14(23, 21, 'Xon/Xoff');
        end
        else
        begin
          ColoSeleUpdateColoSele14(23, 21, 'Off');
        end;
        Temp11 := DosUti24GetDosUti245(PLongint(PPointer(Arg3)^)^) <> 0;
        if Value8 <> 0 then
        begin
          if PbSeArea25View[FileArea52].v <> 0 then
          begin
            ColoSeleUpdateColoSele14(23, 20, 'CTS/RTS');
          end
          else if FileArea70View[FileArea52].v <> 0 then
          begin
            ColoSeleUpdateColoSele14(23, 20, 'DSR/DTR');
          end;
        end
        else
        begin
          ColoSeleUpdateColoSele14(23, 20, 'Off');
        end;
      end;
      ColoSeleUpdateColoSele14(23, 19, StriMessGetStriMess28(FileArea71View[FileArea52].v));
      ColoSeleUpdateColoSele14(9, 20, Copy(StriMessGetStriMess28(FileArea12), 1, 1));
      if FileArea69 = 1 then
      begin
        UpdateFileTran(Arg3);
        ColoSeleUpdateColoSele14(16, 10, StriMessGetStriMess11(FileArea17, 13));
      end;
      FileArea23 := 0;
      FileArea20 := 0;
      FileArea21Ptr := nil;
      FileArea22Ptr := nil;
      if (AsynPro6GetAsynPro610(Arg3) <> 0) and ((FileArea69 = 0) and (FileArea41 <> 0) or (FileArea69 = 1) and (
  AsynPro6GetAsynPro67(Arg3) in [6, 10])) then
      begin
        if FileArea69 = 0 then
        begin
          AsynPro6UpdateAsynPro65(ClosArea51Ptr, DownArea);
          AsynPro6UpdateAsynPro63(ClosArea51Ptr, @AsynPro6GetAsynPro615);
          PFields6(PPointer(ClosArea51Ptr)^)^.v := 1;
          PFields7(PPointer(ClosArea51Ptr)^)^.v := 0;
          while AsynPro6GetAsynPro615(ClosArea51Ptr, LogCArea2) <> 0 do
          begin
            { Start the directory search. }
            FindFirst(LogCArea2Text, 32, SearchRec(ModeArea76View));
            if DosStatus = 0 then
            begin
              Inc(FileArea20);
              Inc(FileArea21, FileArea101);
            end;
          end;
          PFields6(PPointer(ClosArea51Ptr)^)^.v := 1;
          PFields7(PPointer(ClosArea51Ptr)^)^.v := 0;
          AsynArea32 := FileArea20;
          AsynArea33 := FileArea21;
        end;
        FileArea23 := 1;
        ColoSeleUpdateColoSele16(59, 7, CostArea20, #197+ClearStriMess(196, 19)+#180);
        CostArea99 := CostArea21;
        ColoSeleUpdateColoSele14(61, 1, 'Bytes');
        ColoSeleUpdateColoSele14(61, 2, 'Time left');
        ColoSeleUpdateColoSele14(61, 3, 'Files left');
        ColoSeleUpdateColoSele14(61, 4, 'Bytes');
        ColoSeleUpdateColoSele14(61, 5, 'Complete');
        ColoSeleUpdateColoSele14(61, 6, WritArea112);
        CostArea99 := CostArea22;
        if FileArea21>0 then
        begin
          ColoSeleUpdateColoSele14(66, 1, StriMessGetStriMess11(FileArea21, 12));
        end;
        SetWindow(ScreenCols - 18, ScreenRows - 15, ScreenCols - 2, ScreenRows - 2);
      end;
      if SetuArea7 = 139 then
      begin
        CostArea99 := ModeArea44;
        if PbSeArea53 = 49 then
        begin
          WriteLn('Bitte upgraden');                                  { Finish the output line. }
        end
        else
        begin
          WriteLn('Please upgrade');
        end;
      end;
      CostArea99 := CostArea22;
      ColoSeleUpdateColoSele14(17, 1, BlockProtocolsView[AsynPro6GetAsynPro67(Arg3)]);
      FileTranUpdateFileTran2;
    end;
  end;
  if (FileArea45 <> 0) and (FileArea73 <> 0) then
  begin
    FileArea18 := AsynPro6GetAsynPro62(Arg3);
    Dispatch3 := AsynPro6GetAsynPro68(Arg3);
    Dispatch4 := AsynPro6GetAsynPro63(Arg3);
    FileArea19 := AsynPro6GetAsynPro64(Arg3);
    Dispatch5 := AsynPro6GetAsynPro65(Arg3);
    if (FileArea18>0) and (Dispatch3<FileArea18) then
    begin
      FileTranWriteFile;
      ColoSeleUpdateColoSele14(17, 1, StriMessClearStriMess(StriHelpGetStriHelp12(GetAsynPro6(Arg3)), 12));
      ColoSeleUpdateColoSele14(17, 2, StriMessGetStriMess(FileArea18, 12));
      if FileArea18>0 then
      begin
        ColoSeleUpdateColoSele14(2, 3, StriMessGetStriMess2(FileArea19 * 100 div FileArea18)+'%   ');
      end;
      ColoSeleUpdateColoSele14(17, 3, StriMessGetStriMess(FileArea19, 12));
      ColoSeleUpdateColoSele14(17, 4, StriMessGetStriMess(Trunc(FileArea28Rate), 12));
      ColoSeleUpdateColoSele14(17, 6, StriMessGetStriMess(AsynPro6GetAsynPro66(Arg3), 12));
    end;
    MoveCursor(2, 3);                                                 { Position the cursor in the window. }
  end
  else if AsynPro7GetAsynPro72(FileArea65) <> 0 then
  begin
    UpdateAsynPro7(FileArea65Value, 6);
    CostArea99 := CostArea22;
    with PFields8(PPointer(Arg3)^)^ do
    begin
      Dispatch3 := AsynPro6GetAsynPro68(Arg3);
      FileArea18 := AsynPro6GetAsynPro62(Arg3);
      Dispatch4 := AsynPro6GetAsynPro63(Arg3);
      FileArea19 := AsynPro6GetAsynPro64(Arg3);
      Dispatch5 := AsynPro6GetAsynPro65(Arg3);
      Num2 := AsynPro6GetAsynPro69(Arg3);
      case AsynPro6GetAsynPro611(Arg3) of
        0:
          begin
            Dispatch11 := 'None';
          end;
        1:
          begin
            Dispatch11 := 'Chksum';
          end;
        2:
          begin
            Dispatch11 := 'Chksum2';
          end;
        3:
          begin
            Dispatch11 := 'Crc16';
          end;
        4:
          begin
            Dispatch11 := 'Crc32';
          end;
        5:
          begin
            Dispatch11 := 'CrcKer';
          end;
      end;
      if (FileArea20 = 0) and (AsynArea32 > 0) then
      begin
        FileArea20 := AsynArea32;
        FileArea21 := AsynArea33;
      end;
      ColoSeleUpdateColoSele14(17, 2, StriMessClearStriMess(Copy(Dispatch11+'/'+StriMessGetStriMess2(Dispatch3), 1, 12),
  12));
      ColoSeleUpdateColoSele14(17, 3, StriMessClearStriMess(StriHelpGetStriHelp12(GetAsynPro6(Arg3)), 12));
      ColoSeleUpdateColoSele14(17, 4, StriMessClearStriMess(StriMessGetStriMess4(FileArea18), 12));
      ColoSeleUpdateColoSele14(17, 5, StriMessClearStriMess(StriMessGetStriMess4(FileArea19), 12));
      ColoSeleUpdateColoSele14(17, 6, StriMessClearStriMess(StriMessGetStriMess4(Dispatch4), 12));
      ColoSeleUpdateColoSele14(49, 1, StriMessClearStriMess2(StriMessGetStriMess4(AsynPro6GetAsynPro66(Arg3)), 9));
      if BusySpinnerValue > 0 then
      begin
        ColoSeleUpdateColoSele16(49, 19, CostArea22, StriMessGetStriMess2(FileTranGetFileTran));
      end;
      if FileArea42Value <> 0 then
      begin
        if (FileArea18=0) or (Dispatch3 = 0) then
        begin
          Num3 := 0;
        end
        else
        begin
          Num3 := Word(FileArea18 div Dispatch3 + 1);
        end;
        ColoSeleUpdateColoSele14(49, 2, StriMessClearStriMess2(StriMessGetStriMess4(Num3), 9));
        if FileArea69 = 1 then
        begin
          ColoSeleUpdateColoSele14(16, 10, StriMessGetStriMess11(FileArea17 - FileArea19, 13));
        end;
        ColoSeleUpdateColoSele14(49, 3, StriMessClearStriMess2(StriMessGetStriMess4(Num2), 9));
        if Dispatch3 <> 0 then
        begin
          Value2 := Word((Dispatch3 - 1 + Dispatch4) div Dispatch3);
          ColoSeleUpdateColoSele14(49, 4, StriMessClearStriMess2(StriMessGetStriMess4(Idx), 9));
        end;
        if PbSeArea368 <> 0 then
        begin
          ColoSeleUpdateColoSele14(50, 5, StriMessGetStriMess43(WritReseGetWritRese3(AsynPro6GetAsynPro613(Arg3,
  FileArea18))));
          ColoSeleUpdateColoSele14(50, 6, StriMessGetStriMess43(WritReseGetWritRese3(GetAsynPro7(Dispatch5))));
        end;
        if (FileArea19=0) or (FileArea19<FileArea34Count) then
        begin
          ColoSeleUpdateColoSele14(18, 12, ClearStriMess(176, FileArea32 - 1));
        end;
        FileArea34Count := FileArea19;
        if FileArea18<>0 then
        begin
          Temp5 := Dispatch4;
          Temp5 := Temp5/(FileArea18);
        end
        else
        begin
          Temp5 := 1.0;
        end;
        ClearFileTran(12, 18, 40, 1.0 - Temp5);
        if FileArea18>0 then
        begin
          ColoSeleUpdateColoSele14(13, 12, StriMessGetStriMess(FileArea19 * 100 div FileArea18, 3)+'%');
        end;
        if (FileArea23 <> 0) and (FileArea21>0) then
        begin
          if FileArea22<=0 then
          begin
            FileArea22Ptr := nil;
          end;
          if FileArea21>=0 then
          begin
            ColoSeleUpdateColoSele14(66, 1, StriMessGetStriMess11(FileArea21, 12));
            ColoSeleUpdateColoSele14(74, 5, StriMessGetStriMess((FileArea22 + FileArea19) * 100 div FileArea21, 3)+'%');
            WritArea41 := FileArea21 - FileArea22 - FileArea19;
            if WritArea41>0 then
            begin
              ColoSeleUpdateColoSele14(66, 4, StriMessGetStriMess11(WritArea41, 12));
              ColoSeleUpdateColoSele14(71, 2, Copy(DosUti28GetDosUti284(AsynPro6GetAsynPro613(Arg3, FileArea21 -
  FileArea22 - FileArea19)), 1, 7));
            end;
          end;
          if FileArea20 > 0 then
          begin
            ColoSeleUpdateColoSele14(73, 3, StriMessGetStriMess(FileArea20, 5));
          end;
          ColoSeleUpdateColoSele14(70, 6, StriMessGetStriMess43(WritReseGetWritRese3(AsynPro6GetAsynPro613(Arg3,
  FileArea21))));
        end;
      end;
      if (FileArea69 = 1) and (FileArea26 = 0) then
      begin
        Value7 := FileArea72View[FileArea52].v;
        if Value7 = 0 then
        begin
          FileArea26 := 1;
        end;
        if (Value7 > 0) and (Value7 <= AsynPro6GetAsynPro66(Arg3)) and (FileArea18>0) then
        begin
          Temp11 := DosUti24GetDosUti245(PLongint(PPointer(Arg3)^)^) <> 0;
          if Value8 <> 0 then
          begin
            if PbSeArea25View[FileArea52].v <> 0 then
            begin
              FieldWord := FieldWord or 4;
            end;
            PortResult := 6000;
            FileArea26 := 1;
            ColoSeleUpdateColoSele14(23, 19, 'AutoOn');
          end;
        end;
      end;
      FileTranUpdateFile(14, 13, 45);
      if (FileArea18>0) and (Dispatch3<FileArea18) then
      begin
        FileTranWriteFile;
        ColoSeleUpdateColoSele14(19, 8, StriMessGetStriMess(Trunc(FileArea28Rate), 6));
        if FileArea42Value <> 0 then
        begin
          ColoSeleUpdateColoSele14(51, 8, DosUti28GetDosUti284(GetAsynPro7(Dispatch5) + AsynPro6GetAsynPro613(Arg3,
  Dispatch4)));
          ColoSeleUpdateColoSele14(51, 9, DosUti28GetDosUti284(GetAsynPro7(Dispatch5)));
          ColoSeleUpdateColoSele14(51, 10, DosUti28GetDosUti284(AsynPro6GetAsynPro613(Arg3, Dispatch4)));
        end;
      end;
      Temp4 := ConnArea17 div 10;
      if Temp4>0 then
      begin
        FileArea29Rate := FileArea28Rate/Temp4 * 100.0;
      end
      else
      begin
        FileArea29Rate := 0;
      end;
      ColoSeleUpdateColoSele14(21, 9, StriMessGetStriMess8(FileArea30, FileArea29, 7, 0)+'%');
    end;
  end;
  if (Arg <> 0) and ((FileArea15 <> 1) or (FileArea41 <> 0)) then
  begin
    FileArea13Value := 0;
    UpdateConnStri(0);
    FileTranUpdateFileTran4;
    if FileArea16Value <> 0 then
    begin
      ColoSeleUpdateColoSele28;
    end;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
  end;
end;

{$F+}
procedure FindFileTran(Arg: Longint);
var
  Dispatch10: TByteArray44;
  Dispatch30: TStr79;
  Value9: Byte;
  Temp14: TByteArray1;
  Temp15: TByteArray43 absolute Dispatch10;
begin
  Value9 := 0;
  Dispatch30 := StriHelpGetStriHelp5(AsynPro6GetAsynPro6(Pointer(Arg)));
  if FileArea51 = 0 then
  begin
    Value9 := FileTranGetArchive(Dispatch30);
    if Value9 <> 0 then
    begin
      { Start the directory search. }
      FindFirst(SetuArea81View2[Value9]+'*.*', 32, SearchRec(Temp15));
      if (DosStatus = 3) and (ClosRe10GetClosRe105(SetuArea81View2[Value9]) = 0) then
      begin
        Value9 := 0;
      end;
      if Value9 <> 0 then
      begin
        AsynPro6UpdateAsynPro68(Pointer(Arg), SetuArea81View2[Value9]);
      end
      else
      begin
        Value9 := 0;
      end;
    end;
  end;
  if Value9 = 0 then
  begin
    case FileArea15 of
      0:
        begin
          Value9 := FileArea51;
          if Value9 = 0 then
          begin
            Value9 := 1;
          end;
          AsynPro6UpdateAsynPro68(Pointer(Arg), DownArea40View[FileArea51]);
        end;
      1:
        begin
          AsynPro6UpdateAsynPro68(Pointer(Arg), CostArea68);
        end;
      2:
        begin
        end;
    end;
  end;
  AsynPro6UpdateAsynPro69(Pointer(Arg), StriHelpGetStriHelp5(Dispatch30));
end;

{$F+}
function FileTranWriteRemove: Byte;
var
  Value2: Byte;
  Temp16: TByteArray20;
  Num5: Word absolute Temp16;
  Temp17: TFields5 absolute Temp16;
  Temp18: TFields8 absolute Temp16;
begin
  FileTranWriteRemove := 0;
  Inc(WritArea39Word);
  if WritArea39Word mod 100 = 0 then
  begin
    if DosUti24GetDosUti249(WritArea15) <> FileArea27Value then
    begin
      FileTranWriteRemove := 1;
    end;
  end
  else if KeyReady <> 0 then
  begin
    LastKey := DosUti26GetDosUti2619(GetDosUti27);                    { Check the keyboard input. }
    if LastKey = 27 then
    begin
      FileTranWriteRemove := 1;
      FaxCArea25(WritArea15, 1, 1);
    end
    else if LastKey = 315 then
    begin
      SetupIntlUpdateSetupIntl9;
    end
    else if LastKey = 72 then
    begin
      FileArea12Flag := FileArea12 = 0;
      if (FileArea45 <> 0) and (FileArea73 <> 0) then
      begin
        ColoSeleUpdateColoSele14(11, 5, StriMessGetStriMess28(FileArea12));
      end
      else
      begin
        ColoSeleUpdateColoSele14(9, 20, Copy(StriMessGetStriMess28(FileArea12), 1, 1));
      end;
    end
    else if (LastKey = 83) and (FileArea69 = 1) then
    begin
      AsynArea31 := 1;
      PortResult := 9950;
    end
    else if (LastKey = 80) and (FileArea15 <> 1) and (FileArea69 = 1) then
    begin
      ModemEdUpdateDownload(FileArea51);
      if (FileArea45 = 0) or (FileArea73 = 0) then
      begin
        ColoSeleUpdateColoSele14(13, 16, StriMessClearStriMess(StriMessGetStriMess22(ModemEdGetModemEd2(FileArea51), 46),
  46));
      end;
    end
    else if LastKey = 360 then
    begin
      Inc(DownArea30);
      if DownArea30 > 4 then
      begin
        DownArea30 := 1;
      end;
      if WritReseGetWritRese4(ConnArea14, ConnArea15) <> 0 then
      begin
      end;
    end
    else if LastKey = 361 then
    begin
      Inc(DownArea31);
      if DownArea31 > 6 then
      begin
        DownArea31 := 1;
      end;
      if WritReseGetWritRese4(ConnArea14, ConnArea15) <> 0 then
      begin
      end;
    end
    else if LastKey = 292 then
    begin
      Value2 := MainArea7View[FileArea52].v;
      MainArea7View[FileArea52].v := 0;
      if DialogsGetDialogs12('WARNING, DOS-shell not recommended while transfering files', 'Ignore warning',
'Wait until transfer is finished', 0, 2) = 1 then
      begin
        TermKeysUpdateDirectory('', SwapMode);
      end;
      MainArea7View[FileArea52].v := Value2;
    end
    else if (LastKey = 328) or (LastKey = 336) then
    begin
      if BusySpinnerValue > 0 then
      begin
        if BusySpinnerValue < 4 then
        begin
          TermKeysUpdateTermKeys8('Function not supported by fossil', 1);
        end
        else if (LastKey = 336) and (FileTranGetFileTran = 1) then
        begin
          TermKeysUpdateTermKeys8('No B-channels to remove', 1);
        end
        else
        begin
          Num5 := 36868;
          Temp17.v := WritArea47Value - 1;
          if LastKey = 328 then                                       { Check the keyboard input. }
          begin
            Temp18.v := 1;
          end
          else
          begin
            Temp18.v := 2;
          end;
          Intr(20, Registers(Temp16));
          if Num5 <> 0 then
          begin
            TermKeysUpdateTermKeys8('Not available', 1);
          end;
        end;
      end
      else
      begin
        TermKeysUpdateTermKeys8('Only available with ISDN fossil drivers', 1);
      end;
    end
    else if (LastKey = 73) and ((FileArea45 = 0) or (FileArea73 = 0)) then
    begin
      FileArea42Flag := FileArea42Value = 0;
      PbSeArea79 := FileArea42Value;
      if FileArea42Value = 0 then
      begin
        ColoSeleUpdateColoSele14(49, 2, '         ');
        ColoSeleUpdateColoSele14(16, 10, '             ');
        ColoSeleUpdateColoSele14(49, 3, '         ');
        ColoSeleUpdateColoSele14(49, 4, '         ');
        ColoSeleUpdateColoSele14(50, 5, '        ');
        ColoSeleUpdateColoSele14(50, 6, '        ');
        FileTranUpdateFileTran2;
        ColoSeleUpdateColoSele14(13, 12, '    ');
        ColoSeleUpdateColoSele14(51, 8, '       ');
        ColoSeleUpdateColoSele14(51, 9, '       ');
        ColoSeleUpdateColoSele14(51, 10, '       ');
        if FileArea23 <> 0 then
        begin
          ColoSeleUpdateColoSele14(66, 1, '            ');
          ColoSeleUpdateColoSele14(74, 5, '    ');
          ColoSeleUpdateColoSele14(66, 4, '            ');
          ColoSeleUpdateColoSele14(71, 2, '       ');
          ColoSeleUpdateColoSele14(73, 3, '     ');
          ColoSeleUpdateColoSele14(70, 6, '        ');
        end;
        ClearWindow;
        WriteLn('Full speed');                                        { Finish the output line. }
      end;
    end;
  end;
end;

{$F+}
procedure FileTranSetDownload(Arg3: Word; Arg2: Word; Arg: Byte);
var
  Dispatch31: TFile;
  Temp19: TStr79;
  Value10: Byte;
  Temp20: TStr128;
  Temp21: TStr51;
  Value11: Byte;
  Value12: Byte;
  Value13: Byte absolute Temp20;
  Value14: Byte absolute Temp21;
  Temp22: TStr50 absolute Temp21;
  Value15: Byte absolute Temp19;
  Addr2: Pointer absolute Arg2;
begin
  Temp19 := AsynPro6GetAsynPro6(Addr2);
  Value10 := AsynPro6GetAsynPro67(Addr2);
  Value13 := 0;
  Value14 := 0;
  case Arg of
    0, 4:
      begin
        FileTranUpdateFileTran2;
      end;
    1:
      begin
        Dec(FileArea17, FileArea19);
        if (SendArea <> 65535) and (ClosArea65 <> 0) then
        begin
          Inc(PFields9(PbFiArea8View[SendArea])^.v, FileArea18 div 1024);
        end;
        Temp20 := 'Rcvd:'+StriMessGetStriMess(Trunc(FileArea28Rate), 5)+' CPS  '+StriMessGetStriMess(Trunc(
  FileArea29Rate), 3)+'% '+StriMessGetStriMess(FileArea18, 9)+'b  ';
        Temp22 := Temp19;
        if FileArea15 = 1 then
        begin
          ClosArea52 := 1;
        end;
        FindFileTran(ClosArea51Count);
        if FileArea13Value <> 0 then
        begin
          if (FileArea45 = 0) or (FileArea73 = 0) then
          begin
            ColoSeleUpdateColoSele14(13, 16, StriMessClearStriMess(Copy(PFields4(PPointer(ClosArea51Ptr)^)^.v, 1, 45),
  45));
          end;
          FileTranUpdateFileTran3;
        end;
        if FileArea23 <> 0 then
        begin
          Dec(FileArea20);
          Inc(FileArea22, FileArea18);
        end;
      end;
    2:
      begin
        Temp20 := 'Download : Aborted '+Temp19;
        case not AsynPro6GetAsynPro67(Addr2) of
          6, 10:
            begin
              Temp20 := Temp20+' (deleted)';
              Assign(Dispatch31, Temp19);                             { Associate the file with its DOS name. }
              Erase(Dispatch31);
              if IOResult <> 0 then
              begin
              end;
            end;
        end;
      end;
    3:
      begin
        Temp20 := 'Rcvd: Skipped '+Temp19;
        if FileArea23 <> 0 then
        begin
          Dec(FileArea20);
          Inc(FileArea22, FileArea18);
        end;
      end;
    5:
      begin
        if (SendArea <> 65535) and (ClosArea65 <> 0) then
        begin
          Inc(PFields10(PbFiArea8View[SendArea])^.v, FileArea18 div 1024);
        end;
        Value12 := 0;
        for Value11 := 1 to 4 do
        begin
          if ClosRe10GetClosRe10(Temp19)=FileArea74View[Value11] then
          begin
            Value12 := Value11;
          end;
        end;
        if Value12 <> 0 then
        begin
          Temp20 := 'Will Delete reply package: '+FileArea74View[Value12];
          WritReseUpdateWritRese(Temp20);
          if FileArea13Value <> 0 then
          begin
            ColoSeleUpdateColoSele14(13, 15, StriMessClearStriMess(Temp20, 46));
          end;
          UpdateDosUti28(50);
          Assign(ImpoArea17, Temp19);                                 { Associate the file with its DOS name. }
          Erase(ImpoArea17);
          KeysArea22 := IOResult;
        end;
        Temp20 := 'Sent:'+StriMessGetStriMess(Trunc(FileArea28Rate), 5)+' CPS  '+StriMessGetStriMess(Trunc(
  FileArea29Rate), 3)+'% '+StriMessGetStriMess(FileArea18, 9)+'b  ';
        Temp22 := Temp19;
        if FileArea23 <> 0 then
        begin
          Dec(FileArea20);
          Inc(FileArea22, FileArea18);
        end;
        if FileArea13Value <> 0 then
        begin
          FileTranUpdateFileTran3;
        end;
      end;
    6:
      begin
        Temp20 := 'Sent: Aborted '+Temp19;
      end;
    7:
      begin
        Temp20 := 'Sent: Skipped '+Temp19;
        if FileArea23 <> 0 then
        begin
          Dec(FileArea20);
          Inc(FileArea22, FileArea18);
        end;
      end;
  end;
  if Value13 <> 0 then
  begin
    if ((FileArea45 = 0) or (FileArea73 = 0)) and (FileArea13Value <> 0) then
    begin
      ColoSeleUpdateColoSele14(13, 15, StriMessClearStriMess(StriMessGetStriMess22(Temp20+ClosRe10GetClosRe10(Temp21),
  46), 46));
    end;
    if Value15 = 0 then
    begin
      WritReseUpdateWritRese(Temp20);
    end
    else
    begin
      WritReseUpdateWritRese(Temp20);
      WritReseUpdateWritRese(Temp19);
    end;
  end;
end;

{$F+}
function FileTranGetArchive(Arg: TStr79): Byte;
var
  Value16: Byte;
  Dispatch20: Byte;
  Value17: Byte absolute Arg;
  Temp23: TItems11 absolute Arg;
begin
  FileTranGetArchive := 0;
  if Value17 <> 0 then
  begin
    Arg := StriHelpGetStriHelp12(StriHelpGetStriHelp5(Arg));
    for Value16 := 1 to 19 do
    begin
      if SetuArea80View3[Value16].v <> 0 then
      begin
        if SetuArea80View[Value16]='*MAIL' then
        begin
          for Dispatch20 := 1 to 7 do
          begin
            { Locate the text in the string. }
            if (Pos('.'+WeekdayCodesView[Dispatch20], Arg) <> 0) and (Temp23[Value17] in [48..57,
65..70]) or (Pos('.PKT', Arg) <> 0) then
            begin
              FileTranGetArchive := Value16;
              Exit;
            end;
          end;
        end
        else if SetuArea80View[Value16]='*ARCHIVE' then
        begin
          for Dispatch20 := 1 to 12 do
          begin
            { Locate the text in the string. }
            if (Pos('.'+ArchiveTypesView[Dispatch20], Arg) <> 0) or (Pos('.'+Copy(ArchiveTypesView[Dispatch20], 1, 2), Arg)
<> 0) and (Temp23[Value17] in [48..57]) then
            begin
              FileTranGetArchive := Value16;
              Exit;
            end;
          end;
        end
        else if SetuArea80View[Value16]='*PICTURES' then
        begin
          for Dispatch20 := 1 to 12 do
          begin
            if Pos('.'+ImageTypesView[Dispatch20], Arg) <> 0 then     { Locate the text in the string. }
            begin
              FileTranGetArchive := Value16;
              Exit;
            end;
          end;
        end
        else if SetuArea80View[Value16]='*SOUND' then
        begin
          for Dispatch20 := 1 to 5 do
          begin
            if Pos('.'+MediaTypesView[Dispatch20], Arg) <> 0 then     { Locate the text in the string. }
            begin
              FileTranGetArchive := Value16;
              Exit;
            end;
          end;
        end
        else if StriMessGetStriMess42(Arg, SetuArea80View[Value16]) <> 0 then
        begin
          FileTranGetArchive := Value16;
          Break;
        end;
      end;
    end;
  end;
end;

{$F+}
function FileTranSetReset(Arg: Pointer): Byte;
var
  Temp24: TStr80;
  Temp25: TFile;
  Total: Longint;
  Temp26: TStr79 absolute Temp24;
  Value18: Byte absolute Temp24;
begin
  FileTranSetReset := 0;
  FindFileTran(Longint(Arg));
  UpdateFileTran(Arg);
  Temp26 := AsynPro6GetAsynPro6(Arg);
  FileTranFindDownload(Arg);
  if (Value18 <> 0) and (AsynPro6GetAsynPro610(Arg) <> 0) and (AsynPro6GetAsynPro62(Arg) + 16384>FileArea17) then
  begin
    PortResult := 9951;
  end
  else
  begin
    Assign(Temp25, Temp24);                                           { Associate the file with its DOS name. }
    Reset(Temp25, 1);
    KeysArea22 := IOResult;
    if KeysArea22 = 2 then
    begin
      FileTranSetReset := 1;
    end
    else if KeysArea22 = 0 then
    begin
      {$I+}Close(Temp25);
      if (ProtArea27 <> 0) and (AsynPro6GetAsynPro62(Arg)>ClosRe10SetReset(Temp24)) then
      begin
        if ProtArea30 <> 0 then
        begin
          Assign(Temp25, Temp24);                                     { Associate the file with its DOS name. }
          {$I-}Reset(Temp25, 128);
          GetFTime(Temp25, Total);
          Close(Temp25);
          KeysArea22 := IOResult;
          Total := AsynPro6GetAsynPro620(Total);
          if PFields11(PPointer(Arg)^)^.v=Total then
          begin
            FileTranSetReset := 1;
            Exit;
          end;
        end
        else
        begin
          FileTranSetReset := 1;
          Exit;
        end;
      end;
      if ProtArea31 <> 0 then
      begin
        FileTranSetReset := 1;
      end
      else if (ProtArea29 <> 0) and (AsynPro6SetReset3(Value18) <> 0) then
      begin
        AsynPro6UpdateAsynPro69(Arg, StriHelpGetStriHelp5(Temp24));
        FileTranSetReset := 1;
      end;
    end;
  end;
end;

{$F+}
procedure FileTranUpdateFileTran6(Arg4: Word; Arg3: Word; var Arg);
var
  Addr3: Pointer absolute Arg3;
begin
  if DosUti24GetDosUti2412(Addr3) <> 0 then
  begin
    Exit;
  end;
  if Word(Arg) mod 10000 <> 0 then
  begin
  end;
end;

{$F+}
procedure FileTranUpdateFileTran8(Arg5: Longint; Arg6: Byte; Arg4: Byte; Arg3: Byte; Arg: TStr79);
  {$F-}
  procedure FileTranUpdateFileTran7(var InnerArg);
  begin
    FileArea25 := Arg4 <> 8;
    FileArea69 := Arg6;
    AsynPro6UpdateAsynPro615(Pointer(InnerArg), ConnArea17);
    AsynPro6UpdateAsynPro610(Pointer(InnerArg), @FileTranSetDownload);
    AsynPro6UpdateAsynPro62(Pointer(InnerArg), @FileTranUpdateFileTran5);
    AsynPro6UpdateAsynPro69(Pointer(InnerArg), '');
    AsynPro6UpdateAsynPro63(Pointer(InnerArg), @AsynPro6GetAsynPro615);
    AsynPro6UpdateAsynPro65(ClosArea51Ptr, DownArea);
    if Arg4 <> 8 then
    begin
      AsynPro6UpdateAsynPro612(Pointer(InnerArg), @FileTranUpdateFileTran);
    end;
    case not Arg4 of
      6, 8, 10:
        begin
          AsynPro6UpdateAsynPro614(Pointer(InnerArg), 1);
        end;
    end;
    case FileArea69 of
      1:
        begin
          case Arg3 of
            2:
              begin
                AsynPro6UpdateAsynPro68(Pointer(InnerArg), Arg);
              end;
            1:
              begin
                AsynPro6UpdateAsynPro68(Pointer(InnerArg), CostArea68);
              end;
            0:
              begin
                FindFileTran(Longint(InnerArg));
                if (Arg4 = 8) or (AsynPro6GetAsynPro610(Pointer(InnerArg)) = 0) then
                begin
                  { Locate the text in the string. }
                  if (FileArea14Value > 12) or (Pos(':', FileArea14) <> 0) or (Pos('\', FileArea14) <> 0) then
                  begin
                    AsynPro6UpdateAsynPro68(Pointer(InnerArg), StriHelpGetStriHelp7(FileArea14));
                    AsynPro6UpdateAsynPro69(Pointer(InnerArg), StriHelpGetStriHelp5(FileArea14));
                  end
                  else
                  begin
                    AsynPro6UpdateAsynPro69(Pointer(InnerArg), FileArea14);
                  end;
                end;
              end;
          end;
        end;
      0:
        begin
          if (Arg4 = 8) or (AsynPro6GetAsynPro610(Pointer(InnerArg)) = 0) then
          begin
            PFields6(PPointer(Pointer(InnerArg))^)^.v := 1;
            PFields7(PPointer(Pointer(InnerArg))^)^.v := 0;
            if AsynPro6GetAsynPro615(Pointer(InnerArg), FileArea14Value) <> 0 then
            begin
              AsynPro6UpdateAsynPro64(Pointer(InnerArg), FileArea14);
            end;
          end;
        end;
    end;
    FileTranFindDownload(Pointer(InnerArg));
  end;

  {$F-}
  procedure FileTranUpdateProtocol;
  var
    Temp27: TByteArray8;
    Value19: Byte;
    Value20: Byte;
    Value21: Byte;
    Value22: Byte absolute Temp27;
  begin
    case Arg4 of
      6, 10:
        begin
          UpdateAsynPro3(ClosArea51Value, Arg5);
          if PortResult = 0 then
          begin
            FileTranUpdateFileTran7(ClosArea51Value);
            if Arg4 = 6 then
            begin
              AsynPro3UpdateAsynPro34(ClosArea51Ptr, 0);
              OtherProtocolsView := 'Zmodem';
            end
            else
            begin
              AsynPro3UpdateAsynPro34(ClosArea51Ptr, 1);
              OtherProtocolsView := 'ZedZap';
            end;
            AsynPro6UpdateAsynPro613(ClosArea51Ptr, Word(AsynPro7GetAsynPro7(10)), 5);
            if ProtArea31 <> 0 then
            begin
              AsynPro3UpdateAsynPro32(ClosArea51Ptr, 1, 0, 4);
            end
            else if ProtArea30 <> 0 then
            begin
              AsynPro3UpdateAsynPro32(ClosArea51Ptr, 1, 0, 1);
            end
            else
            begin
              AsynPro3UpdateAsynPro32(ClosArea51Ptr, 1, 0, 7);
            end;
            AsynPro6UpdateAsynPro611(ClosArea51Ptr, @FileTranSetReset);
            AsynPro3UpdateAsynPro33(ClosArea51Ptr, ProtArea27);
            if (Arg3 <> 1) or (FileArea69 = 1) then
            begin
              case FileArea69 of
                0:
                  begin
                    AsynPro3UpdateAsynPro326(ClosArea51Ptr);
                  end;
                1:
                  begin
                    AsynPro3UpdateAsynPro319(ClosArea51Ptr);
                  end;
              end;
              AsynPro3UpdateAsynPro3(ClosArea51Value);
            end;
          end;
        end;
      8:
        begin
          ClosArea60Word := 2048;
          UpdateDosUti23(ClosArea51Value, Arg5);
          if PortResult = 0 then
          begin
            FileTranUpdateFileTran7(ClosArea51Value);
            case FileArea69 of
              0:
                begin
                  DosUti23UpdateDosUti233(ClosArea51Ptr, 100);
                  DosUti23UpdateDosUti236(ClosArea51Ptr);
                end;
              1:
                begin
                  DosUti23UpdateDosUti238(ClosArea51Ptr);
                end;
            end;
            DosUti23UpdateDosUti232(ClosArea51Value);
          end;
        end;
      0, 2, 3:
        begin
          UpdateAsynPro5(ClosArea51Value, Arg5, Ord(Arg4 = 2), Ord(Arg4 = 3));
          if PortResult = 0 then
          begin
            FileTranUpdateFileTran7(ClosArea51Value);
            AsynPro5UpdateAsynPro54(ClosArea51Ptr, 182);
            AsynPro6UpdateAsynPro613(ClosArea51Ptr, Word(AsynPro7GetAsynPro7(10)), 5);
            case FileArea69 of
              0:
                begin
                  AsynPro5UpdateAsynPro512(ClosArea51Ptr);
                end;
              1:
                begin
                  AsynPro5UpdateAsynPro515(ClosArea51Ptr);
                end;
            end;
            AsynPro5UpdateAsynPro52(ClosArea51Value);
          end;
        end;
      4, 5:
        begin
          UpdateAsynPro4(ClosArea51Value, Arg5, 1, Ord(Arg4 = 5));
          if PortResult = 0 then
          begin
            FileTranUpdateFileTran7(ClosArea51Value);
            AsynPro5UpdateAsynPro54(ClosArea51Ptr, 182);
            AsynPro6UpdateAsynPro613(ClosArea51Ptr, Word(AsynPro7GetAsynPro7(10)), 5);
            case FileArea69 of
              0:
                begin
                  AsynPro4UpdateAsynPro44(ClosArea51Ptr);
                end;
              1:
                begin
                  AsynPro4UpdateAsynPro46(ClosArea51Ptr);
                end;
            end;
            AsynPro4UpdateAsynPro42(ClosArea51Value);
          end;
        end;
      7:
        begin
          AsynPro2UpdateAsynPro22(ClosArea51Value, Arg5);
          if PortResult = 0 then
          begin
            FileTranUpdateFileTran7(ClosArea51Value);
            AsynPro2UpdateAsynPro25(ClosArea51Ptr, 1024);
            case FileArea69 of
              0:
                begin
                  AsynPro2UpdateAsynPro235(ClosArea51Ptr);
                end;
              1:
                begin
                  AsynPro2UpdateAsynPro234(ClosArea51Ptr);
                end;
            end;
            AsynPro2UpdateAsynPro24(ClosArea51Value);
          end;
        end;
      9:
        begin
          ClosUserUpdateClosUser9(ClosArea51Value, Arg5);
          if AsynPro9GetAsynPro95 = 0 then
          begin
            FileTranUpdateFileTran7(ClosArea51Value);
            AsynPro6UpdateAsynPro614(ClosArea51Ptr, 1);
            AsynPro7UpdateAsynPro7(Value22, 10);
            Value19 := 0;
            ClosUserUpdateClosUser17(ClosArea51Ptr);
            TermKeysUpdateTermKeys7('Waiting for CompuServe');
            LastKey := 0;                                             { Check the keyboard input. }
            repeat
              if KeyReady <> 0 then
              begin
                LastKey := GetDosUti27;
              end
              else if ClosArea157(Arg5) <> 0 then
              begin
                ClosArea156(Arg5, Value20);
                if Value20 = 16 then
                begin
                  ClosUserUpdateClosUser18(ClosArea51Ptr, Value19, Value21);
                end;
              end;
            { Check the keyboard input. }
            until (Value19 <> 0) or (AsynPro7GetAsynPro72(Temp27) <> 0) or (LastKey = 27);
            if Value19 <> 0 then
            begin
              if Value21 <> 0 then
              begin
                FileArea69 := 0;
              end
              else
              begin
                FileArea69 := 1;
              end;
              case FileArea69 of
                0:
                  begin
                    ClosUserUpdateClosUser21(ClosArea51Ptr);
                  end;
                1:
                  begin
                    ClosUserUpdateClosUser23(ClosArea51Ptr);
                  end;
              end;
            end;
            ClosUserUpdateClosUser11(ClosArea51Value);
            ColoSeleUpdateColoSele28;
          end;
        end;
    end;
    { Check the keyboard input. }
    if (FileArea69 = 0) and (PortResult = 9902) and (LastKey <> 27) then
    begin
      TermKeysUpdateTermKeys9('Upload was cancelled by remote, possible out of diskspace', 25, 1);
      WritReseUpdateWritRese('Remote cancelled transfer');
      LastKey := 27;
    end;
  end;

begin
  UpdateAsynPro7(FileArea65Value, 6);
  FileArea16Value := 0;
  FileArea49 := FileMode;
  if Arg6 = 0 then
  begin
    FileMode := 192;
  end
  else
  begin
    FileMode := 194;
  end;
  DosUti26UpdateDosUti2611('PROTOCOL.HLP', '^hTransfering files^n');
  WritReseUpdateWritRese2(0);
  FileArea42Value := PbSeArea79;
  ClosArea70Value := ColoArea36;
  ColoArea36 := 1;
  FileArea66 := WritReseGetWritRese5(ModeArea11);
  FileArea67 := ModeArea9;
  FileArea68 := ModeArea10;
  if ((FileArea66 <> 0) or (FileArea67 <> 8) or (FileArea68 <> 1)) and (Arg4 <> 7) then
  begin
    DosUti24UpdateDosUti24(WritArea15Ptr, 0);
    DosUti24UpdateDosUti242(WritArea15Ptr, 8);
    DosUti24UpdateDosUti243(WritArea15Ptr, 1);
  end;
  FileArea27Value := DosUti24GetDosUti249(WritArea15);
  FileArea15 := Arg3;
  if FileArea15 = 1 then
  begin
    FileArea51 := 0;
  end;
  if (FileArea15 <> 1) and (Arg4 = 10) and (WritArea46 = 1) then
  begin
    DosUti24UpdateDosUti247(WritArea15Ptr, 0, 16484);
  end;
  ClosArea52 := 0;
  FileArea26 := 0;
  WritReseClearWritRese;
  DosUti24UpdateDosUti2423(Pointer(Arg5), @FileTranWriteRemove);
  DosUti24UpdateDosUti2422(Pointer(Arg5), @FileTranUpdateFileTran6);
  FileArea25Value := 0;
  ClosArea60Word := 0;
  if FileArea71View[FileArea52].v <> 0 then
  begin
    ClosArea60Word := 4;
  end;
  if Arg4 = 10 then
  begin
    Inc(ClosArea60Word, 32768);
  end;
  FileArea40 := ProtArea26;
  FileArea39 := ProtArea28;
  WritReseUpdateWritRese('Protocol : '+BlockProtocolsView[Arg4]+' started');
  FileTranUpdateProtocol;
  FileArea42Value := 0;
  if FileArea15 <> 1 then
  begin
    if LastKey <> 27 then                                             { Check the keyboard input. }
    begin
      UpdateTransfer(2);
    end
    else
    begin
      UpdateTransfer(3);
    end;
    if (Arg4 = 10) and (WritArea46 = 1) then
    begin
      DosUti24UpdateDosUti247(WritArea15Ptr, 0, WritArea49 + 100);
    end;
    FaxCArea25(WritArea15, 1, 1);
    FileTranUpdateEscape(ProtArea34);
    if FileArea69 = 1 then
    begin
      UpdateError;
    end
    else
    begin
      DownUploUpdateError;
    end;
    WritReseUpdateWritRese2(1);
    DosUti28ReadTimeDosUti28(6);
    DosUti24UpdateDosUti24(WritArea15Ptr, FileArea66);
    DosUti24UpdateDosUti242(WritArea15Ptr, FileArea67);
    DosUti24UpdateDosUti243(WritArea15Ptr, FileArea68);
    ColoArea36 := ClosArea70Value;
  end;
  FileMode := FileArea49;
end;

procedure LinkFileTran; begin
ErrorAddr := @ClearFileTran;                                          { Keep the procedure addresses together. }
ErrorAddr := @GetFileTran;
ErrorAddr := @FileTranUpdateFileTran2;
ErrorAddr := @FileTranUpdateFileTran3;
ErrorAddr := @FileTranUpdateFileTran4;
ErrorAddr := @FileTranGetFileTran;
end;
end.
