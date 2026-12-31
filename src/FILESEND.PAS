{ Send files. }
{$G+,A+}
unit FileSend;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, Dialogs, TermScr, AsynPro9, PbFiles, TermKeys, InfoText, FileClos,
  ReceAnsw, Clos, PhonEntr, PathPrin, ClosRes5, FileWrit, ClosFile, ErroStat, ClosRes6, FaxClass, DosUti20, ConnStar,
  EntrUser, ClosRes9, ClosRe10, DosUti24, AsynPro7, DosUti26, ColoSele, DosUti28, TermMain, FaxData, WritRese, DosUti27,
  StriMess, StriHelp, OpCrt;
type
  TItems = array[0..64999] of Byte;
  TFields = record x: array[1..108] of Byte; v: String end;
  PPointer = ^Pointer;
  PFields = ^TFields;
  TFields2 = record x: array[1..1] of Byte; v: Byte end;
  TFields3 = record x: array[1..30] of Byte; v: String end;
  TFields4 = record x: array[1..30] of Byte; v: Byte end;
  TView = record case Byte of 0: (Filler: Byte) end;
  TFields5 = record x: array[1..22] of Byte; v: Longint end;
  PFields2 = ^TView;
  TView2 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldPtr2: Pointer) end;
  PFields3 = ^TView2;
  PFields4 = ^TFields2;
  TFields6 = record x: array[1..5] of Byte; v: TStr60 end;
  PFields5 = ^TFields6;
  TFields7 = record x: array[1..66] of Byte; v: TStr60 end;
  PFields6 = ^TFields7;
  TFields8 = record x: array[1..127] of Byte; v: TStr60 end;
  PFields7 = ^TFields8;
  PByte = ^Byte;
  TFields9 = record x: array[1..2] of Byte; v: Byte end;
  PFields8 = ^TFields9;
  TFields10 = record x: array[1..3] of Byte; v: Byte end;
  PFields9 = ^TFields10;
  TFields11 = record x: array[1..4] of Byte; v: Byte end;
  PFields10 = ^TFields11;
  TItems2 = array[0..1249] of TStr51;
  TFields12 = record x: array[1..77] of Byte; v: Byte end;
  TItems3 = array[0..16249] of Pointer;
  PFields11 = ^TFields12;
  TFields13 = record x: array[1..108] of Byte; v: Byte end;
  PFields12 = ^TFields13;
var
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  PbSeAreaPtr: Pointer absolute PbSeArea;
  DosStatus: Word absolute DosError;                              { DOS result code }
  ReceAreaValue: Byte absolute ReceArea;
  FileArea63View: TStr12 absolute FileArea63;
  WritArea41Value: Byte absolute WritArea41;
  FileArea63Value: Byte absolute FileArea63;
  ClosArea137Value: Byte absolute ClosArea137;
  FileArea84Value: Byte absolute FileArea84;
  FileArea54Value: Byte absolute FileArea54;
  FileArea57Ptr: Pointer absolute FileArea57;
  FileArea58Ptr: Pointer absolute FileArea58;
  FileArea60Value: Byte absolute FileArea60;
  FileArea62Value: Byte absolute FileArea62;
  WritArea15Ptr: Pointer absolute WritArea15;
  PbSeAreaValue: Byte absolute PbSeArea;
  PbSeAreaCount: Longint absolute PbSeArea;
  WritArea38Value: Byte absolute WritArea38;
  WritArea48Count: Longint absolute WritArea48;
  ErroArea2Ptr: Pointer absolute ErroArea2;
  FaxRetryDelayValue: Byte absolute FaxRetryDelay;
  FileArea94Flag: Boolean absolute FileArea94;
  FileArea93Flag: Boolean absolute FileArea93;
  FileArea59Ptr: Pointer absolute FileArea59;
  DownArea23Text: String absolute DownArea23;
  PhonArea18Text: String absolute PhonArea18;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  LogCArea2Text: String absolute LogCArea2;
  FileArea98Value: Byte absolute FileArea98;
  FileArea97View: TStr30 absolute FileArea97;
  FileArea98View: TStr24 absolute FileArea98;
  FileArea86Value: Byte absolute FileArea86;
  FileArea97Value: Byte absolute FileArea97;
  SendAreaValue: Byte absolute SendArea;
  DownArea21Word: Word absolute DownArea21;
  ClosArea72Flag: Boolean absolute ClosArea72;
  SetuArea83Text: String absolute SetuArea83;
  SetuArea83View: TStr46 absolute SetuArea83;
  ClosArea127Text: String absolute ClosArea127;
  ShellDirectory: TStr60 absolute ClosArea127;                    { Working directory for DOS }
  WritArea38Index: Integer absolute WritArea38;
  ModeArea40Count: Longint absolute ModeArea40;
  PbSeArea21Value: Byte absolute PbSeArea21;
  ImpoAreaFlag: Boolean absolute ImpoArea;
  BusySpinnerView: TItems absolute BusySpinner;
  ModeArea52View: TItems2 absolute ModeArea52;
  PbFiArea8View: TItems3 absolute PbFiArea8;
  ModeArea26View: TItems absolute ModeArea26;
  LogCArea2View: TItems absolute LogCArea2;
procedure FileSendUpdateDisk(Arg: Byte);
function GetFileSend: Byte;
function FileSendGetFileSend: Byte;
procedure UpdateFileSend(Arg: TStr79);
function FileSendGetFileSend2(Arg2: Word; Arg: Word): TStr79;
function FileSendSetReset(Arg3: Word; Arg4: Word; Arg: TStr20): Byte;
procedure FileSendUpdateFileSend;
procedure FileSendUpdateFileSend2;
procedure FileSendUpdateFileSend3(Arg: Word);
procedure FileSendUpdateFileSend4(Arg2: Byte; Arg: Byte);
procedure FileSendFindStatus(Arg3: Word; Arg4: Word; Arg2: Byte; Arg: Byte);
procedure FileSendUpdateFileSend5(Arg: Byte);
function ClearFileSend: Longint;
procedure SetFileSend(Arg4: TStr79; Arg: TStr4);
procedure FileSendSetDirectory;
procedure FileSendUpdateFileSend6(Arg: String);
procedure FileSendUpdateFileSend7(var Arg5; Arg3: String; Arg2: TStr79; Arg: Byte);
procedure FileSendUpdateFileSend8(Arg: TStr79);
procedure FileSendUpdateFileSend9(Arg: Byte);
procedure FileSendUpdateFileSend10(Arg: Byte);
procedure FileSendOpenReset;
function FileSendGetFileSend3(Arg2: Word; Arg: Word): Byte;
function FileSendGetFileSend4(Arg2: Word; Arg: Word): Byte;
function FileSendGetFileSend5(Arg: Word): Byte;
function FileSendClearFileSend(Arg: String): Longint;
function FileSendClearFileSend2: TStr79;
procedure FileSendClearFileSend3;
procedure FileSendClearReceive;
procedure FileSendUpdateFileSend11;
function FileSendGetModem(Arg: Byte): Byte;
procedure FileSendUpdateFileSend12;
procedure FileSendUpdateFileSend13(Arg: TStr79);
procedure FileSendUpdateFileSend14(Arg5: TStr79; Arg3: TStr79; Arg2: TStr79; Arg: Byte);
function FileSendGetSend(var Arg6; var Arg4; var Arg): Byte;
procedure FileSendSetFile;
procedure FileSendUpdateConvert;
procedure FileSendUpdateError;
function FileSendWriteWrite(Arg2: Word; Arg: Word): Byte;
function FileSendGetFileSend6(Arg2: Word; Arg: Word): Byte;
procedure FileSendWritePrint(Arg4: TStr79; Arg2: Byte; Arg: Word);
procedure FileSendWriteFile;
procedure FileSendClearConvert(Arg: String);
implementation

{$F+}
procedure FileSendUpdateDisk(Arg: Byte);
var
  Value: TByteArray1;
begin
  if Arg = FileArea3 then
  begin
    Exit;
  end;
  if (FileArea3 <> 0) and (Arg = 0) then
  begin
    UpdateErroStat('Disk space available again');
  end
  else if (FileArea3 = 0) and (Arg <> 0) then
  begin
    UpdateErroStat('Out of disk space. Faxes will be refused');
  end;
  FileArea3 := Arg;
end;

{$F+}
function GetFileSend: Byte;
var
  Temp: Byte;
  Value2: TByteArray1;
begin
  LastKey := GetDosUti27;                                             { Check the keyboard input. }
  Temp := DosUti26GetDosUti2619(LastKey);
  FileArea61 := 0;
  if LastKey = 315 then
  begin
    SetupIntlUpdateSetupIntl9;
  end
  else
  begin
    case StriHelpGetStriHelp10(Temp) of
      27:
        begin
          FileArea61 := 1;
          if FileArea2 <> 0 then
          begin
            UpdateErroStat('Shutting down...');
          end;
        end;
      84:
        begin
          FileArea61 := 8;
        end;
    end;
  end;
  GetFileSend := Temp;
  while KeyReady <> 0 do
  begin
    Temp := OpCrtGetOpCrt9;
  end;
end;

{$F+}
function FileSendGetFileSend: Byte;
var
  Temp: Byte;
begin
  FileSendGetFileSend := 0;
  if KeyReady <> 0 then
  begin
    Temp := GetFileSend;
    FileSendGetFileSend := Ord(Temp = 27);
  end;
  if DosUti28GetDosUti28(7)>5 then
  begin
    if FindWritRese <> 0 then
    begin
      FileArea47 := 249;
      FileSendGetFileSend := 1;
    end;
    DosUti28ReadTimeDosUti28(7);
  end;
end;

{$F+}
procedure UpdateFileSend(Arg: TStr79);
var
  Temp2: TStr13;
  Temp3: TStr12 absolute Temp2;
  Value3: Byte absolute Temp2;
begin
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(70, 15, StriMessGetStriMess(FileArea57, 4));
  if FileArea94 = 0 then
  begin
    Temp3 := '(Paused)';
  end
  else
  begin
    Temp3 := StriHelpGetStriHelp5(Arg);
  end;
  if Value3 = 0 then
  begin
    Temp3 := '(Nothing)';
    ColoSeleUpdateColoSele14(61, 17, '   ');
    ColoSeleUpdateColoSele14(69, 17, '   ');
  end;
  ColoSeleUpdateColoSele14(66, 16, StriMessClearStriMess(Temp2, 12));
end;

{$F+}
function FileSendGetFileSend2(Arg2: Word; Arg: Word): TStr79;
var
  Temp: Word;
  Temp4: TByteArray44;
  Temp5: TStr3;
  Temp6: TStr3;
  Dispatch14: TStr5;
  TextBuf: String;
  Num: Word;
  Temp7: Word;
  Temp8: Word;
  Temp9: Word;
  Temp10: TStr2 absolute Temp5;
  Temp11: TStr2 absolute Temp6;
  Temp12: TStr4 absolute Dispatch14;
  Idx: Integer absolute Temp;
  Temp13: TItems absolute Dispatch14;
  Value4: Byte absolute Temp4;
  Temp14: TByteArray43 absolute Temp4;
  {$F+}
  procedure ReadDateFileSend(InnerArg: Word);
  var
    Temp15: TStr5;
    Idx2: Integer;
    Temp16: TStr4 absolute Temp15;
    Num2: Word absolute Idx2;
    Temp17: TItems absolute Temp15;
  begin
    Str(InnerArg: 4, Temp16);                                         { Convert the number to text. }
    for Idx2 := 1 to 4 do
    begin
      if Temp17[Num2] = 32 then
      begin
        Temp17[Num2] := 48;
      end;
    end;
    TextBuf := Dispatch14+Temp15;
  end;

begin
  GetDate(Num, Temp7, Temp8, Temp9);                                  { Read the system date. }
  Str(Temp7: 2, Temp10);
  Str(Temp8: 2, Temp11);
  Temp12 := Temp5+Temp6;
  for Idx := 1 to 4 do
  begin
    if Temp13[Temp] = 32 then
    begin
      Temp13[Temp] := 48;
    end;
  end;
  FillChar(Value4, 43, 0);                                            { Initialise the work area. }
  Temp := 0;
  repeat
    Inc(Temp);
    ReadDateFileSend(Temp);
    FindFirst(PFields(PPointer(PbSeAreaPtr)^)^.v+TextBuf+'.*', 63, SearchRec(Temp14));
  until (DosStatus <> 0) or (Temp = 999);
  if (Temp <= 999) and (DosStatus <> 0) then
  begin
    FileSendGetFileSend2 := PFields(PPointer(PbSeAreaPtr)^)^.v+TextBuf+'.'+FileArea53;
  end
  else
  begin
    UpdateAsynPro9(4);
    FileSendGetFileSend2 := 'NONAME.'+FileArea53;
  end;
end;

{$F+}
function FileSendSetReset(Arg3: Word; Arg4: Word; Arg: TStr20): Byte;
var
  Temp18: Text;
  Temp19: TStr81;
  Temp20: TByteArray2;
  Temp21: TStr79;
  Value5: Byte;
  Value6: Byte;
  Value7: Byte absolute Temp21;
  Value8: Byte absolute Temp20;
  Temp22: TStr80 absolute Temp19;
  Value9: Byte absolute Temp19;
  Temp23: TFields2 absolute Temp19;
begin
  FileSendSetReset := 1;
  if FileArea3 <> 0 then
  begin
    FileSendSetReset := 0;
  end
  else
  begin
    if (PathArea19 = 0) or (SetuArea7 = 139) then
    begin
      Exit;
    end;
    Assign(Temp18, FileArea83+'INCOMING.CTL');                        { Associate the file with its DOS name. }
    Reset(Temp18);
    if IOResult = 0 then
    begin
      Value5 := 0;
      Value6 := 1;
      Value7 := 0;
      Value8 := 0;
      Arg := StriMessGetStriMess16(StriMessGetStriMess17(StriHelpGetStriHelp12(Arg)));
      {$I+}while (Byte(Eof(Temp18)) = 0) and (Value8 = 0) do
      begin
        ReadLn(Temp18, Temp22);                                       { Read through the end of the line. }
        if (Value9 <> 0) and (Temp23.v <> 37) then
        begin
          Temp22 := StriHelpGetStriHelp12(Temp19);
          if Pos('@KILLALIENS', Temp19) <> 0 then
          begin
            Value5 := 1;
          end
          else if Pos('@WELCOME', Temp19) <> 0 then
          begin
            Value6 := 1;
          end
          else if Pos('@GOAWAY', Temp19) <> 0 then
          begin
            Value6 := 0;
          end
          else if Pos(StriMessGetStriMess13(StriMessGetStriMess29(Temp19, 1), [95], 32), Arg) <> 0 then
          begin
            Value8 := 1;
            if Value6 <> 0 then
            begin
              Temp21 := StriMessGetStriMess16(StriMessGetStriMess30(Temp19, 1));
            end;
          end;
        end;
      end;
      {$I-}Close(Temp18);
      if (Value5 <> 0) and (Value8 = 0) then
      begin
        Value6 := 0;
      end;
      FileSendSetReset := Value6;
      if Value6 = 0 then
      begin
        WritReseUpdateWritRese('Rejected caller '+Arg);
      end
      else
      begin
        WritReseUpdateWritRese('Station ID: '+Arg);
        if Value7 = 0 then
        begin
          Temp21 := FileArea84;
        end;
        FaxDataUpdateFaxData21(PbSeAreaPtr, StriMessGetStriMess23(Temp21));
        ColoSeleUpdateColoSele14(13, 15, StriMessClearStriMess(StriMessGetStriMess22(Temp21, 40), 40));
      end;
    end;
  end;
end;

{$F+}
procedure FileSendUpdateFileSend;
begin
  FaxDataUpdateFaxData21(PbSeAreaPtr, FileArea84);
  ColoSeleUpdateColoSele14(13, 15, StriMessClearStriMess(StriMessGetStriMess22(FileArea84, 40), 40));
end;

{$F+}
procedure FileSendUpdateFileSend2;
var
  Temp: Word;
begin
  Temp := AsynPro9GetAsynPro95;
  if (Temp <> FileArea6) and (Temp <> 0) then
  begin
    UpdateErroStat(GetAsynPro9(Temp));
  end;
end;

{$F+}
procedure FileSendUpdateFileSend3(Arg: Word);
begin
  if (Arg = 101) or (Arg = 160) then
  begin
    FileSendUpdateDisk(1);
  end;
end;

{$F+}
procedure FileSendUpdateFileSend4(Arg2: Byte; Arg: Byte);
begin
  CostArea99 := CostArea22;
  case Arg2 of
    1:
      begin
        if Arg <> 0 then
        begin
          ColoSeleUpdateColoSele14(78, 9, Chr(BusySpinnerView[FileArea7]));
          FileArea7 := (FileArea7 + 1) mod 4;
        end
        else
        begin
          ColoSeleUpdateColoSele14(78, 9, ' ');
          FileArea7 := 0;
        end;
      end;
    2:
      begin
        if Arg <> 0 then
        begin
          ColoSeleUpdateColoSele14(78, 17, Chr(BusySpinnerView[FileArea8]));
          FileArea8 := (FileArea8 + 1) mod 4;
        end
        else
        begin
          ColoSeleUpdateColoSele14(78, 17, ' ');
          FileArea8 := 0;
        end;
      end;
  end;
end;

{$F+}
procedure FileSendFindStatus(Arg3: Word; Arg4: Word; Arg2: Byte; Arg: Byte);
var
  Temp24: Longint;
  Value10: TByteArray2;
  Num3: Word;
  Temp25: Longint;
  Dispatch3: TByteArray4;
  Num4: Word;
  Value11: Byte;
  Dispatch4: Byte;
  Dispatch15: TByteArray44;
  Addr: Pointer absolute Temp24;
  Value12: Byte absolute Value10;
  Value13: Byte absolute Num3;
  vCb: Byte absolute Temp25;
  Value14: Byte absolute Dispatch3;
  Temp26: TByteArray43 absolute Dispatch15;
  Temp27: TFields3 absolute Dispatch15;
  Addr2: Pointer absolute Arg4;
begin
  Addr := nil;
  Num4 := FaxDataGetFaxData12(Addr2);
  case Num4 of
    20:
      begin
        UpdateErroStat('Waiting for incoming call');
      end;
    21:
      begin
        UpdateErroStat('No connect on this call');
      end;
    22:
      begin
        UpdateErroStat('Answering incoming call');
      end;
    23:
      begin
        UpdateErroStat('Incoming call validated as fax');
      end;
    24:
      begin
        UpdateErroStat('Getting page data');
        if ReceAreaValue = 5 then
        begin
          ClosRes6UpdateClosRes613(Addr2, Value12, Value13, vCb, Value14);
        end
        else
        begin
          SetFaxClass5(Addr2, Value12, Value13, vCb, Value14);
        end;
        ColoSeleUpdateColoSele16(68, 8, CostArea22, StriMessClearStriMess(StriMessGetStriMess2(Num3), 8));
        ColoSeleUpdateColoSele14(68, 9, StriMessClearStriMess(StriMessGetStriMess2(Temp25), 8));
        MoveCursor(68, 9);                                            { Position the cursor in the window. }
        if DosUti28GetDosUti28(1)>0 then
        begin
          ColoSeleUpdateColoSele14(68, 10, StriMessClearStriMess(StriMessGetStriMess2(Temp25 div DosUti28GetDosUti28(1)),
  8));
        end;
        ColoSeleUpdateColoSele14(68, 11, Copy(GetDosUti28(1), 4, 5));
        FileArea63View := StriHelpGetStriHelp5(FaxDataGetFaxData11(Addr2));
        ColoSeleUpdateColoSele14(21, 13, StriMessClearStriMess(FileArea63, 12));
      end;
    25:
      begin
        UpdateErroStat('Getting end-of-page signal');
      end;
    26:
      begin
        UpdateErroStat('Getting end-of-document status');
      end;
    27:
      begin
        UpdateErroStat('Getting hangup command');
      end;
    28:
      begin
        UpdateErroStat('Got Class 2 FHNG code');
      end;
    40:
      begin
        DosUti28ReadTimeDosUti28(1);
        UpdateErroStat('Getting connection params');
        FaxClassUpdateFaxClass46(Addr2, WritArea41Value, Value11, Dispatch4);
        ColoSeleUpdateColoSele16(21, 8, CostArea22, StriMessGetStriMess2(WritArea41)+'  ');
        ColoSeleUpdateColoSele14(21, 10, StriMessGetStriMess27(Dispatch4));
        ColoSeleUpdateColoSele14(21, 11, StriMessGetStriMess27(Value11));
      end;
    41:
      begin
        UpdateErroStat('Got called-station ID');
        ColoSeleUpdateColoSele16(21, 9, CostArea22, StriMessClearStriMess(Copy(StriMessGetStriMess16(
  FaxClassGetFaxClass23(Addr2)), 1, 26), 26));
      end;
  end;
  if AsynPro9GetAsynPro95 div 10000 = 0 then
  begin
    FileSendUpdateFileSend3(AsynPro9GetAsynPro95 mod 10000);
  end;
  if Arg2 <> 0 then
  begin
    FileArea63Value := 0;
    ColoSeleUpdateColoSele16(68, 8, CostArea21, '        ');
    ColoSeleUpdateColoSele14(68, 9, '        ');
    ColoSeleUpdateColoSele14(21, 9, StriMessClearStriMess('', 26));
    FileArea4 := 1;
    FileSendUpdateFileSend4(1, 1);
  end
  else if Arg <> 0 then
  begin
    ColoSeleUpdateColoSele16(21, 12, CostArea22, StriMessGetStriMess2(FileArea58));
    FileArea4 := 0;
    UpdateErroStat('Waiting for incoming call');
    FileSendUpdateFileSend4(1, 0);
    if (FileArea94 = 0) and (FileArea82 <> 0) and (ClosArea137Value <> 0) then
    begin
      { Start the directory search. }
      FindFirst(PFields(PPointer(PbSeAreaPtr)^)^.v+'*.AP?', 32, SearchRec(Temp26));
      while DosStatus = 0 do
      begin
        if ClosFileSetReset(PFields(PPointer(PbSeAreaPtr)^)^.v+Temp27.v) = 0 then
        begin
          ClosFileWriteClose(PFields(PPointer(PbSeAreaPtr)^)^.v+Temp27.v);
        end;
        FindNext(SearchRec(Temp26));
      end;
      FileSendUpdateFileSend;
    end;
  end
  else
  begin
    if FileArea57<>Temp24 then
    begin
      UpdateFileSend(FileArea60);
      Temp24 := FileArea57;
    end;
    FileSendUpdateFileSend4(1, 1);
  end;
  FileSendUpdateFileSend2;
end;

{$F+}
procedure FileSendUpdateFileSend5(Arg: Byte);
begin
  FileArea := 0;
  case Arg of
    1:
      begin
        FileArea55 := 0;
      end;
    2:
      begin
        FileArea55 := 1;
      end;
    3:
      begin
        FileArea55 := 2;
      end;
    4:
      begin
        FileArea55 := 3;
      end;
    5:
      begin
        FileArea55 := 2;
        FileArea := 1;
      end;
    6:
      begin
        FileArea55 := 3;
        FileArea := 1;
      end;
  end;
end;

{$F+}
function ClearFileSend: Longint;
var
  Num3: Longint;
  Num5: Integer;
  Temp6: TByteArray44;
  Value15: Byte absolute Temp6;
  Temp28: TByteArray43 absolute Temp6;
  Temp29: TFields3 absolute Temp6;
  vAw: Word absolute Num5;
  Addr3: Pointer absolute Num3;
begin
  ClearFileSend := 0;
  FillChar(Value15, 43, 0);                                           { Initialise the work area. }
  FindFirst(FileArea84+'*.'+'(#)', 63, SearchRec(Temp28));
  if DosStatus = 0 then
  begin
    Val(FileWritGetFileWrit(Temp29.v), Num3, Num5);
    if vAw <> 0 then
    begin
      Addr3 := nil;
    end;
    ClearFileSend := Num3;
  end;
end;

{$F+}
procedure SetFileSend(Arg4: TStr79; Arg: TStr4);
var
  Temp30: TFile;
  Temp31: TStr67;
  Temp32: TStr9;
  Temp33: TStr5;
begin
  FSplit(Arg4, Temp31, Temp32, Temp33);                               { Separate the drive, path, name and extension. }
  Assign(Temp30, Arg4);
  Rename(Temp30, Temp31+Temp32+'.'+Arg);
  if IOResult <> 0 then
  begin
  end;
end;

{$F+}
procedure FileSendSetDirectory;
var
  Temp34: Text;
  Temp35: Longint;
  Idx3: Integer;
  Temp36: TStr79;
  Value16: Byte;
  Temp37: TByteArray43;
  Value17: Byte absolute Temp37;
  Addr4: Pointer absolute Temp35;
  Temp38: TFields3 absolute Temp37;
  Temp39: TFields4 absolute Temp37;
  Value18: Byte absolute Temp36;
  Temp40: TItems absolute Temp36;
  Temp41: TFile absolute Temp34;
begin
  Inc(FileArea58);
  Inc(FileArea59);
  Inc(FileArea57);
  FillChar(Value17, 43, 0);                                           { Initialise the work area. }
  FindFirst(PFields(PPointer(PbSeAreaPtr)^)^.v+'*.'+'(#)', 63, SearchRec(Temp37));
  if DosStatus = 0 then
  begin
    Addr4 := nil;
    Value16 := Pos('.', Temp38.v);
    if Value16 = 0 then
    begin
      Value16 := Temp39.v;
    end
    else
    begin
      Dec(Value16);
    end;
    Val(Copy(Temp38.v, 1, Value16), Temp35, Idx3);                    { Read the number and return the error position. }
    Inc(Temp35);
    Str(Temp35: 8, Temp36);
    for Value16 := 1 to Value18 do
    begin
      if Temp40[Value16] = 32 then
      begin
        Temp40[Value16] := 48;
      end;
    end;
    Assign(Temp34, PFields(PPointer(PbSeAreaPtr)^)^.v+Temp38.v);      { Associate the file with its DOS name. }
    Rename(Temp41, PFields(PPointer(PbSeAreaPtr)^)^.v+Temp36+'.'+'(#)');
    if IOResult <> 0 then
    begin
    end;
  end
  else
  begin
    Assign(Temp34, PFields(PPointer(PbSeAreaPtr)^)^.v+'00000001.'+'(#)');
    Rewrite(Temp34);
    if IOResult = 0 then                                              { Check the file operation. }
    begin
      {$I+}WriteLn(Temp34, 'The name of this file indicates the total number');
      WriteLn(Temp34, 'of faxes received and stored in this directory.');
      Close(Temp34);
    end;
    if IOResult <> 0 then
    begin
    end;
  end;
end;

{$F+}
procedure FileSendUpdateFileSend6(Arg: String);
begin
  ColoSeleUpdateColoSele16(13, 17, CostArea22, StriMessClearStriMess(Copy(Arg, 1, 40), 40));
  WritReseUpdateWritRese(Arg);
end;

{$F+}
procedure FileSendUpdateFileSend7(var Arg5; Arg3: String; Arg2: TStr79; Arg: Byte);
begin
  with TView(Arg5) do
  begin
    case Arg of
      3:
        begin
          FileSendUpdateFileSend6('StartReceive '+Arg2+'  Remote ID: '+Arg3);
        end;
      4:
        begin
          FileSendUpdateFileSend6('EndReceive ');
          FileSendSetDirectory;
        end;
      6:
        begin
          FileSendUpdateFileSend6('FailReceive ('+GetAsynPro9(AsynPro9GetAsynPro95)+')');
          SetFileSend(PFields(PPointer(PbSeAreaPtr)^)^.v+Arg2, 'AP!');
        end;
      5:
        begin
          FileSendUpdateFileSend6('SkipReceive ('+GetAsynPro9(AsynPro9GetAsynPro95)+')');
        end;
    else
      FileSendUpdateFileSend6('UnkStatus ('+GetAsynPro9(AsynPro9GetAsynPro95)+')');
    end;
  end;
end;

{$F+}
procedure FileSendUpdateFileSend8(Arg: TStr79);
begin
  if AsynPro9GetAsynPro95 = 0 then
  begin
    FileSendUpdateFileSend6('PrintFax '+Arg);
  end
  else
  begin
    FileSendUpdateFileSend6('PrintFail ('+GetAsynPro9(AsynPro9GetAsynPro95)+'): '+Arg);
  end;
end;

{$F+}
procedure FileSendUpdateFileSend9(Arg: Byte);
begin
  if Arg <> 0 then
  begin
    FileSendUpdateFileSend6('Fax started ');
  end
  else
  begin
    FileSendUpdateFileSend6('Fax ended');
  end;
end;

{$F+}
procedure FileSendUpdateFileSend10(Arg: Byte);
begin
  if Arg = 0 then
  begin
    FileSendUpdateFileSend6('PrintPaused ');
  end
  else
  begin
    FileSendUpdateFileSend6('PrintResumed ');
  end;
end;

{$F+}
procedure FileSendOpenReset;
var
  Temp: Word;
  Value2: Byte;
  Temp24: TByteArray1;
  Idx: Integer absolute Temp;
begin
  if ReceAreaValue = 5 then
  begin
    repeat
      FileArea56 := ClosRes6GetClosRes64(PbSeAreaPtr);
    until FileArea56 <> 2;
  end
  else
  begin
    repeat
      FileArea56 := RunFaxClass12(PbSeAreaPtr);
    until FileArea56 <> 2;
  end;
  if (FileArea56 = 3) and (FileArea61 <> 1) then
  begin
    if FileArea63Value <> 0 then
    begin
      SetFileSend(PFields(PPointer(PbSeAreaPtr)^)^.v+FileArea63, 'AP!');
    end;
    Temp := 0;
    repeat
      Inc(Temp);
      Value2 := GetFaxClass6(PbSeAreaPtr);
    until (Value2 <> 0) or (KeyReady <> 0) or (FileArea47 <> 0) or (Idx > 5);
    if Value2 = 0 then
    begin
      UpdateErroStat('Failed to reset modem, Status: '+GetAsynPro9(AsynPro9GetAsynPro95));
    end;
    FaxClassSetStatus12(PbSeAreaPtr);
  end;
end;

{$F+}
function FileSendGetFileSend3(Arg2: Word; Arg: Word): Byte;
var
  Temp: TByteArray1;
begin
  FileSendGetFileSend3 := 0;
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(61, 17, StriMessGetStriMess(Arg2, 3));
  ColoSeleUpdateColoSele14(69, 17, '   ');
  if (Arg > 0) and (Arg >= Arg2) then
  begin
    ColoSeleUpdateColoSele14(69, 17, StriMessGetStriMess(Arg, 3));
  end
  else
  begin
    ColoSeleUpdateColoSele14(69, 17, '???');
  end;
end;

{$F+}
function FileSendGetFileSend4(Arg2: Word; Arg: Word): Byte;
var
  Temp: TByteArray1;
begin
  FileSendGetFileSend4 := 0;
  FileSendUpdateFileSend4(2, 1);
end;

{$F+}
function FileSendGetFileSend5(Arg: Word): Byte;
var
  Temp: TByteArray1;
begin
  FileSendGetFileSend5 := 0;
  FileSendOpenReset;
end;

{$F+}
function FileSendClearFileSend(Arg: String): Longint;
var
  Temp42: TByteArray44;
  Total: Longint;
  Addr5: Pointer absolute Total;
  Value19: Byte absolute Temp42;
  Temp43: TByteArray43 absolute Temp42;
begin
  FileSendClearFileSend := 0;
  Addr5 := nil;
  FillChar(Value19, 43, 0);                                           { Initialise the work area. }
  FindFirst(StriMessGetStriMess23(Arg)+'*.'+FileArea53, 63, SearchRec(Temp43));
  while DosStatus = 0 do
  begin
    Inc(Total);
    FindNext(SearchRec(Temp43));
  end;
  FileSendClearFileSend := Total;
end;

{$F+}
function FileSendClearFileSend2: TStr79;
var
  Dispatch10: TByteArray44;
  Dispatch21: TByteArray44;
  Value20: Byte absolute Dispatch10;
  Temp44: TByteArray43 absolute Dispatch10;
  Temp45: TByteArray43 absolute Dispatch21;
  Temp46: TFields5 absolute Dispatch10;
  Temp47: TFields5 absolute Dispatch21;
  Temp48: TFields3 absolute Dispatch21;
begin
  FileSendClearFileSend2 := '';
  FillChar(Value20, 43, 0);                                           { Initialise the work area. }
  FindFirst(PFields(PPointer(PbSeAreaPtr)^)^.v+'*.'+FileArea53, 63, SearchRec(Temp44));
  if DosStatus <> 0 then
  begin
    Exit;
  end;
  Temp45 := Temp44;
  while DosStatus = 0 do
  begin
    FindNext(SearchRec(Temp44));
    if (DosStatus = 0) and (Temp46.v<Temp47.v) then                   { Check the DOS return code. }
    begin
      Temp45 := Temp44;
    end;
  end;
  FileSendClearFileSend2 := Temp48.v;
end;

{$F+}
procedure FileSendClearFileSend3;
var
  Dispatch31: TFile;
  Temp49: TByteArray44;
  vACb: Byte absolute Temp49;
  Temp50: TByteArray43 absolute Temp49;
  Temp51: TFields3 absolute Temp49;
begin
  if DialogsGetDialogs11('Delete all printed fax files (Y/N)?', 0, 0) <> 0 then
  begin
    FillChar(vACb, 43, 0);                                            { Initialise the work area. }
    FindFirst(FileArea84+'*.'+'AP$', 63, SearchRec(Temp50));
    while DosStatus = 0 do
    begin
      Assign(Dispatch31, FileArea84+Temp51.v);
      {$I-}Erase(Dispatch31);
      if IOResult <> 0 then
      begin
      end;
      FindNext(SearchRec(Temp50));
    end;
  end;
end;

{$F+}
procedure FileSendClearReceive;
var
  Dispatch31: TFile;
  Temp49: TByteArray44;
  Temp52: TByteArray1;
  vACb: Byte absolute Temp49;
  Temp50: TByteArray43 absolute Temp49;
  Temp51: TFields3 absolute Temp49;
begin
  if DialogsGetDialogs11('Delete "Receive Failed" fax files (Y/N)?', 0, 1) <> 0 then
  begin
    FillChar(vACb, 43, 0);                                            { Initialise the work area. }
    FindFirst(FileArea84+'*.'+'AP!', 63, SearchRec(Temp50));
    while DosStatus = 0 do
    begin
      Assign(Dispatch31, FileArea84+Temp51.v);
      Erase(Dispatch31);
      if IOResult <> 0 then
      begin
      end;
      FindNext(SearchRec(Temp50));
    end;
  end;
end;

{$F+}
procedure FileSendUpdateFileSend11;
begin
  FaxDataUpdateFaxData23(PbSeAreaPtr, @FileSendGetFileSend2);
  FaxDataUpdateFaxData17(PbSeAreaPtr, @FileSendFindStatus);
  FaxDataUpdateFaxData22(PbSeAreaPtr, @FileSendUpdateFileSend7);
  FaxDataUpdateFaxData24(PbSeAreaPtr, @FileSendSetReset);
  if FileArea84Value <> 0 then
  begin
    FaxDataUpdateFaxData21(PbSeAreaPtr, FileArea84);
  end;
  FaxClassUpdateFaxClass42(PbSeAreaPtr, '');
  FaxClassUpdateFaxClass56(PbSeAreaPtr, PathArea18);
  FaxClassUpdateFaxClass45(PbSeAreaPtr, PathArea6, PathArea9);
end;

{$F+}
function FileSendGetModem(Arg: Byte): Byte;
label Branch;
var
  Temp24: TByteArray3;
  Value21: Byte;
  Value10: Byte;
  Num3: Word;
  Num5: Word;
  Temp25: TByteArray2;
  Temp53: TByteArray1;
  Num6: Word absolute Temp24;
  Idx4: Integer absolute Temp24;
begin
  FileSendGetModem := 0;
  FileSendUpdateFileSend5(FileArea89);
  ClosUpdateClos4(FileArea54Value);
  if AsynPro9GetAsynPro95 <> 0 then
  begin
    TermKeysUpdateTermKeys8('Failed to initialize print data', 1);
  end;
  ClosUpdateClos10(FileArea54Value, @FileSendGetFileSend3);
  ClosUpdateClos8(FileArea54Value, @FileSendGetFileSend4);
  ClosUpdateClos9(FileArea54Value, @FileSendGetFileSend5);
  if FileArea89 > 2 then
  begin
    ClosUpdateClos13(FileArea54Value, FileArea);
  end;
  ClosUpdateClos11(FileArea54Value, FileArea92);
  ClosUpdateClos12(FileArea54Value, FileArea95);
  ClosUpdateClos14(FileArea54Value, FileArea93);
  FileArea61 := 0;
  FileArea57Ptr := nil;
  FileArea58Ptr := nil;
  FileArea60Value := 0;
  FileArea62Value := 0;
  UpdateReceive(0);
  FileArea57 := FileSendClearFileSend(FileArea84);
  FileArea59 := ClearFileSend;
  DosUti24UpdateDosUti2423(WritArea15Ptr, @FileSendGetFileSend);
  Num3 := WritArea48;
  Num5 := WritArea49;
  ReceAreaValue := PathArea5;
  if (Arg = 0) and (ReceAreaValue = 5) then
  begin
    ClosRes6UpdateClosRes6(PbSeAreaValue, FileArea79);
    if PbSeAreaCount=0 then
    begin
      UpdateErroStat('Could not initialize CAS, falling back ('+StriMessGetStriMess2(AsynPro9GetAsynPro95)+')');
      DosUti28UpdateDosUti28(80);
      ReceAreaValue := 1;
    end
    else
    begin
      FileSendUpdateFileSend11;
      ClosRes6UpdateClosRes611(PbSeAreaPtr, @FileSendGetFileSend);
      FaxDataUpdateFaxData17(PbSeAreaPtr, @FileSendFindStatus);
      FaxDataUpdateFaxData22(PbSeAreaPtr, @FileSendUpdateFileSend7);
      WritArea38 := 1;
      ClosRes6UpdateClosRes67(PbSeAreaPtr, WritArea38Value, 1);
      FileArea53 := 'DCX';
      ClosRes6UpdateClosRes67(PbSeAreaPtr, WritArea38Value, 1);
    end;
  end;
  if ReceAreaValue <> 5 then
  begin
    UpdateErroStat('Initializing fax settings...');
    ConnStarUpdateConnStar2(PathArea3, 0);
    if WritArea46 = 1 then
    begin
      if ModeArea8>19200 then
      begin
        UpdateDosUti24(WritArea15Ptr, 19200);
      end;
      WritReseUpdateWritRese21;
      WritArea48Count := 134225920;
      WritReseUpdateOpen(1);
      DosUti24UpdateDosUti2423(WritArea15Ptr, @FileSendGetFileSend);
    end;
    if WritArea15=0 then
    begin
      UpdateErroStat('Failed to open port');
      goto Branch;
    end;
    PbSeAreaPtr := nil;
    FaxClassClearFaxClass5(PbSeAreaValue, FileArea79, WritArea15);
    FaxClassUpdateFaxClass57(PbSeAreaPtr, 1);
    if PbSeAreaCount=0 then
    begin
      UpdateErroStat('Failed to Initialize fax settings');
      goto Branch;
    end;
    FileSendUpdateFileSend11;
  end;
  if Arg <> 0 then
  begin
    ReceAreaValue := GetFaxClass(PbSeAreaPtr, PathArea4);
    UpdateErroStat('Starting fax retrieve at once...');
    with PFields3(PbSeAreaPtr)^ do
    begin
      with PFields2(FieldPtr)^ do
      begin
        with PFields2(FieldPtr2)^ do
        begin
          with PFields2(WritArea15Ptr)^ do
          begin
            FaxClassUpdateFaxClass58(PbSeAreaPtr, 1);
            FileArea4 := 1;
            FaxClassUpdateFaxClass55(PbSeAreaPtr);
          end;
        end;
      end;
    end;
  end
  else
  begin
    if PathArea7 <> 0 then
    begin
      FaxClassUpdateFaxClass43(PbSeAreaPtr, 2400, 0);
    end;
    WritReseUpdateDial(PathArea8, 0);
    UpdateDosUti28(150);
    DosUti24UpdateDosUti2412(WritArea15);
    FaxCArea25(WritArea15, 1, 1);
    UpdateErroStat('Retrieving modem information...');
    Num6 := 0;
    repeat
      Inc(Num6);
      Value21 := FaxClassCopyText2(PbSeAreaPtr, PFields4(ErroArea2Ptr)^.v, PFields5(ErroArea2Ptr)^.v, PFields6(
  ErroArea2Ptr)^.v, PFields7(
ErroArea2Ptr)^.v, 1);
    until (Value21 <> 0) or (Idx4 > 5) or (FileArea61 = 1);
    if Value21 <> 0 then
    begin
      PByte(ErroArea2Ptr)^ := 1;
      FaxClassGetFaxClass22(PbSeAreaPtr, PFields8(ErroArea2Ptr)^.v, PFields9(ErroArea2Ptr)^.v, PFields10(ErroArea2Ptr)^.v,
  0);
    end
    else
    begin
      UpdateErroStat('Unable to identify modem');
      goto Branch;
    end;
    if PFields9(ErroArea2Ptr)^.v = 0 then
    begin
      ReceAreaValue := 2;
    end;
    ReceAreaValue := GetFaxClass(PbSeAreaPtr, ReceAreaValue);
    if not (ReceAreaValue in [2, 3, 5]) then
    begin
      UpdateErroStat('Failed to set fax class');
      goto Branch;
    end;
    UpdateErroStat('Initializing modem for fax receive...');
    if GetFaxClass6(PbSeAreaPtr) = 0 then
    begin
      UpdateErroStat('Failed to prepare modem, Status: '+GetAsynPro9(AsynPro9GetAsynPro95));
      goto Branch;
    end;
    FaxClassSetStatus12(PbSeAreaPtr);
    UpdateErroStat('Waiting for incoming call');
  end;
  ErroStatUpdateErroStat;
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(13, 15, StriMessGetStriMess22(FileArea84, 40));
  ColoSeleUpdateColoSele14(13, 16, StriMessGetStriMess22(FileArea90, 40));
  UpdateFileSend(FileArea60);
  FileSendUpdateFileSend9(1);
  Value10 := 0;
  DosUti28ReadTimeDosUti28(6);
  DosUti28ReadTimeDosUti28(7);
  DosUti28ReadTimeDosUti28(8);
  repeat
    FileSendOpenReset;
    if (FileArea4 = 0) and (WritArea98 > 0) and (WritArea98<DosUti28GetDosUti28(6)) then
    begin
      TermScrUpdateTermScr7(0, 0);
    end;
    if FileArea61 <> 0 then
    begin
      DosUti28ReadTimeDosUti28(6);
    end;
    case FileArea61 of
      0:
        begin
        end;
      1:
        begin
          Value10 := 1;
        end;
      12:
        begin
          if (FaxRetryDelayValue = 0) and (FileArea4 = 0) then
          begin
            FileArea59 := ClearFileSend;
          end;
        end;
      6:
        begin
          if (FaxRetryDelayValue = 0) and (FileArea4 = 0) then
          begin
            FileSendClearFileSend3;
          end;
        end;
      7:
        begin
          if (FaxRetryDelayValue = 0) and (FileArea4 = 0) then
          begin
            FileSendClearReceive;
          end;
        end;
      8:
        begin
          if FaxRetryDelayValue = 0 then
          begin
            FileArea94Flag := FileArea94 = 0;
            FileArea62Value := 0;
            FileSendUpdateFileSend10(FileArea94);
            FileArea57 := FileSendClearFileSend(PFields(PPointer(PbSeAreaPtr)^)^.v);
            UpdateFileSend(FileArea60);
          end;
        end;
      3:
        begin
          if (FileArea4 = 0) and (FaxRetryDelayValue = 0) then
          begin
          end;
        end;
      4:
        begin
          if (FileArea4 = 0) and (FaxRetryDelayValue = 0) then
          begin
          end;
        end;
      5:
        begin
          if (FaxRetryDelayValue = 0) and (FileArea4 = 0) then
          begin
          end;
        end;
      9:
        begin
          if FaxRetryDelayValue = 0 then
          begin
            FileArea93Flag := FileArea93 = 0;
            ClosUpdateClos14(FileArea54Value, FileArea93);
          end;
        end;
      10:
        begin
          FileArea58Ptr := nil;
        end;
      11:
        begin
          FileArea59Ptr := nil;
        end;
    else
      RunError(13);
    end;
    FileArea61 := 0;
    if AsynPro9GetAsynPro95 = 2926 then
    begin
      Value10 := 1;
    end;
    if (FileArea56 = 1) and (FileArea57>0) and (Value10 = 0) and (FileArea94 <> 0) then
    begin
      FileArea60 := FileSendClearFileSend2;
      UpdateFileSend(FileArea60);
      if FileArea60Value > 0 then
      begin
        if FileArea89 = 7 then
        begin
          if ClosRe10CloseClose(PFields(PPointer(PbSeAreaPtr)^)^.v+FileArea60, FileArea83+'PRINTFAX.APF') <> 0 then
          begin
            FileWritWriteError(0, 0, FileArea83+'FAXPRINT.APF', FileArea83+'FAXPRINT', 0);
            if PortResult = 0 then
            begin
              RunExternalProgram('', FileArea91, 0, 0, 1);
            end;
          end;
          FileArea62Value := 0;
          FileSendUpdateFileSend8(FileArea60);
          if (FileArea82 <> 0) and (ClosFileSetReset(PFields(PPointer(PbSeAreaPtr)^)^.v+FileArea60) = 0) then
          begin
            ClosFileWriteClose(PFields(PPointer(PbSeAreaPtr)^)^.v+FileArea60);
          end;
          SetFileSend(PFields(PPointer(PbSeAreaPtr)^)^.v+FileArea60, 'AP$');
          FileArea60Value := 0;
          Dec(FileArea57);
          UpdateErroStat('Waiting for incoming call');
        end
        else
        begin
          FaxRetryDelayValue := 1;
          ClosUpdateClos33(FileArea54, FileArea55, FileArea90, PFields(PPointer(PbSeAreaPtr)^)^.v+FileArea60);
          if AsynPro9GetAsynPro95 = 0 then
          begin
            FileArea62Value := 0;
            FileSendUpdateFileSend8(FileArea60);
            if (FileArea82 <> 0) and (ClosFileSetReset(PFields(PPointer(PbSeAreaPtr)^)^.v+FileArea60) = 0) then
            begin
              ClosFileWriteClose(PFields(PPointer(PbSeAreaPtr)^)^.v+FileArea60);
            end;
            SetFileSend(PFields(PPointer(PbSeAreaPtr)^)^.v+FileArea60, 'AP$');
            FileArea60Value := 0;
            Dec(FileArea57);
            UpdateErroStat('Waiting for incoming call');
          end
          else
          begin
            Inc(FileArea62Value);
            if FileArea62Value = 1 then
            begin
              FileSendUpdateFileSend8(FileArea60);
            end;
            if FileArea62Value > 5 then
            begin
              FileArea94 := 0;
              FileSendUpdateFileSend10(FileArea94);
            end;
            FileSendUpdateFileSend2;
          end;
        end;
        FaxRetryDelayValue := 0;
        UpdateFileSend(FileArea60);
        FileSendUpdateFileSend;
      end;
      FileSendUpdateFileSend4(2, 0);
    end;
    if (Arg <> 0) and (FileArea4 = 0) and (FaxRetryDelayValue = 0) then
    begin
      Value10 := 1;
    end;
  until (Value10 <> 0) or (FileArea47 <> 0);
  Branch:
  if PbSeAreaCount<>0 then
  begin
    if ReceAreaValue = 5 then
    begin
      ClosRes6UpdateClosRes62(PbSeAreaValue);
    end
    else
    begin
      FreeFaxClass3(PbSeAreaValue);
    end;
  end;
  FileSendUpdateDisk(0);
  FileSendUpdateFileSend9(0);
  if WritArea46 = 1 then
  begin
    UpdateDosUti24(WritArea15Ptr, ModeArea8);
    WritReseUpdateWritRese21;
    WritArea48 := Num3;
    WritArea49 := Num5;
    WritReseUpdateOpen(1);
  end;
  ColoSeleUpdateColoSele28;
  ClosUpdateClos5(FileArea54Value);
end;

{$F+}
procedure FileSendUpdateFileSend12;
var
  Value: Byte;
  Temp: TByteArray1;
begin
  repeat
    Value := FileSendGetModem(0);
    if Value <> 0 then
    begin
      StartTone(1000);
      AsynPro7UpdateAsynPro73(1000);
      StopTone;
    end;
  until Value = 0;
end;

{$F+}
procedure FileSendUpdateFileSend13(Arg: TStr79);
begin
  RunExternalProgram(FileArea83+'FAXSHOW.EXE', Arg, 1, 0, 1);
end;

{$F+}
procedure FileSendUpdateFileSend14(Arg5: TStr79; Arg3: TStr79; Arg2: TStr79; Arg: Byte);
var
  Value22: Byte;
  Value23: Byte;
  Num7: Word;
  Temp9: TStr79;
  Value24: Byte absolute Temp9;
  Value25: Byte absolute Arg5;
  {$F+}
  function FileSendCloseClose(InnerArg: TStr79): Word;
  var
    Num8: Word;
    Num9: Word;
    Num10: Word;
    Num11: Word;
    TextBuf2: String;
    TextBuf3: String;
    Temp54: Text;
    Temp55: Text;
    Value26: Byte absolute TextBuf2;
    Temp56: TFields2 absolute TextBuf2;
    Idx5: Integer absolute Num10;
    Idx6: Integer absolute Num11;
    Temp57: TItems absolute TextBuf2;
    Temp58: TFields9 absolute TextBuf3;
    Value27: Byte absolute TextBuf3;
  begin
    Num8 := 0;
    Num9 := 0;
    FileSendCloseClose := 0;
    Assign(Temp54, InnerArg);                                         { Associate the file with its DOS name. }
    Assign(Temp55, FileArea83+'COVER.TMP');
    Reset(Temp54);
    if IOResult = 0 then
    begin
      Rewrite(Temp55);
      if IOResult <> 0 then
      begin
        {$I+}Close(Temp54);
      end
      else
      begin
        while Byte(Eof(Temp54)) = 0 do                                { Check for the end of the file. }
        begin
          ReadLn(Temp54, TextBuf2);
          if (Value26 = 0) or (Value26 <> 0) and (Temp56.v <> 37) then
          begin
            Inc(Num9);
            Num10 := Pos('$', TextBuf2);
            while Idx5 > 0 do
            begin
              Num11 := Num10;
              while (Value26 >= Idx6) and (Temp57[Num11] <> 32) do
              begin
                Inc(Num11);
              end;
              Dec(Num11, Num10);
              TextBuf3 := Copy(TextBuf2, Num10, Num11);               { Extract the required part of the string. }
              Delete(TextBuf2, Num10, Num11);
              case StriHelpGetStriHelp10(Temp58.v) of
                68:
                  begin
                    TextBuf3 := ReadDateDosUti28;
                  end;
                84:
                  begin
                    TextBuf3 := DosUti28ReadTimeDosUti282;
                  end;
                73:
                  begin
                    TextBuf3 := FileArea79;
                  end;
                83:
                  begin
                    TextBuf3 := Arg3;
                  end;
                70:
                  begin
                    TextBuf3 := FileArea96;
                  end;
                82:
                  begin
                    TextBuf3 := FileArea97;
                  end;
                80:
                  begin
                    TextBuf3 := FileArea98;
                  end;
              else
                Value27 := 0;
              end;
              Insert(TextBuf3, TextBuf2, Num10);                      { Insert the text at the requested position. }
              Num10 := Pos('$', TextBuf2);
            end;
            WriteLn(Temp55, TextBuf2);
          end;
        end;
        {$I-}Close(Temp54);
        Close(Temp55);
        if IOResult = 0 then
        begin
          if Num8 = 0 then
          begin
            FileSendCloseClose := Num9;
          end
          else
          begin
            FileSendCloseClose := Num8;
          end;
        end;
      end;
    end;
  end;

begin
  if Arg <> 0 then
  begin
    Temp9 := FileArea83+FileArea86;
  end
  else
  begin
    Value24 := 0;
  end;
  if Value24 <> 0 then
  begin
    Value23 := 0;
    Num7 := FileSendCloseClose(Temp9);
    if FileArea87 <> 0 then
    begin
      ChangeClosRe10(FileArea83);
      if Num7 > 0 then
      begin
        DownArea23 := 0;
        if FileArea80 <> 0 then
        begin
          DownArea23Text := ' /H ';
        end;
        if (RunExternalProgram('COMPOSE.EXE', DownArea23Text+'COVER.CMP', 1, 0, 0) <> 0) and (DosExitCode = 0) then
        begin
          Temp9 := 'COVER.APF';
          Value23 := 1;
        end;
      end;
      ChangeClosRe10(PhonArea18Text);
    end;
    if Value23 = 0 then
    begin
      if GetFileWrit(Temp9) = 0 then
      begin
        if FileWritGetFileWrit2(Temp9) = 1 then
        begin
          Temp9 := 'COVER.TMP';
        end
        else
        begin
          if FileWritGetFileWrit3(Temp9, 0, Value24, 0) = 0 then
          begin
            Exit;
          end;
          Temp9 := ClosRe10GetClosRe10(Temp9);
        end;
      end
      else
      begin
        Temp9 := ClosRe10GetClosRe10(Temp9);
      end;
    end;
  end;
  Value22 := 0;
  if GetFileWrit(Arg5) = 0 then
  begin
    if FileWritGetFileWrit3(Arg5, 0, Value25, 1) = 0 then
    begin
      Exit;
    end;
    Value22 := 1;
  end;
  Arg5 := FExpand(Arg5);
  repeat
    DownArea23Text := 'Exit';
    WritArea38 := DialogsGetDialogs13('View fax before sending', 'Send the fax', 'View fax', DownArea23Text, 4, 1);
    if WritArea38 = 1 then
    begin
      SetuArea9 := ErroStatGetErroStat2(Arg5, Arg2, FileArea98, FileArea96, FileArea97, Arg3, Temp9, FileArea81);
      if (SetuArea9 <> 0) and (SetuArea9 <> 2) then
      begin
        WriteMemory(1, ScreenRows, ScreenCols, ScreenRows, ModeArea44, ModeArea44, 0, 0, 0, '');
        ColoSeleUpdateColoSele16(2, 1, ModeArea44 xor 128, 'Error sending fax, press any key');
        GetDosUti27;
        ColoSeleUpdateColoSele28;
      end;
      WritArea38 := 4;
    end
    else if WritArea38 = 2 then
    begin
      FileSendUpdateFileSend13(Arg5);
      WritArea38 := 0;
    end
    else if WritArea38 = 3 then
    begin
      WritArea38 := 4;
    end;
  until (WritArea38 = 4) or (LastKey = 27);                           { Check the keyboard input. }
  if Value22 <> 0 then
  begin
    SetClosRe10(Arg5);
  end;
  LastKey := 0;
end;

{$F+}
function FileSendGetSend(var Arg6; var Arg4; var Arg): Byte;
var
  Temp: Byte;
begin
  FileSendGetSend := 0;
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - 38, 2, CentreCol + 38, 11, CostArea20, CostArea21, 3, 1, HostArea15, ' Send information ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(26, 1, 26, 8, CostArea5);
  ColoSeleUpdateColoSele14(26, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(26, 9, Chr(CostArea4));
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Send with cover page');
  ColoSeleUpdateColoSele14(2, 2, 'Send without cover page');
  ColoSeleUpdateColoSele14(2, 3, 'To');
  ColoSeleUpdateColoSele14(2, 4, 'Number');
  ColoSeleUpdateColoSele14(2, 5, 'From');
  ColoSeleUpdateColoSele14(2, 6, 'Subject');
  ColoSeleUpdateColoSele14(2, 7, 'Current cover page');
  ColoSeleUpdateColoSele14(2, 8, 'Dial Prefix');
  ColoSeleUpdateColoSele9(3, 1, ModeArea44);
  ColoSeleUpdateColoSele10(2, 2, 2, 5, ModeArea44);
  ColoSeleUpdateColoSele9(3, 6, ModeArea44);
  ColoSeleUpdateColoSele9(2, 7, ModeArea44);
  ColoSeleUpdateColoSele9(2, 8, ModeArea44);
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(28, 3, FileArea97);
  ColoSeleUpdateColoSele14(28, 4, FileArea98);
  ColoSeleUpdateColoSele14(28, 5, FileArea96);
  ColoSeleUpdateColoSele14(28, 6, String(Arg6));
  ColoSeleUpdateColoSele14(28, 7, FileArea86);
  ColoSeleUpdateColoSele14(28, 8, String(Arg));
  ProtArea3 := 1;
  Temp := 0;
  repeat
    DosUti26UpdateDosUti2611('FAXMANAG.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    LineArea := 'Send the fax with a cover page';
    LineArea2 := 'Send the fax without a cover page';
    LineArea3 := 'Name of the firm or person to receive the fax';
    LineArea4 := 'Number to dial';
    LineArea5 := 'Who is the fax from';
    LineArea6 := 'Subject used in header/cover page';
    LineArea7 := 'Which cover page to use';
    LineArea8 := 'Which dial prefix to use for sending fax';
    LogCArea2Text := 'ESTNFUCD';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    LastKey := DosUti26ClearDosUti26(1, 8, ProtArea3, CostArea23, 1, 24, 1);
    if LastKey = 13 then
    begin
      case ProtArea3 of
        1:
          begin
            FileSendGetSend := 1;
            Byte(Arg4) := 1;
            if FileArea98Value <> 0 then
            begin
              Temp := 1;
            end
            else
            begin
              TermKeysUpdateTermKeys8('You must give a fax number!', 1);
            end;
          end;
        2:
          begin
            FileSendGetSend := 1;
            Byte(Arg4) := 0;
            if FileArea98Value <> 0 then
            begin
              Temp := 1;
            end
            else
            begin
              TermKeysUpdateTermKeys8('You must give a fax number!', 1);
            end;
          end;
        3:
          begin
            SetuArea9 := WritReseGetWritRese2(28, 3, 30, FileArea97View);
          end;
        4:
          begin
            SetuArea9 := WritReseGetWritRese2(28, 4, 24, FileArea98View);
          end;
        5:
          begin
            SetuArea9 := WritReseGetWritRese2(28, 5, 30, FileArea96);
          end;
        6:
          begin
            SetuArea9 := WritReseGetWritRese2(28, 6, 40, TStr40(Arg6));
          end;
        7:
          begin
            CostArea := 1;
            SetuArea9 := WritReseGetWritRese2(28, 7, 12, FileArea86);
            CostArea := 0;
            if (FileArea86Value <> 0) and (DialogsGetDialogs11('Edit cover file', 0, 1) <> 0) then
            begin
              ReportDialogsEditor(FileArea83+FileArea86);
            end;
          end;
        8:
          begin
            SetuArea9 := WritReseGetWritRese2(28, 8, 35, TStr40(Arg));
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until (LastKey = 27) or (Temp <> 0);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
procedure FileSendSetFile;
var
  Dispatch31: TFile;
  Value28: Byte;
  Value29: Byte;
  Temp49: TStr41;
  Temp59: TStr40 absolute Temp49;
  vACb: Byte absolute Temp49;
begin
  WriteMemory(CentreCol - 5, 4, CentreCol + 19, 7, CostArea20, CostArea21, 3, 1, HostArea15, ' Send fax menu ');
  ColoSeleUpdateColoSele14(2, 1, 'Quick note');
  ColoSeleUpdateColoSele14(2, 2, 'File selector');
  ColoSeleUpdateColoSele10(2, 1, 2, 2, ModeArea44);
  LineArea := 'Fast note';
  LineArea2 := 'Use file selector to select a file to fax';
  DosUti26UpdateDosUti2611('FAXMANAG.HLP', '');
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  CostArea9 := 81;
  ModeArea27 := 70;
  { Check the keyboard input. }
  LastKey := DosUti26ClearDosUti26(1, 2, FileArea100, CostArea23, 1, 0, 1);
  ColoSeleUpdateColoSele28;
  if LastKey <> 27 then
  begin
    Value28 := PathArea3;
    if GetPhonEntr(FileArea88, FileArea97Value, FileArea98Value, Value28, SendAreaValue, 1) <> 0 then
    begin
      ConnStarUpdateConnStar2(Value28, 0);
      if SendArea = 0 then
      begin
        Temp59 := PathArea15;
      end
      else
      begin
        Temp59 := ModeArea52View[PFields11(PbFiArea8View[SendArea])^.v];
      end;
      if FileSendGetSend(PFields12(PbFiArea8View[SendArea])^.v, Value29, vACb) <> 0 then
      begin
        if FileArea100 = 1 then
        begin
          LogCArea2Text := PathArea20+'QUICK.TXT';
          if DialogsGetDialogs11('Erase old message', 0, 0) <> 0 then
          begin
            Assign(Dispatch31, LogCArea2Text);                        { Associate the file with its DOS name. }
            Erase(Dispatch31);
            KeysArea22 := IOResult;
          end;
          if ReportDialogsEditor(LogCArea2Text) <> 0 then
          begin
            FileSendUpdateFileSend14(LogCArea2Text, PFields(PbFiArea8View[SendArea])^.v, Temp49, Value29);
          end;
        end
        else if FileArea100 = 2 then
        begin
          ChangeClosRes9(2);
          if LogCArea2 <> 0 then
          begin
            FileSendUpdateFileSend14(LogCArea2Text, PFields(PbFiArea8View[SendArea])^.v, Temp49, Value29);
          end;
        end;
      end;
    end;
    SendArea := 65535;
  end;
end;

{$F+}
procedure FileSendUpdateConvert;
begin
  ChangeClosRes9(2);
  if LogCArea2 <> 0 then
  begin
    if GetFileWrit(LogCArea2Text) <> 0 then
    begin
      DownArea21Word := DialogsGetDialogs12('Convert fax file to which format', 'PCX', 'DCX (extended PCX)', 0, 1);
      if DownArea21Word <> 0 then
      begin
        ClosArea72Flag := DownArea21Word = 2;
        ImpoArea := DialogsGetDialogs11('Reduce width with 50% ?', 0, 0);
        FileWritWriteError(ClosArea72, ImpoArea, LogCArea2Text, '', 0);
      end;
    end
    else
    begin
      FileWritGetFileWrit3(LogCArea2Text, 1, DownArea23, 0);
    end;
  end;
end;

{$F+}
procedure FileSendUpdateError;
var
  Value: Byte;
begin
  ChangeClosRes9(2);
  if LogCArea2 <> 0 then
  begin
    Value := 0;
    if GetFileWrit(LogCArea2Text) = 0 then
    begin
      if FileWritGetFileWrit3(LogCArea2Text, 0, DownArea23, 0) = 0 then
      begin
        TermKeysUpdateTermKeys8('Error converting', 1);
        Exit;
      end;
      LogCArea2Text := DownArea23Text;
      Value := 1;
    end;
    FileSendUpdateFileSend13(LogCArea2Text);
    if Value <> 0 then
    begin
      SetClosRe10(LogCArea2Text);
    end;
  end;
end;

{$F+}
function FileSendWriteWrite(Arg2: Word; Arg: Word): Byte;
var
  Temp: Byte;
begin
  FileSendWriteWrite := 0;
  if Arg2 mod 10 = 0 then
  begin
    for Temp := 1 to 25 do
    begin
      {$I+}Write(#8);
    end;
    Write(WritArea42: 3, ',   Raster line: ', Arg2: 5);               { Send the next part of the output. }
  end;
  if KeyReady <> 0 then
  begin
    LastKey := GetDosUti27;
  end;
  if LastKey = 27 then
  begin
    FileSendWriteWrite := 1;
  end;
end;

{$F+}
function FileSendGetFileSend6(Arg2: Word; Arg: Word): Byte;
var
  Temp: TByteArray1;
begin
  FileSendGetFileSend6 := 0;
  WritArea42 := Arg2;
  WritArea43 := Arg;
  if KeyReady <> 0 then
  begin
    LastKey := GetDosUti27;                                           { Check the keyboard input. }
  end;
  if LastKey = 27 then
  begin
    FileSendGetFileSend6 := 1;
  end;
end;

{$F+}
procedure FileSendWritePrint(Arg4: TStr79; Arg2: Byte; Arg: Word);
var
  Temp60: TFile;
  Temp61: TFile;
  Num12: Word;
  Num13: Word;
  Temp62: TByteArray1024;
  Value30: Byte;
  Temp63: TStr80;
  Value31: Byte;
  Value32: Byte absolute Temp62;
  Value33: Byte absolute Arg4;
begin
  if Value33 = 0 then
  begin
    ChangeClosRes9(2);
  end;
  if (LogCArea2 <> 0) or (Value33 <> 0) then
  begin
    if Value33 = 0 then
    begin
      if DialogsGetDialogs11('Are you sure you want to print: '+StriHelpGetStriHelp5(LogCArea2Text), 0, 1) = 0 then
      begin
        Exit;
      end;
    end
    else
    begin
      LogCArea2Text := Arg4;
    end;
    Value30 := 0;
    if GetFileWrit(LogCArea2Text) = 0 then
    begin
      if (FileWritGetFileWrit2(LogCArea2Text) = 1) and (Value33 = 0) and (DialogsGetDialogs11(
  'Copy raw text file to printer ?', 0, 1) <> 0)
then
      begin
        TermKeysUpdateTermKeys7('Printing');
        Assign(Temp60, LogCArea2Text);                                { Associate the file with its DOS name. }
        Assign(Temp61, FileArea90);
        {$I-}Reset(Temp60, 1);
        Rewrite(Temp61, 1);
        repeat
          BlockRead(Temp60, Value32, 1024, Num12);
          BlockWrite(Temp61, Value32, Num12, Num13);
        until (Num12 = 0) or (Num13 <> Num12);
        Close(Temp60);
        Close(Temp61);
        KeysArea22 := IOResult;                                       { Check the file operation. }
        ColoSeleUpdateColoSele28;
        Exit;
      end;
      FileWritGetFileWrit3(LogCArea2Text, 0, DownArea23, 0);
      Value30 := 1;
      LogCArea2Text := DownArea23Text;
    end;
    if FileArea89 = 7 then
    begin
      Temp63 := FileArea91;
      Value31 := 0;
      WritArea38 := Pos('/DCX', StriHelpGetStriHelp12(Temp63));       { Locate the text in the string. }
      if WritArea38 <> 0 then
      begin
        Delete(Temp63, WritArea38, 4);
        Value31 := 1;
      end;
      FileWritWriteError(1, 0, LogCArea2Text, FileArea83+'FAXPRINT', 0);
      if PortResult = 0 then
      begin
        RunExternalProgram('', FileArea91, 0, 0, 1);
      end;
    end
    else
    begin
      WriteMemory(CentreCol - 30, 5, CentreCol + 30, 14, CostArea20, CostArea21, 3, 1, HostArea15, ' Printing ');
      LastKey := 0;                                                   { Check the keyboard input. }
      FileSendUpdateFileSend5(FileArea89);
      {$I+}WriteLn('Printer: '+PathPrinGetPrint(FileArea89));
      ClosUpdateClos4(FileArea54Value);
      if AsynPro9GetAsynPro95 = 0 then
      begin
        ClosUpdateClos10(FileArea54Value, @FileSendGetFileSend6);
        ClosUpdateClos8(FileArea54Value, @FileSendWriteWrite);
        if FileArea89 > 2 then
        begin
          ClosUpdateClos13(FileArea54Value, FileArea);
        end;
        ClosUpdateClos11(FileArea54Value, FileArea92);
        ClosUpdateClos12(FileArea54Value, FileArea95);
        ClosUpdateClos14(FileArea54Value, FileArea93);
        WriteLn;
        WriteLn('ESC to abort');                                      { Finish the output line. }
        Write('Printing - Page:                          ');
        ClosUpdateClos33(FileArea54, FileArea55, FileArea90, LogCArea2Text);
        WriteLn;
        case AsynPro9GetAsynPro95 of
          0:
            begin
              WriteLn(LogCArea2Text, ' printed successfully');
              SetFileSend(LogCArea2Text, 'AP$');
            end;
          2926:
            begin
              WriteLn('Print canceled');                              { Finish the output line. }
            end;
        else
          WriteLn('Error: ', GetAsynPro9(AsynPro9GetAsynPro95), '.');
        end;
        ClosUpdateClos5(FileArea54Value);
        if Value30 <> 0 then
        begin
          SetClosRe10(LogCArea2Text);
        end;
      end;
      if Arg2 <> 0 then
      begin
        WriteLn('Press any key');                                     { Finish the output line. }
        GetDosUti27;
      end;
      ColoSeleUpdateColoSele28;
    end;
  end;
end;

{$F+}
procedure FileSendWriteFile;
var
  Temp64: TStr61;
  Dispatch30: TStr61;
  Value34: Byte;
  Temp65: TStr8;
  Temp66: TStr60 absolute Temp64;
  Temp67: TStr60 absolute Dispatch30;
begin
  if TermKeysGetTermKeys2(8) <> 0 then
  begin
    GetMem(ErroArea2Ptr, 188);                                        { Allocate the work area. }
    FillChar(PByte(ErroArea2Ptr)^, 188, 0);
    PFields4(ErroArea2Ptr)^.v := 48;
    Temp65 := PbFiArea2;
    if (ClosArea65 <> 0) and (Temp65<>FileArea88) then
    begin
      ClearSave(0);
    end;
    PbFiArea2 := FileArea88;
    Temp66 := SetuArea83Text;
    SetuArea83View := FExpand(FileArea84);
    Temp67 := ClosArea127Text;
    ShellDirectory := FExpand(FileArea83);
    Value34 := ClosArea126;
    ClosArea126 := 0;
    WriteMemory(1, 1, ScreenCols, ScreenRows, CostArea20, CostArea21, 0, 0, HostArea15, '');
    InfoTextUpdateInfoText8(0);
    DosUti20UpdateDosUti202;
    if PathArea4 = 0 then
    begin
      PathPrinWriteError;
    end;
    WriteMemory(4, 6, 30, 19, CostArea20, CostArea21, 3, 1, HostArea15, ' Fax manager ');
    TermKeysUpdateTermKeys16(2, 1, 'R', 'Receive faxes');
    TermKeysUpdateTermKeys16(2, 2, 'I', 'Force receive');
    TermKeysUpdateTermKeys16(2, 3, 'S', 'Send fax');
    TermKeysUpdateTermKeys16(2, 4, 'M', 'Multi fax');
    TermKeysUpdateTermKeys16(2, 5, 'C', 'Convert');
    TermKeysUpdateTermKeys16(2, 6, 'V', 'View faxes');
    TermKeysUpdateTermKeys16(2, 7, 'P', 'Print files');
    TermKeysUpdateTermKeys16(2, 8, 'F', 'File manager');
    TermKeysUpdateTermKeys16(2, 9, 'X', 'Fax phonebook');
    TermKeysUpdateTermKeys16(2, 10, 'L', 'View logfile');
    TermKeysUpdateTermKeys16(2, 11, 'E', 'Encryption menu');
    TermKeysUpdateTermKeys16(2, 12, 'O', 'Fax configuration');
    repeat
      LineArea := 'Start the fax receive server';
      LineArea2 := 'Pick up phone and answer call manually';
      LineArea3 := 'Send a quick note or select a file to send';
      LineArea4 := 'Send same fax to several fax numbers';
      LineArea5 := 'Convert textfiles,APF,PCX,DCX,TIFF';
      LineArea6 := 'View a fax file or how a fax file will look';
      LineArea7 := 'Print (and convert if needed) any file';
      LineArea8 := 'Start the filemanager (Alt-F)';
      LineArea9 := 'Edit the fax phonebook';
      LineArea10 := 'Call the external lister and view the logfile';
      LineArea11 := 'Encrypt/decrypt faxes';
      LineArea12 := 'Setup the fax manager';
      LogCArea2Text := 'RISMCVPFXLEO';
      for WritArea38Index := 1 to 12 do
      begin
        ModeArea26View[WritArea38] := LogCArea2View[WritArea38];
      end;
      DosUti26UpdateDosUti2611('FAXMANAG.HLP', '');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      ModeArea40Count := 19136801;
      ModeArea4 := 1;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 12, FileArea99, CostArea23, 1, 25, 1);
      if LastKey = 292 then
      begin
        TermKeysUpdateDirectory(FileArea83, SwapMode);
      end
      else if LastKey = 289 then
      begin
        FileArea99 := 8;
        LastKey := 13;
      end;
      if LastKey = 13 then                                            { Check the keyboard input. }
      begin
        ColoSeleUpdateColoSele30;
        case FileArea99 of
          1:
            begin
              FileSendUpdateFileSend12;
            end;
          2:
            begin
              ConnStarUpdateConnStar2(PathArea3, 0);
              if (WritArea15<>0) and (ReceAnswGetMemory(1) <> 0) then
              begin
                WriteMemory(CentreCol - 30, 4, CentreCol + 30, 12, InfoArea7, InfoArea8, 3, 1, ScrArea30,
  ' Forced Receive ');
                WriteLn(' Waiting for connection, ESC to abort');     { Finish the output line. }
                ReceAnswWriteReceive(1, 0);
                WritReseClearWritRese;
                UpdateDosUti28(100);
                WritReseUpdateDial(ModeArea63, 0);
                DosUti28ReadTimeDosUti28(6);
                while (GetFileClos(1) = 0) and (DosUti28GetDosUti28(6)<45) and (LastKey <> 27) do
                begin
                  if KeyReady <> 0 then
                  begin
                    LastKey := GetDosUti27;                           { Check the keyboard input. }
                  end;
                  if GetWritRese(FidoArea4) <> 0 then
                  begin
                    if FidoArea4 = 10 then
                    begin
                      Write(#10' ');
                    end
                    else
                    begin
                      Write(Chr(FidoArea4));                          { Send the next part of the output. }
                    end;
                  end;
                end;
                ColoSeleUpdateColoSele28;
                if GetFileClos(1) <> 0 then
                begin
                  ReceAnswUpdateReceAnsw;
                end;
                ReceAnswUpdateReceAnsw2(1);
                DialogsUpdateCarrier2(1);
              end;
            end;
          3:
            begin
              FileSendSetFile;
            end;
          4:
            begin
              OpenFile;
            end;
          5:
            begin
              FileSendUpdateConvert;
            end;
          6:
            begin
              FileSendUpdateError;
            end;
          7:
            begin
              FileSendWritePrint('', 1, 0);
            end;
          8:
            begin
              ChangeClosRes9(1);
            end;
          9:
            begin
              EntrUserUpdateEntrUser15(65534);
            end;
          10:
            begin
              ReportDialogsList(WritArea108, 1);
            end;
          11:
            begin
              ClosFileUpdateFile;
            end;
          12:
            begin
              PathPrinUpdatePathPrin2;
            end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
        ColoSeleUpdateColoSele31;
      end;
    until (LastKey = 27) or (FileArea47 <> 0);
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele28;
    if ClosArea65 <> 0 then
    begin
      ClearSave(0);
    end;
    PbFiArea2 := Temp65;
    ClosArea126 := Value34;
    SetuArea83View := Temp64;
    ShellDirectory := Dispatch30;
    FreeMem(ErroArea2Ptr, 188);                                       { Return the work area to the heap. }
    ConnStarUpdateConnStar2(PbSeArea21Value, 0);
    DialogsUpdateCarrier3(ModeArea53, ModeArea67, 0);
  end;
end;

{$F+}
procedure FileSendClearConvert(Arg: String);
var
  Value35: Byte;
  Temp68: TByteArray1;
begin
  FileArea9 := Word(AsynPro7GetAsynPro7(PathArea16));
  if StriMessGetStriMess29(Arg, 2)='/RECEIVE' then
  begin
    GetMem(ErroArea2Ptr, 188);                                        { Allocate the work area. }
    FillChar(PByte(ErroArea2Ptr)^, 188, 0);
    PFields4(ErroArea2Ptr)^.v := 48;
    FileSendUpdateFileSend12;
    FreeMem(ErroArea2Ptr, 188);
    ErroArea2Ptr := nil;
  end
  else if StriMessGetStriMess29(Arg, 1)='/PRINT' then
  begin
    FileSendWritePrint(StriMessGetStriMess29(Arg, 2), 0, 0);
  end
  else if StriMessGetStriMess29(Arg, 1)='/CONVERT' then
  begin
    LogCArea2Text := StriMessGetStriMess29(Arg, 2);
    if StriMessGetStriMess15([58, 92], LogCArea2Text) = 0 then
    begin
      LogCArea2Text := StriMessGetStriMess23(ClosArea64)+LogCArea2Text;
    end;
    if GetFileWrit(LogCArea2Text) = 0 then
    begin
      if FileWritGetFileWrit3(LogCArea2Text, 0, LogCArea2, 0) = 0 then
      begin
      end;
    end
    else
    begin
      ClosArea72Flag := Pos('/DCX', Arg) <> 0;                        { Locate the text in the string. }
      ImpoAreaFlag := Pos('/HALF', Arg) <> 0;
      FileWritWriteError(ClosArea72, ImpoArea, LogCArea2Text, '', 0);
    end;
    ColoSeleUpdateColoSele29;
    ColoSeleUpdateColoSele21;
    ColoSeleUpdateColoSele2;
    {$I-}ChDir(ClosArea64);
    KeysArea22 := IOResult;
    FileArea47 := 1;
  end
  else if StriMessGetStriMess29(Arg, 2)='/MULTI' then
  begin
    GetMem(ErroArea2Ptr, 188);                                        { Allocate the work area. }
    FillChar(PByte(ErroArea2Ptr)^, 188, 0);
    PFields4(ErroArea2Ptr)^.v := 48;
    ClosArea134 := Copy(StriMessGetStriMess29(Arg, 3), 1, 12);
    ClosArea133 := Copy(StriMessGetStriMess29(Arg, 4), 1, 12);
    if Pos('/RESET', Arg) <> 0 then
    begin
      ClosRes5CloseClose2(ClosArea133);
    end;
    if SetuArea7 = 139 then
    begin
      DialogsUpdateMenu;
    end
    else
    begin
      ClosRes5CloseClose;
    end;
    FreeMem(ErroArea2Ptr, 188);                                       { Return the work area to the heap. }
    ErroArea2Ptr := nil;
  end
  else if StriMessGetStriMess29(Arg, 2)='/SEND' then
  begin
    GetMem(ErroArea2Ptr, 188);
    FillChar(PByte(ErroArea2Ptr)^, 188, 0);
    PFields4(ErroArea2Ptr)^.v := 48;
    if PbSeArea368 <> 0 then
    begin
      SetSize;
      if ClosArea65 <> 0 then
      begin
        PbFiArea2 := FileArea88;
        SendArea := 0;
      end;
    end;
    Value35 := 0;
    LogCArea2Text := StriMessGetStriMess29(Arg, 3);
    if GetFileWrit(LogCArea2Text) = 0 then
    begin
      if FileWritGetFileWrit3(LogCArea2Text, 0, LogCArea2, 1) = 0 then
      begin
        FileArea47 := 6;
        FreeMem(ErroArea2Ptr, 188);                                   { Return the work area to the heap. }
        Exit;
      end;
      Value35 := 1;
    end;
    FileArea47 := ErroStatGetErroStat2(LogCArea2Text, PathArea15, StriMessGetStriMess29(Arg, 4), FileArea96,
  StriMessGetStriMess13(StriMessGetStriMess29(Arg, 5), [95], 32), StriMessGetStriMess13(
StriMessGetStriMess29(Arg, 6), [95], 32), FileArea86, FileArea81);
    if Value35 <> 0 then
    begin
      SetClosRe10(LogCArea2Text);
    end;
    FreeMem(ErroArea2Ptr, 188);                                       { Return the work area to the heap. }
    ErroArea2Ptr := nil;
  end
  else if StriMessGetStriMess29(Arg, 1)='/FAX' then
  begin
    FileSendWriteFile;
  end
  else
  begin
    FileArea47 := 6;
  end;
  LastKey := 65535;                                                   { Check the keyboard input. }
end;

end.
