{ Object methods. }
{$G+,A+}
unit ObjeTyp3;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, Dialogs, DosUti29, AsynPro9, FileText, PbFiles, TermKeys, ObjeTyp4,
  ArchHan2, ObjeTyp5, FileSend, EntrUser, DownUplo, FileTran, AsynPro6, DosUti24, AsynPro7, DosUti26, ColoSele, TermMain,
  DownAsci, WritRese, SoundQ, DosUti27, TimeSlic, MousAsse, StriMess, StriHelp, OpCrt;
type TObjeTyp3Object=object F: array[1..943] of Byte;
  constructor InitObjeTyp3;
  destructor DoneObjeTyp3;
end; PObjeTyp3Object=^TObjeTyp3Object;
type
  TFields = record x: array[1..635] of Byte; v: Longint end;
  PFields = ^TFields;
  TFields2 = record x: array[1..639] of Byte; v: Longint end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..647] of Byte; v: Longint end;
  PFields3 = ^TFields3;
  TFields4 = record x: array[1..643] of Byte; v: Longint end;
  PFields4 = ^TFields4;
  TFields5 = record x: array[1..631] of Byte; v: Pointer end;
  PFields5 = ^TFields5;
  TFields6 = record x: array[1..625] of Byte; v: Longint end;
  PFields6 = ^TFields6;
  TFields7 = record x: array[1..621] of Byte; v: Pointer end;
  PFields7 = ^TFields7;
  TFields8 = record x: array[1..612] of Byte; v: Byte end;
  PFields8 = ^TFields8;
  TFields9 = record x: array[1..613] of Byte; v: Pointer end;
  PFields9 = ^TFields9;
  TFields10 = record x: array[1..617] of Byte; v: Word end;
  PFields10 = ^TFields10;
  TFields11 = record x: array[1..613] of Byte; v: Longint end;
  PFields11 = ^TFields11;
  TFields12 = record x: array[1..643] of Byte; v: PObjeTyp5Object end;
  PFields12 = ^TFields12;
  TFields13 = record x: array[1..647] of Byte; v: PArchHan2Object end;
  PFields13 = ^TFields13;
  TFields14 = record x: array[1..639] of Byte; v: PObjeTyp5Object end;
  PFields14 = ^TFields14;
  TFields15 = record x: array[1..635] of Byte; v: PObjeTyp5Object end;
  PFields15 = ^TFields15;
  TItems = array[484..65483] of Byte;
  TFields16 = record x: array[1..619] of Byte; v: Word end;
  PFields16 = ^TItems;
  TItems2 = array[0..64999] of Byte;
  PByte = ^Byte;
  TItem = record v: Byte; x: array[1..262] of Byte end;
  TItems3 = array[0..246] of TItem;
  TFields17 = record x: array[1..30] of Byte; v: String end;
  TFields18 = record x: array[1..26] of Byte; v: Longint end;
  TFields19 = record x: array[1..635] of Byte; v: Pointer end;
  TFields20 = record x: array[1..651] of Byte; v: Pointer end;
  TFields21 = record x: array[1..643] of Byte; v: Pointer end;
  TFields22 = record x: array[1..655] of Byte; v: String end;
  TItem2 = record v: Byte; x: array[1..256] of Byte end;
  TItems4 = array[0..251] of TItem2;
  TItem3 = record v: Text; x: array[1..1] of Byte end;
  TItems5 = array[0..251] of TItem3;
  TItem4 = record v: Byte; x: array[1..128] of Byte end;
  TItems6 = array[0..502] of TItem4;
  TItem5 = record v: TFile; x: array[1..1] of Byte end;
  TItems7 = array[0..502] of TItem5;
  TItems8 = array[0..8011] of TByteArray8;
  TFields23 = record x: array[1..903] of Byte; v: TItems8 end;
  TItems9 = array[0..801] of TStr80;
  TFields24 = record x: array[1..639] of Byte; v: Pointer end;
  TFields25 = record x: array[1..647] of Byte; v: Pointer end;
  TView = record case Byte of 0: (FieldValue: Byte);
    1: (Filler: array[1..23] of Byte; FieldCount: Longint);
    2: (Filler2: array[1..27] of Byte; FieldValue2: Byte);
    3: (Filler3: array[1..28] of Byte; FieldValue3: Byte);
    4: (Filler4: array[1..29] of Byte; FieldValue4: Byte);
    5: (Filler5: array[1..30] of Byte; FieldValue5: Byte);
    6: (Filler6: array[1..31] of Byte; FieldWord: Word);
    7: (Filler7: array[1..33] of Byte; FieldWord2: Word);
    8: (Filler8: array[1..35] of Byte; FieldValue6: Byte);
    9: (Filler9: array[1..36] of Byte; FieldValue7: Byte);
    10: (Filler10: array[1..37] of Byte; FieldValue8: Byte);
    11: (Filler11: array[1..38] of Byte; FieldValue9: Byte);
    12: (Filler12: array[1..39] of Byte; FieldValue10: Byte);
    13: (Filler13: array[1..42] of Byte; FieldValue11: Byte);
    14: (Filler14: array[1..43] of Byte; FieldValue12: Byte);
    15: (Filler15: array[1..44] of Byte; FieldValue13: Byte);
    16: (Filler16: array[1..55] of Byte; FieldValue14: Byte) end;
  TItems10 = array[0..1159] of TView;
  TItem6 = record v: Byte; x: array[1..7] of Byte end;
  TItems11 = array[0..8011] of TItem6;
  TFields26 = record x: array[1..903] of Byte; v: TItems11 end;
  TItem7 = record v: Byte; x: array[1..38] of Byte end;
  TItems12 = array[0..1665] of TItem7;
  TItems13 = array[0..1665] of TStr38;
  TFields27 = record x: array[1..1] of Byte; v: Byte end;
  TFields28 = record x: array[1..16] of Byte; v: Word end;
  TFields29 = record x: array[1..14] of Byte; v: Word end;
  TFields30 = record x: array[1..12] of Byte; v: Word end;
  TFields31 = record x: array[1..10] of Byte; v: Word end;
  TFields32 = record x: array[1..6] of Byte; v: Word end;
  TFields33 = record x: array[1..4] of Byte; v: Word end;
  TFields34 = record x: array[1..2] of Byte; v: Word end;
  TFields35 = record x: array[1..3] of Byte; v: Byte end;
  TFields36 = record x: array[1..2] of Byte; v: Byte end;
  TFields37 = record x: array[1..5] of Byte; v: Byte end;
  TFields38 = record x: array[1..4] of Byte; v: Byte end;
  TFields39 = record x: array[1..7] of Byte; v: Byte end;
  TFields40 = record x: array[1..6] of Byte; v: Byte end;
  TFields41 = record x: array[1..18] of Byte; v: Word end;
  TFields42 = record x: array[1..128] of Byte; v: Byte end;
  TFields43 = record x: array[1..651] of Byte; v: Longint end;
  TFields44 = record x: array[1..482] of Byte; v: Word end;
  TFields45 = record x: array[1..651] of Byte; v: PObjeTyp4Object end;
var
  ClosArea51Ptr: Pointer absolute ClosArea51;
  DownAreaValue: Byte absolute DownArea;
  DosStatus: Word absolute DosError;                              { DOS result code }
  DownAreaPtr: Pointer absolute DownArea;
  WritArea15Ptr: Pointer absolute WritArea15;
  ClosArea51Count: Longint absolute ClosArea51;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  AllCharsView: TSet32 absolute AllChars;
  ObjeArea9View: TByteArray43 absolute ObjeArea9;
  ObjeArea10Text: String absolute ObjeArea10;
  WritArea47Value: Byte absolute WritArea47;
  WritArea53Value: Byte absolute WritArea53;
  ParityOptionsValue: Byte absolute ParityOptions;
  ObjeArea14Value: Byte absolute ObjeArea14;
  ObjeArea15Value: Byte absolute ObjeArea15;
  ObjeArea17Value: Byte absolute ObjeArea17;
  ObjeArea16Value: Byte absolute ObjeArea16;
  ProtArea11View: TItems3 absolute ProtArea11;
  ObjeArea7View: TItems4 absolute ObjeArea7;
  ObjeArea8View: TItems5 absolute ObjeArea8;
  ObjeArea8View2: TItems4 absolute ObjeArea8;
  ObjeArea11View: TItems6 absolute ObjeArea11;
  ObjeArea12View: TItems7 absolute ObjeArea12;
  ModeArea15View: TItems9 absolute ModeArea15;
  CfgArea5View: TItems10 absolute CfgArea5;
  DownArea48View: TItems12 absolute DownArea48;
  DownArea47View: TItems13 absolute DownArea47;
function ReadObjeTyp3(var Arg): Byte;
function ObjeTyp3ReadObjeTyp3(var Arg): Word;
function ObjeTyp3ReadObjeTyp32(var Arg): Word;
procedure ObjeTyp3ReadObjeTyp33(var Arg2; Arg3: Byte; var Arg);
procedure SeekObjeTyp3(Arg3: Longint; var Arg);
function GetObjeTyp3(var Arg): Longint;
function ObjeTyp3GetObjeTyp3(Arg: Real): String;
function ObjeTyp3GetObjeTyp33(Arg3: Longint; var Arg): Word;
function ObjeTyp3ReadReset(Arg4: TStr79; Arg3: String; var Arg): Word;
function ObjeTyp3GetObjeTyp34(Arg3: TStr79; Arg: String): Longint;
implementation

{$F+}
constructor TObjeTyp3Object.InitObjeTyp3;
begin
  PFields(@Self)^.v := Longint(New(PObjeTyp5Object, InitObjeTyp5));
  PFields2(@Self)^.v := Longint(New(PObjeTyp5Object, InitObjeTyp5));
  PFields3(@Self)^.v := Longint(New(PArchHan2Object, InitArchHan2));
  PFields4(@Self)^.v := Longint(New(PObjeTyp5Object, InitObjeTyp5));
  GetMem(PFields5(@Self)^.v, 2048);                                   { Allocate the work area. }
  PFields6(@Self)^.v := 484;
  PFields7(@Self)^.v := nil;
  PFields8(@Self)^.v := 0;
  PFields9(@Self)^.v := nil;
  PFields10(@Self)^.v := 0;
  ObjeArea4 := 0;
end;

{$F+}
destructor TObjeTyp3Object.DoneObjeTyp3;
begin
  if PFields11(@Self)^.v<>0 then
  begin
    FreeMem(PFields9(@Self)^.v, PFields10(@Self)^.v);                 { Return the work area to the heap. }
  end;
  FreeMem(PFields5(@Self)^.v, 2048);
  Dispose(PFields12(@Self)^.v, DoneObjeTyp5);
  Dispose(PFields13(@Self)^.v, DoneArchHan2);
  Dispose(PFields14(@Self)^.v, DoneObjeTyp5);
  Dispose(PFields15(@Self)^.v, DoneObjeTyp5);
end;

{$F+}
function ReadObjeTyp3(var Arg): Byte;
var
  Value: Byte;
begin
  if TFields8(Arg).v <> 0 then
  begin
    ReadObjeTyp3 := PFields16(TFields9(Arg).v)^[TFields16(Arg).v];
    Inc(TFields16(Arg).v);
  end
  else
  begin
    BlockRead(TFile(Arg), Value, 1);                                  { Read the next block. }
    if IOResult = 0 then
    begin
    end;
    ReadObjeTyp3 := Value;
  end;
end;

{$F+}
function ObjeTyp3ReadObjeTyp3(var Arg): Word;
var
  Num: Word;
  Value2: Byte absolute Num;
begin
  if TFields8(Arg).v <> 0 then
  begin
    { Copy the data to the destination. }
    Move(PFields16(TFields9(Arg).v)^[TFields16(Arg).v], Value2, 2);
    ObjeTyp3ReadObjeTyp3 := Num;
    Inc(TFields16(Arg).v, 2);
  end
  else
  begin
    BlockRead(TFile(Arg), Value2, 2);
    if IOResult = 0 then
    begin
    end;
    ObjeTyp3ReadObjeTyp3 := Num;
  end;
end;

{$F+}
function ObjeTyp3ReadObjeTyp32(var Arg): Word;
var
  Temp: TByteArray4;
  Value3: Byte absolute Temp;
  Num2: Word absolute Temp;
begin
  if TFields8(Arg).v <> 0 then
  begin
    { Copy the data to the destination. }
    Move(PFields16(TFields9(Arg).v)^[TFields16(Arg).v], Value3, 4);
    ObjeTyp3ReadObjeTyp32 := Num2;
    Inc(TFields16(Arg).v, 4);
  end
  else
  begin
    BlockRead(TFile(Arg), Value3, 4);
    if IOResult = 0 then
    begin
    end;
    ObjeTyp3ReadObjeTyp32 := Num2;
  end;
end;

{$F+}
procedure ObjeTyp3ReadObjeTyp33(var Arg2; Arg3: Byte; var Arg);
begin
  if TFields8(Arg).v <> 0 then
  begin
    { Copy the data to the destination. }
    Move(PFields16(TFields9(Arg).v)^[TFields16(Arg).v], Byte(Arg2), Arg3);
    Inc(TFields16(Arg).v, Arg3);
  end
  else
  begin
    BlockRead(TFile(Arg), Byte(Arg2), Arg3);
    if IOResult = 0 then
    begin
    end;
  end;
end;

{$F+}
procedure SeekObjeTyp3(Arg3: Longint; var Arg);
var
  Num3: Word absolute Arg3;
begin
  if TFields8(Arg).v <> 0 then
  begin
    TFields16(Arg).v := Num3;
  end
  else
  begin
    {$I+}Seek(TFile(Arg), Arg3);
  end;
end;

{$F+}
function GetObjeTyp3(var Arg): Longint;
begin
  if TFields8(Arg).v <> 0 then
  begin
    GetObjeTyp3 := TFields16(Arg).v;
  end
  else
  begin
    GetObjeTyp3 := FilePos(TFile(Arg));                               { Read the current record number. }
  end;
end;

{$F+}
function ObjeTyp3GetObjeTyp3(Arg: Real): String;
var
  Dispatch7: TStr31;
  Temp2: TStr30 absolute Dispatch7;
  Value4: Byte absolute Dispatch7;
  Temp3: TItems2 absolute Dispatch7;
begin
  Str(Arg: 0: 20, Temp2);                                             { Convert the number to text. }
  while Temp3[Value4] = 48 do
  begin
    Value4 := Value4 - 1;
  end;
  if Temp3[Value4] = 46 then
  begin
    Value4 := Value4 - 1;
  end;
  ObjeTyp3GetObjeTyp3 := Dispatch7;
end;

{$F+}
function ObjeTyp3GetObjeTyp33(Arg3: Longint; var Arg): Word;
var
  Num: Word;
  Addr: Pointer;
  Num4: Word;
  Num5: Word;
  Value5: Byte;
  Dispatch3: TByteArray3;
  Dispatch4: Longint;
  Dispatch5: Longint;
  Dispatch6: Longint;
  Dispatch7: Longint;
  Dispatch8: Longint;
  Num6: Word;
  Temp4: TByteArray258;
  TextBuf: String;
  TextBuf2: String;
  Value6: Byte;
  Value7: Byte;
  Value8: Byte;
  Value9: Byte;
  Value10: Byte;
  Value11: Byte;
  Value12: Byte;
  Temp5: TByteArray7;
  Temp6: Real;
  Temp7: Word;
  Num7: Word;
  Temp8: TByteArray28;
  Temp9: TFile;
  Idx: Integer;
  Idx2: Integer;
  Value13: Byte;
  Total: Longint absolute Addr;
  Num8: Word absolute Dispatch3;
  Value14: Byte absolute Temp4;
  Value15: Byte absolute Dispatch3;
  Temp10: TFields27 absolute Temp4;
  TextBuf3: String absolute Temp4;
  Value16: Byte absolute Dispatch4;
  Temp11: Real absolute Temp5;
  Num9: Word absolute Idx;
  Num10: Word absolute Idx2;
  Value17: Byte absolute Dispatch8;
  Value4: Byte absolute Dispatch7;
  Value18: Byte absolute Temp7;
  Value19: Byte absolute Temp8;
  Temp12: TFields28 absolute Temp8;
  Temp13: TFields29 absolute Temp8;
  Temp14: TFields30 absolute Temp8;
  Temp15: TFields31 absolute Temp8;
  Temp16: TFields32 absolute Temp8;
  Temp17: TFields33 absolute Temp8;
  Temp18: TFields34 absolute Temp8;
  Num11: Word absolute Temp8;
  Temp19: TByteArray20 absolute Temp8;
  Temp20: TFields27 absolute Temp8;
  Temp21: TFields35 absolute Temp8;
  Temp22: TFields36 absolute Temp8;
  Temp23: TFields37 absolute Temp8;
  Temp24: TFields38 absolute Temp8;
  Temp25: TFields39 absolute Temp8;
  Temp26: TFields40 absolute Temp8;
  Temp27: TFields41 absolute Temp8;
  Num12: Word absolute Dispatch7;
  Temp28: TItems2 absolute Temp4;
  Temp29: PArchHan2Object absolute Addr;
  Addr2: Pointer absolute Dispatch4;
  {$F+}
  procedure UpdateObjeTyp3;
  var
    Temp30: TByteArray8;
    Total2: Longint;
    Value20: Byte absolute Temp30;
  begin
    AsynPro7UpdateAsynPro7(Value20, 600);
    Total2 := StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)) * 10;
    while AsynPro7GetAsynPro75(Temp30)<Total2 do
    begin
      TimeSlicUpdateTimeSlic;
    end;
  end;

  {$F+}
  procedure ObjeTyp3UpdateObjeTyp3(InnerArg: Word; InnerArg2: Word; InnerArg3: Word; InnerArg4: Word; InnerArg5: Word;
  InnerArg6: Word; InnerArg7: Word; InnerArg8: Word; InnerArg9: Word; InnerArg10: String);
  var
    Value21: Byte absolute InnerArg;
    Value22: Byte absolute InnerArg2;
    Value23: Byte absolute InnerArg3;
    Value24: Byte absolute InnerArg4;
    Value25: Byte absolute InnerArg7;
    Value26: Byte absolute InnerArg8;
    Value27: Byte absolute InnerArg5;
    Value28: Byte absolute InnerArg6;
    Value29: Byte absolute InnerArg9;
  begin
    WriteMemory(Value21, Value22, Value23, Value24, Value25, Value26, Value27, Value28, Value29, InnerArg10);
  end;

  {$F+}
  function ObjeTyp3GetObjeTyp32: Byte;
  var
    Temp31: TByteArray1;
  begin
    if TFields8(Arg).v = 0 then
    begin
      ObjeTyp3GetObjeTyp32 := Byte(Eof(TFile(Arg)));                  { Check for the end of the file. }
    end
    else
    begin
      ObjeTyp3GetObjeTyp32 := Ord(TFields16(Arg).v >= TFields10(Arg).v);
    end;
  end;

  {$F+}
  procedure ObjeTyp3SetWrite;
  var
    Temp32: TByteArray44;
    Temp33: TByteArray43 absolute Temp32;
    Temp34: TFields17 absolute Temp32;
    Temp35: TFields18 absolute Temp32;
  begin
    PortResult := 9917;
    Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
    Value14 := 0;
    if ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' then
    begin
      TextBuf3 := GetArchHan2(PByte(Addr)^);
    end;
    if Value14 <> 0 then
    begin
      FileArea11 := 5000;
      ClearAsynPro6(ClosArea51Ptr, DownAreaValue, FileArea11);
      Value7 := 1;
      Addr2 := nil;
      while Length(StriMessGetStriMess29(TextBuf3, Value7)) <> 0 do
      begin
        TextBuf := StriMessGetStriMess29(TextBuf3, Value7);
        FindFirst(TextBuf, 32, SearchRec(Temp33));                    { Start the directory search. }
        while DosStatus = 0 do
        begin
          AsynPro6UpdateAsynPro67(ClosArea51Ptr, DownAreaPtr, StriHelpGetStriHelp7(TextBuf)+Temp34.v);
          Inc(Dispatch4, Temp35.v);
          FindNext(SearchRec(Temp33));
        end;
        Inc(Value7);
      end;
      if (DownArea<>0) and (Dispatch4>0) then
      begin
        PortResult := 0;
        if Value6 <= 10 then
        begin
          case Value6 of
            1:
              begin
                Value6 := 6;
              end;
            2:
              begin
                Value6 := 10;
                DosUti24UpdateDosUti249(WritArea15Ptr, 'ZAP');
              end;
            7:
              begin
                Value6 := 4;
              end;
            8:
              begin
                Value6 := 5;
              end;
            9:
              begin
                Value6 := 7;
              end;
            10:
              begin
                Value6 := 9;
              end;
            3:
              begin
                Value6 := 8;
              end;
            4:
              begin
                Value6 := 0;
              end;
            5:
              begin
                Value6 := 2;
              end;
            6:
              begin
                Value6 := 3;
              end;
          end;
          FileTranUpdateFileTran8(WritArea15, 0, Value6, 0, '');
        end
        else if ProtArea11View[Value6].v = 0 then
        begin
          PortResult := 9902;
        end
        else
        begin
          FindUpload(Value6);
        end;
      end;
      AsynPro6UpdateAsynPro66(ClosArea51Count, DownAreaValue, FileArea11);
    end;
  end;

begin
  Total := Longint(New(PArchHan2Object, InitArchHan2));
  SeekObjeTyp3(Arg3, Byte(Arg));
  ObjeTyp3GetObjeTyp33 := 0;
  Num4 := 0;
  while (ObjeTyp3GetObjeTyp32 = 0) and (Num4 = 0) and (ObjeArea4 = 0) do
  begin
    Num := ObjeTyp3ReadObjeTyp3(Byte(Arg));
    Value5 := ReadObjeTyp3(Byte(Arg));
    while (Value5 <> 0) and (Num4 = 0) do
    begin
      while (Value5 <> 0) and (Num4 = 0) do
      begin
        case Value5 of
          1:
            begin
              Num8 := ObjeTyp3ReadObjeTyp3(Byte(Arg));
              Value14 := Value15;
              ObjeTyp3ReadObjeTyp33(Temp10.v, Value15, Byte(Arg));
              UpdateObjeTyp5(TextBuf3, PByte(TFields19(Arg).v)^);
            end;
          2:
            begin
              UpdateObjeTyp5(GetObjeTyp4(ObjeTyp3ReadObjeTyp3(Byte(Arg)), PByte(TFields20(Arg).v)^), PByte(TFields19(
  Arg).v)^);
            end;
          4:
            begin
              Dispatch4 := ObjeTyp3ReadObjeTyp32(Byte(Arg));
              UpdateObjeTyp5(StriMessGetStriMess2(Dispatch4), PByte(TFields19(Arg).v)^);
            end;
          5:
            begin
              Num6 := ObjeTyp3ReadObjeTyp3(Byte(Arg));
              UpdateObjeTyp5(StriMessGetStriMess2(Num6), PByte(TFields19(Arg).v)^);
            end;
          6:
            begin
              Dispatch4 := ObjeTyp3ReadObjeTyp32(Byte(Arg));
              Value14 := 4;
              Move(Value16, Temp10.v, 4);                             { Copy the data to the destination. }
              UpdateObjeTyp5(TextBuf3, PByte(TFields21(Arg).v)^);
            end;
          3:
            begin
              Num5 := ObjeTyp3ReadObjeTyp3(Byte(Arg));
              if Num5 = 20002 then
              begin
                TextBuf := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                TextBuf2 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                Val(TextBuf, Temp11, Idx);                            { Read the number and return the error position. }
                Val(TextBuf2, Temp6, Idx2);
                if (Num9 = 0) and (Num10 = 0) then
                begin
                  UpdateObjeTyp5(ObjeTyp3GetObjeTyp3(Temp11 + Temp6), PByte(TFields19(Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5(TextBuf2+TextBuf, PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20003 then
              begin
                UpdateObjeTyp5(ObjeTyp3GetObjeTyp3(StriMessGetStriMess7(GetObjeTyp5(PByte(TFields19(Arg).v)^)) -
  StriMessGetStriMess7(GetObjeTyp5(
PByte(TFields19(Arg).v)^))), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 26004 then
              begin
                UpdateObjeTyp5(ObjeTyp3GetObjeTyp3(StriMessGetStriMess7(GetObjeTyp5(PByte(TFields19(Arg).v)^)) *
  StriMessGetStriMess7(GetObjeTyp5(
PByte(TFields19(Arg).v)^))), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20005 then
              begin
                UpdateObjeTyp5(ObjeTyp3GetObjeTyp3(StriMessGetStriMess7(GetObjeTyp5(PByte(TFields19(
  Arg).v)^))/StriMessGetStriMess7(GetObjeTyp5(PByte(
TFields19(Arg).v)^))), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20006 then
              begin
                if StriMessGetStriMess7(GetObjeTyp5(PByte(TFields19(Arg).v)^))<StriMessGetStriMess7(GetObjeTyp5(PByte(
  TFields19(
Arg).v)^)) then
                begin
                  UpdateObjeTyp5('1', PByte(TFields19(Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20007 then
              begin
                if StriMessGetStriMess7(GetObjeTyp5(PByte(TFields19(Arg).v)^))>StriMessGetStriMess7(GetObjeTyp5(PByte(
  TFields19(
Arg).v)^)) then
                begin
                  UpdateObjeTyp5('1', PByte(TFields19(Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20008 then
              begin
                if StriMessGetStriMess7(GetObjeTyp5(PByte(TFields19(Arg).v)^))=StriMessGetStriMess7(GetObjeTyp5(PByte(
  TFields19(
Arg).v)^)) then
                begin
                  UpdateObjeTyp5('1', PByte(TFields19(Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20009 then
              begin
                if StriMessGetStriMess7(GetObjeTyp5(PByte(TFields19(Arg).v)^))<>StriMessGetStriMess7(GetObjeTyp5(PByte(
  TFields19(
Arg).v)^)) then
                begin
                  UpdateObjeTyp5('1', PByte(TFields19(Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20010 then
              begin
                if StriMessGetStriMess7(GetObjeTyp5(PByte(TFields19(Arg).v)^))<=StriMessGetStriMess7(GetObjeTyp5(PByte(
  TFields19(
Arg).v)^)) then
                begin
                  UpdateObjeTyp5('1', PByte(TFields19(Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20011 then
              begin
                if StriMessGetStriMess7(GetObjeTyp5(PByte(TFields19(Arg).v)^))>=StriMessGetStriMess7(GetObjeTyp5(PByte(
  TFields19(
Arg).v)^)) then
                begin
                  UpdateObjeTyp5('1', PByte(TFields19(Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20012 then
              begin
                UpdateObjeTyp5(ObjeTyp3GetObjeTyp3(StriMessGetStriMess47(StriMessGetStriMess7(GetObjeTyp5(PByte(TFields19(
  Arg).v)^)), StriMessGetStriMess7(
GetObjeTyp5(PByte(TFields19(Arg).v)^)))), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20013 then
              begin
                UpdateObjeTyp5(ObjeTyp3GetObjeTyp3(StriMessGetStriMess46(StriMessGetStriMess7(GetObjeTyp5(PByte(TFields19(
  Arg).v)^)), StriMessGetStriMess7(
GetObjeTyp5(PByte(TFields19(Arg).v)^)))), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20014 then
              begin
                Dispatch4 := StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                Dispatch5 := StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                if Dispatch4 and Dispatch5=1 then
                begin
                  UpdateObjeTyp5('1', PByte(TFields19(Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20015 then
              begin
                Dispatch4 := StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                Dispatch5 := StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                if Dispatch4 or Dispatch5=1 then
                begin
                  UpdateObjeTyp5('1', PByte(TFields19(Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20016 then
              begin
                Dispatch4 := StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                if Dispatch4=1 then
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('1', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 25000 then
              begin
                TextBuf3 := GetObjeTyp5(PByte(TFields21(Arg).v)^);
                Move(Temp10.v, Value16, 4);                           { Copy the data to the destination. }
                Dispatch6 := GetObjeTyp3(Byte(Arg));
                Dispatch4 := Integer(ObjeTyp3GetObjeTyp33(Dispatch4, Byte(Arg)));
                SeekObjeTyp3(Dispatch6, Byte(Arg));
              end
              else if Num5 = 20100 then
              begin
                Dispatch7 := StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                Dispatch8 := StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                UpdateObjeTyp5(Chr(ColoSeleGetColoSele(Value17, Value4)), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20101 then
              begin
                Dispatch7 := StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                Dispatch8 := StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                UpdateObjeTyp5(StriMessGetStriMess2(ColoSeleGetColoSele2(Value17, Value4)), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20200 then
              begin
                Value12 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                if Value12 <> 0 then
                begin
                  Value13 := 1;
                  DosUArea19 := Value12;
                end
                else
                begin
                  Value13 := 0;
                end;
                Value11 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Value10 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Value9 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Value8 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Value7 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                { Check the keyboard input. }
                LastKey := DosUti26ClearDosUti26(Value6, Value7, Value8, Value9, Value10, Value11, Value13);
                if LastKey = 27 then
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5(StriMessGetStriMess2(Value8), PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20201 then
              begin
                TextBuf3 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                Value10 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Value9 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Value8 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Value7 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                { Check the keyboard input. }
                LastKey := DosUti26GetDosUti2611(Value6, Value7, Value9, Value10, Value8, TextBuf3, AllCharsView);
                UpdateObjeTyp5(TextBuf3, PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20300 then
              begin
                UpdateObjeTyp5(StriMessGetStriMess2(Length(GetObjeTyp5(PByte(TFields19(Arg).v)^))), PByte(TFields19(
  Arg).v)^);
              end
              else if Num5 = 20301 then
              begin
                Value7 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                TextBuf3 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                UpdateObjeTyp5(Copy(TextBuf3, Value6, Value7), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20302 then
              begin
                TextBuf3 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                TextBuf := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                UpdateObjeTyp5(StriMessGetStriMess2(Integer(Pos(TextBuf, TextBuf3))), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20303 then
              begin
                TextBuf3 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                UpdateObjeTyp5(StriHelpGetStriHelp12(TextBuf3), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20304 then
              begin
                TextBuf3 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                UpdateObjeTyp5(StriHelpGetStriHelp11(TextBuf3), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20305 then
              begin
                Value7 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                TextBuf3 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                Delete(TextBuf3, Value6, Value7);                     { Remove characters from the string. }
                UpdateObjeTyp5(TextBuf3, PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20306 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                TextBuf3 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                if Value14 = 0 then
                begin
                  TextBuf3 := ' ';
                end;
                UpdateObjeTyp5(ClearStriMess(Temp10.v, Value6), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20307 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                TextBuf3 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                UpdateObjeTyp5(StriMessGetStriMess29(TextBuf3, Value6), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20308 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                UpdateObjeTyp5(Chr(Value6), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20309 then
              begin
                TextBuf3 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                UpdateObjeTyp5(StriMessGetStriMess2(Temp10.v), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20310 then
              begin
                TextBuf3 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                UpdateObjeTyp5(StriMessGetStriMess29(TFields22(Arg).v, Word(StriMessGetStriMess5(Chr(Temp10.v)))), PByte(
  TFields19(
Arg).v)^);
              end
              else if Num5 = 20311 then
              begin
                Temp11 := StriMessGetStriMess7(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                UpdateObjeTyp5(StriMessGetStriMess2(Round(Temp11)), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20312 then
              begin
                Temp11 := StriMessGetStriMess7(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                UpdateObjeTyp5(StriMessGetStriMess2(Trunc(Temp11)), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20313 then
              begin
                Temp7 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                UpdateObjeTyp5(StriMessGetStriMess2(AsynPro9GetAsynPro92(Value6, Temp7)), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20314 then
              begin
                Dispatch4 := StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                UpdateObjeTyp5(StriMessGetStriMess2(UpdateCrc32(Value6, Dispatch4)), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20315 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                TextBuf3 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                UpdateObjeTyp5(StriMessClearStriMess(TextBuf3, Value6), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20316 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                TextBuf3 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                UpdateObjeTyp5(StriMessClearStriMess2(TextBuf3, Value6), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20500 then
              begin
                Temp7 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                if WritArea15<>0 then
                begin
                  DosUti24UpdateDosUti248(WritArea15, Temp10.v, Temp7);
                  if PortResult = 0 then
                  begin
                    UpdateObjeTyp5(Chr(Temp10.v), PByte(TFields19(Arg).v)^);
                  end;
                end;
              end
              else if Num5 = 20501 then
              begin
                Temp7 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                UpdateObjeTyp5(GetAsynPro9(Temp7), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20600 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea7View[Value6].v <> 0) then
                begin
                  {$I-}ReadLn(ObjeArea8View[Value6].v, TextBuf3);
                  DosStatus := IOResult;                              { Check the file operation. }
                  UpdateObjeTyp5(TextBuf3, PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20601 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea7View[Value6].v <> 0) then
                begin
                  {$I+}UpdateObjeTyp5(StriMessGetStriMess2(Shortint(Byte(Eof(ObjeArea8View[Value6].v)))), PByte(
TFields19(Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20602 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea7View[Value6].v <> 0) then
                begin
                  UpdateObjeTyp5(StriMessGetStriMess2(FileTextGetFileText7(ObjeArea8View2[Value6].v)), PByte(TFields19(
Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20603 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea7View[Value6].v <> 0) then
                begin
                  UpdateObjeTyp5(StriMessGetStriMess2(FileTextGetFileText6(ObjeArea8View2[Value6].v)), PByte(TFields19(
Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20604 then
              begin
                Value7 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea11View[Value6].v <> 0) then
                begin
                  Value14 := Value7;
                  {$I-}BlockRead(ObjeArea12View[Value6].v, Temp10.v, Value7, Temp7);
                  DosStatus := IOResult;                              { Check the file operation. }
                  if Value7 <> Temp7 then
                  begin
                    Value14 := Value18;
                    DosStatus := 100;
                  end;
                  UpdateObjeTyp5(TextBuf3, PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20605 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea11View[Value6].v <> 0) then
                begin
                  {$I+}UpdateObjeTyp5(StriMessGetStriMess2(Shortint(Byte(Eof(ObjeArea12View[Value6].v)))), PByte(
TFields19(Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20606 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea11View[Value6].v <> 0) then
                begin
                  UpdateObjeTyp5(StriMessGetStriMess2(FilePos(ObjeArea12View[Value6].v)), PByte(TFields19(
Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20607 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea11View[Value6].v <> 0) then
                begin
                  UpdateObjeTyp5(StriMessGetStriMess2(FileSize(ObjeArea12View[Value6].v)), PByte(TFields19(
Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20700 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                TextBuf3 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
                { Start the directory search. }
                FindFirst(TextBuf3, Value6, SearchRec(ObjeArea9View));
                if DosStatus = 0 then
                begin
                  UpdateObjeTyp5(ObjeArea10Text, PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20800 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                if AsynPro7GetAsynPro72(TFields23(Arg).v[Value6]) <> 0 then
                begin
                  UpdateObjeTyp5('1', PByte(TFields19(Arg).v)^);
                end
                else
                begin
                  UpdateObjeTyp5('0', PByte(TFields19(Arg).v)^);
                end;
              end
              else if Num5 = 20801 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                UpdateObjeTyp5(StriMessGetStriMess2(AsynPro7GetAsynPro75(TFields23(Arg).v[Value6])), PByte(TFields19(
  Arg).v)^);
              end
              else if Num5 = 21300 then
              begin
                Num7 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Temp7 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                UpdateObjeTyp5(StriMessGetStriMess2(Mem[Temp7: Num7]), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 21301 then
              begin
                FillChar(Value19, 20, 0);                             { Initialise the work area. }
                Temp12.v := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Temp13.v := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Temp14.v := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Temp15.v := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Temp16.v := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Temp17.v := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Temp18.v := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Num11 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Intr(Value6, Registers(Temp19));
                TextBuf3 := StriMessGetStriMess2(Temp20.v)+' '+StriMessGetStriMess2(Value19)+' '+StriMessGetStriMess2(
  Temp21.v)+' '+
StriMessGetStriMess2(Temp22.v)+' '+StriMessGetStriMess2(Temp23.v)+' '+StriMessGetStriMess2(Temp24.v)+' '+
  StriMessGetStriMess2(
Temp25.v)+' '+StriMessGetStriMess2(Temp26.v)+' '+StriMessGetStriMess2(Temp15.v)+' '+StriMessGetStriMess2(Temp14.v)+
' '+StriMessGetStriMess2(Temp13.v)+' '+StriMessGetStriMess2(Temp12.v)+' '+StriMessGetStriMess2(Temp27.v);
                UpdateObjeTyp5(TextBuf3, PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 21302 then
              begin
                Temp7 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                UpdateObjeTyp5(StriMessGetStriMess2(Port[Temp7]), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20350 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                UpdateObjeTyp5(DosUti29GetDosUti293(Value6), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20351 then
              begin
                Temp7 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                UpdateObjeTyp5(DosUti29GetDosUti292(Temp7), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20352 then
              begin
                Dispatch4 := StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                UpdateObjeTyp5(DosUti29GetDosUti29(Dispatch4), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20353 then
              begin
                UpdateObjeTyp5(StriMessGetStriMess2(UppercaseDosUti29(GetObjeTyp5(PByte(TFields19(Arg).v)^))), PByte(
  TFields19(
Arg).v)^);
              end
              else if Num5 = 20354 then
              begin
                Value6 := Word(StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^)));
                Dispatch4 := StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                UpdateObjeTyp5(DosUti29GetDosUti294(Dispatch4, Value6), PByte(TFields19(Arg).v)^);
              end
              else if Num5 = 20355 then
              begin
                UpdateObjeTyp5(StriMessGetStriMess2(DosUti29GetDosUti295(GetObjeTyp5(PByte(TFields19(Arg).v)^))), PByte(
  TFields19(
Arg).v)^);
              end
              else if Num5 = 21500 then
              begin
                Dispatch7 := StriMessGetStriMess5(GetObjeTyp5(PByte(TFields19(Arg).v)^));
                UpdateObjeTyp5(StriMessGetStriMess2(Random(Num12)), PByte(TFields19(Arg).v)^);
              end;
            end;
        else
          Num4 := 65533;
          WriteLn('Invalid parameter/function');                      { Finish the output line. }
        end;
        Value5 := ReadObjeTyp3(Byte(Arg));
      end;
      UpdateArchHan2(GetObjeTyp5(PByte(TFields19(Arg).v)^), PByte(Addr)^);
      Value5 := ReadObjeTyp3(Byte(Arg));
    end;
    if Num = 50 then
    begin
      TextBuf3 := GetArchHan2(PByte(Addr)^);
      if TextBuf3='1' then
      begin
        ObjeTyp3ReadObjeTyp33(Value14, 9, Byte(Arg));
      end;
    end
    else if Num = 54 then
    begin
      SeekObjeTyp3(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)), Byte(Arg));
    end
    else if Num = 55 then
    begin
      Dispatch4 := StriMessGetStriMess5(GetArchHan2(PByte(Addr)^));
      Dispatch6 := GetObjeTyp3(Byte(Arg));
      Dispatch4 := Integer(ObjeTyp3GetObjeTyp33(Dispatch4, Byte(Arg)));
      SeekObjeTyp3(Dispatch6, Byte(Arg));
    end
    else if Num = 53 then
    begin
      UpdateObjeTyp4(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), GetArchHan2(PByte(Addr)^), PByte(TFields20(
  Arg).v)^);
    end
    else if Num = 56 then
    begin
      Num4 := 65436;
    end
    else if Num = 20001 then
    begin
      TextBuf3 := GetObjeTyp5(PByte(TFields19(Arg).v)^);
      UpdateObjeTyp4(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), TextBuf3, PByte(TFields20(Arg).v)^);
    end
    else if Num = 20017 then
    begin
      GetObjeTyp5(PByte(TFields19(Arg).v)^);
    end
    else if Num = 20000 then
    begin
      UpdateObjeTyp5(GetArchHan2(PByte(Addr)^), PByte(TFields19(Arg).v)^);
    end
    else if Num = 100 then
    begin
      { Position the cursor in the window. }
      MoveCursor(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(PByte(
  Addr)^))));
    end
    else if Num = 102 then
    begin
      CostArea99 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
    end
    else if Num = 101 then
    begin
      ColoSeleUpdateColoSele2;
    end
    else if Num = 103 then
    begin
      ColoSeleUpdateColoSele26(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(
  GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(
GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(
  PByte(Addr)^))), Word(
StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), 1);
    end
    else if Num = 106 then
    begin
      ColoSeleUpdateColoSele33(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(
  GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(
GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(
  PByte(Addr)^))), Word(
StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))));
    end
    else if Num = 107 then
    begin
      ColoSeleUpdateColoSele11(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(
  GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(
GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), StriMessGetStriMess6(GetArchHan2(
  PByte(Addr)^)));
    end
    else if Num = 108 then
    begin
      ColoSeleUpdateColoSele10(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(
  GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(
GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(
  PByte(Addr)^))));
    end
    else if Num = 109 then
    begin
      ColoSeleUpdateColoSele12(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(
  GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(
GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(
  PByte(Addr)^))), StriMessGetStriMess6(
GetArchHan2(PByte(Addr)^)));
    end
    else if Num = 118 then
    begin
      ObjeTyp3UpdateObjeTyp3(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(
  PByte(Addr)^))), Word(StriMessGetStriMess5(
GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(
  PByte(Addr)^))), Word(
StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(
  StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))),
Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), GetArchHan2(PByte(Addr)^));
    end
    else if Num = 119 then
    begin
      ColoSeleUpdateColoSele28;
    end
    else if Num = 110 then
    begin
      ColoSeleUpdateColoSele8(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(
  GetArchHan2(PByte(Addr)^))), StriMessGetStriMess6(
GetArchHan2(PByte(Addr)^)));
    end
    else if Num = 111 then
    begin
      ColoSeleUpdateColoSele9(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(
  GetArchHan2(PByte(Addr)^))), Word(StriMessGetStriMess5(
GetArchHan2(PByte(Addr)^))));
    end
    else if Num = 104 then
    begin
      while ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do
      begin
        Write(GetArchHan2(PByte(Addr)^));                             { Send the next part of the output. }
      end;
    end
    else if Num = 105 then
    begin
      while ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do
      begin
        Write(GetArchHan2(PByte(Addr)^));
      end;
      WriteLn;
    end
    else if Num = 112 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value7 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value14 := 0;
      while ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do
      begin
        TextBuf3 := TextBuf3+GetArchHan2(PByte(Addr)^);
      end;
      ColoSeleUpdateColoSele14(Value6, Value7, TextBuf3);
    end
    else if Num = 113 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value7 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value8 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value14 := 0;
      while ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do
      begin
        TextBuf3 := TextBuf3+GetArchHan2(PByte(Addr)^);
      end;
      ColoSeleUpdateColoSele16(Value6, Value7, Value8, TextBuf3);
    end
    else if Num = 114 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value7 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value14 := 0;
      while ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do
      begin
        TextBuf3 := TextBuf3+GetArchHan2(PByte(Addr)^);
      end;
      ColoSeleUpdateColoSele17(Value6, Value7, TextBuf3);
    end
    else if Num = 120 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      TextBuf3 := GetArchHan2(PByte(Addr)^);
      if (Value6 >= 1) and (Value6 <= 25) then
      begin
        ModeArea15View[Value6] := Copy(TextBuf3, 1, 81);              { Extract the required part of the string. }
      end;
    end
    else if Num = 115 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      case Value6 of
        0:
          begin
            ColoSeleUpdateColoSele22;
          end;
        1:
          begin
            ColoSeleUpdateColoSele21;
          end;
        2:
          begin
            ColoSeleUpdateColoSele23;
          end;
      end;
    end
    else if Num = 121 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      case Value6 of
        0:
          begin
            MousAsseUpdateMousAsse;
          end;
        1:
          begin
            UpdateMousAsse;
          end;
      end;
    end
    else if Num = 122 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value7 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value8 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value9 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      MousAsseUpdateMousAsse15(Value6, Value7, Value8, Value9);
    end
    else if Num = 123 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value7 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      MousAsseUpdateMousAsse18(Value6, Value7);
    end
    else if Num = 116 then
    begin
      RunSoundQ3(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))));
    end
    else if Num = 117 then
    begin
      SoundQUpdateSoundQ18;
    end
    else if Num = 201 then
    begin
      LastKey := 0;                                                   { Check the keyboard input. }
      while (LastKey <> 13) and (LastKey <> 27) do
      begin
        LastKey := GetDosUti27;
      end;
      LastKey := 0;
    end
    else if Num = 400 then
    begin
      TextBuf3 := GetObjeTyp5(PByte(TFields24(Arg).v)^);
      if TextBuf3=#0#0#0#0#0'###STACKEMPTY###' then
      begin
        Value14 := 0;
      end;
      UpdateObjeTyp4(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), TextBuf3, PByte(TFields20(Arg).v)^);
    end
    else if Num = 402 then
    begin
      TextBuf3 := ObjeTyp5GetObjeTyp5(PByte(TFields24(Arg).v)^);
      if TextBuf3=#0#0#0#0#0'###STACKEMPTY###' then
      begin
        Value14 := 0;
      end;
      UpdateObjeTyp4(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), TextBuf3, PByte(TFields20(Arg).v)^);
    end
    else if Num = 401 then
    begin
      UpdateObjeTyp5(GetArchHan2(PByte(Addr)^), PByte(TFields24(Arg).v)^);
    end
    else if Num = 403 then
    begin
      TextBuf3 := GetArchHan2(PByte(TFields25(Arg).v)^);
      if TextBuf3=#0#0#0#0#0'###QUEUEEMPTY###' then
      begin
        Value14 := 0;
      end;
      UpdateObjeTyp4(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), TextBuf3, PByte(TFields20(Arg).v)^);
    end
    else if Num = 405 then
    begin
      TextBuf3 := ArchHan2GetArchHan2(PByte(TFields25(Arg).v)^);
      if TextBuf3=#0#0#0#0#0'###QUEUEEMPTY###' then
      begin
        Value14 := 0;
      end;
      UpdateObjeTyp4(Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^))), TextBuf3, PByte(TFields20(Arg).v)^);
    end
    else if Num = 404 then
    begin
      UpdateArchHan2(GetArchHan2(PByte(Addr)^), PByte(TFields25(Arg).v)^);
    end
    else if Num = 506 then
    begin
      while ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do
      begin
        WritReseUpdateDial(GetArchHan2(PByte(Addr)^), 0);
      end;
    end
    else if Num = 507 then
    begin
      while ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do
      begin
        DosUti24UpdateDosUti249(WritArea15Ptr, GetArchHan2(PByte(Addr)^));
      end;
    end
    else if Num = 508 then
    begin
      DialogsUpdateCarrier2(0);
    end
    else if Num = 509 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value7 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Dispatch4 := StriMessGetStriMess5(GetArchHan2(PByte(Addr)^));
      WritReseUpdateWritRese21;
      FileArea52 := Value6;
      with CfgArea5View[Value6] do
      begin
        WritArea46 := FieldValue;
        WritArea47Value := Value7;
        ModeArea8 := Dispatch4;
        ObjeArea5 := FieldValue2;
        ConnArea17 := FieldCount;
        ModeArea9 := FieldValue3;
        ModeArea11 := FieldValue4;
        ModeArea10 := FieldValue5;
        WritArea48 := FieldWord;
        WritArea49 := FieldWord2;
        ObjeArea6 := FieldValue6;
        WritArea50 := FieldValue7;
        WritArea51 := FieldValue8;
        WritArea52 := FieldValue9;
        WritArea53Value := FieldValue10;
        ParityOptionsValue := FieldValue11;
        ScrArea40 := FieldValue12;
        ConnArea16 := FieldValue14;
        WritArea54 := FieldValue13;
      end;
      WritReseUpdateOpen(0);
    end
    else if Num = 510 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value7 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Dispatch4 := StriMessGetStriMess5(GetArchHan2(PByte(Addr)^));
      Value8 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value9 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      TextBuf3 := GetArchHan2(PByte(Addr)^);
      Temp7 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Num7 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value10 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      WritReseUpdateWritRese21;
      WritArea46 := Value6;
      WritArea47Value := Value7;
      ModeArea8 := Dispatch4;
      ObjeArea5 := 0;
      ConnArea17 := ModeArea8;
      ModeArea9 := Value8;
      ModeArea11 := Temp10.v;
      ModeArea10 := Value9;
      WritArea48 := Temp7;
      WritArea49 := Num7;
      ObjeArea6 := 0;
      WritArea50 := 0;
      WritArea51 := 0;
      case Value9 of
        1:
          begin
            WritArea50 := 1;
          end;
        2:
          begin
            ObjeArea6 := 1;
          end;
        3:
          begin
            WritArea51 := 1;
          end;
      end;
      WritArea52 := ObjeArea13;
      WritArea53Value := ObjeArea14Value;
      ParityOptionsValue := ObjeArea15Value;
      ConnArea16 := ObjeArea17Value;
      WritArea54 := ObjeArea16Value;
      WritReseUpdateOpen(0);
    end
    else if Num = 511 then
    begin
      WritReseUpdateWritRese21;
    end
    else if Num = 512 then
    begin
      if WritArea15<>0 then
      begin
        DosUti24UpdateDosUti2412(WritArea15);
      end;
    end
    else if Num = 513 then
    begin
      WritReseClearWritRese;
    end
    else if Num = 600 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      TextBuf3 := GetArchHan2(PByte(Addr)^);
      Value7 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea7View[Value6].v = 0) then
      begin
        Assign(ObjeArea8View[Value6].v, TextBuf3);                    { Associate the file with its DOS name. }
        case Value7 of
          0:
            begin
              {$I-}Reset(ObjeArea8View[Value6].v);
            end;
          1:
            begin
              Rewrite(ObjeArea8View[Value6].v);
            end;
          2:
            begin
              Append(ObjeArea8View[Value6].v);                        { Position at the end of the text file. }
            end;
        end;
        DosStatus := IOResult;
        if DosStatus = 0 then
        begin
          ObjeArea7View[Value6].v := 1;
        end;
      end;
    end
    else if Num = 601 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea7View[Value6].v <> 0) then
      begin
        Close(ObjeArea8View[Value6].v);                               { Release the file handle. }
        DosStatus := IOResult;
        if DosStatus = 0 then
        begin
          ObjeArea7View[Value6].v := 0;
        end;
      end;
    end
    else if (Num = 602) or (Num = 603) then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea7View[Value6].v <> 0) then
      begin
        while ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do
        begin
          {$I+}Write(ObjeArea8View[Value6].v, GetArchHan2(PByte(Addr)^));
        end;
        if Num = 603 then
        begin
          WriteLn(ObjeArea8View[Value6].v);                           { Finish the output line. }
        end;
      end;
    end
    else if Num = 604 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea7View[Value6].v <> 0) then
      begin
        Dispatch4 := StriMessGetStriMess5(GetArchHan2(PByte(Addr)^));
        FileTextGetFileText5(ObjeArea8View2[Value6].v, Dispatch4);
        DosStatus := IOResult;                                        { Check the file operation. }
      end;
    end
    else if Num = 605 then
    begin
      Value9 := FileMode;
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      TextBuf3 := GetArchHan2(PByte(Addr)^);
      Value7 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value8 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea7View[Value6].v = 0) then
      begin
        Assign(ObjeArea12View[Value6].v, TextBuf3);                   { Associate the file with its DOS name. }
        case Value7 of
          0:
            begin
              {$I-}Reset(ObjeArea12View[Value6].v, 1);
            end;
          1:
            begin
              Rewrite(ObjeArea12View[Value6].v, 1);
            end;
          2:
            begin
              Reset(ObjeArea12View[Value6].v, 1);                     { Open an existing file. }
              Seek(ObjeArea12View[Value6].v, FileSize(ObjeArea12View[Value6].v));
            end;
        end;
        DosStatus := IOResult;
        if DosStatus = 0 then
        begin
          ObjeArea11View[Value6].v := 1;
        end;
      end;
      FileMode := Value9;
    end
    else if Num = 607 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea11View[Value6].v <> 0) then
      begin
        Close(ObjeArea12View[Value6].v);                              { Release the file handle. }
        DosStatus := IOResult;
        if DosStatus = 0 then
        begin
          ObjeArea11View[Value6].v := 0;
        end;
      end;
    end
    else if Num = 606 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea11View[Value6].v <> 0) then
      begin
        Value14 := 0;
        while ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do
        begin
          TextBuf3 := TextBuf3+GetArchHan2(PByte(Addr)^);
        end;
        { Write the buffered data. }
        BlockWrite(ObjeArea12View[Value6].v, Temp10.v, Value14, Temp7);
        DosStatus := IOResult;
        if Value14 <> Temp7 then
        begin
          DosStatus := 101;
        end;
      end;
    end
    else if Num = 608 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      if (Value6 >= 1) and (Value6 <= 4) and (ObjeArea11View[Value6].v <> 0) then
      begin
        Dispatch4 := StriMessGetStriMess5(GetArchHan2(PByte(Addr)^));
        Seek(ObjeArea12View[Value6].v, Dispatch4);                    { Position the file before the next transfer. }
        DosStatus := IOResult;
      end;
    end
    else if Num = 700 then
    begin
      Value14 := 0;
      while ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do
      begin
        TextBuf3 := TextBuf3+GetArchHan2(PByte(Addr)^);
      end;
      if RunExternalProgram('', TextBuf3, 0, 0, 1) <> 0 then
      begin
      end;
    end
    else if Num = 609 then
    begin
      TextBuf := GetArchHan2(PByte(Addr)^);
      TextBuf2 := GetArchHan2(PByte(Addr)^);
      Assign(Temp9, TextBuf);                                         { Associate the file with its DOS name. }
      Rename(Temp9, TextBuf2);
      DosStatus := IOResult;
    end
    else if Num = 610 then
    begin
      TextBuf := GetArchHan2(PByte(Addr)^);
      Assign(Temp9, TextBuf);
      Erase(Temp9);
      DosStatus := IOResult;
    end
    else if Num = 800 then
    begin
      UpdateObjeTyp3;
    end
    else if Num = 801 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Dispatch4 := StriMessGetStriMess5(GetArchHan2(PByte(Addr)^));
      AsynPro7UpdateAsynPro7(TFields26(Arg).v[Value6].v, Dispatch4);
    end
    else if Num = 900 then
    begin
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value14 := 0;
      if ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' then
      begin
        TextBuf3 := GetArchHan2(PByte(Addr)^);
      end;
      if (DialogsGetDialogs21(Value6) = 0) and (Value14 = 0) then
      begin
        PortResult := 9917;
      end
      else if Value6 <= 10 then
      begin
        case Value6 of
          1:
            begin
              Value6 := 6;
            end;
          2:
            begin
              Value6 := 10;
            end;
          7:
            begin
              Value6 := 4;
            end;
          8:
            begin
              Value6 := 5;
            end;
          9:
            begin
              Value6 := 7;
            end;
          10:
            begin
              Value6 := 9;
            end;
          3:
            begin
              Value6 := 8;
            end;
          4:
            begin
              Value6 := 0;
            end;
          5:
            begin
              Value6 := 2;
            end;
          6:
            begin
              Value6 := 3;
            end;
        end;
        FileTranUpdateFileTran8(WritArea15, 1, Value6, 0, TextBuf3);
      end
      else if ProtArea11View[Value6].v = 0 then
      begin
        PortResult := 9902;
      end
      else
      begin
        FindDownload(Value6);
      end;
    end
    else if Num = 901 then
    begin
      ObjeTyp3SetWrite;
    end
    else if Num = 1000 then
    begin
      DownArea29 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      TermKeysUpdateTermKeys15(DownArea29);
      TermKeysUpdateTermKeys12;
      DownArea26 := DownArea48View[DownArea29].v;
      ClearLoad(DownArea47View[DownArea29]);
    end
    else if Num = 1001 then
    begin
      while ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do
      begin
        TextBuf3 := GetArchHan2(PByte(Addr)^);
        for Value6 := 1 to Value14 do
        begin
          WritArea79(Temp28[Value6]);
        end;
      end;
    end
    else if Num = 1200 then
    begin
      Dispatch4 := StriMessGetStriMess5(GetArchHan2(PByte(Addr)^));
      for Dispatch5 := 1 to Dispatch4 do
      begin
        WriteDownload;
      end;
    end
    else if Num = 1201 then
    begin
      if ClosArea65 = 0 then
      begin
        SetSize;
      end;
      if ClosArea65 <> 0 then
      begin
        Value14 := 0;
        while ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do
        begin
          TextBuf3 := TextBuf3+' '+GetArchHan2(PByte(Addr)^);
        end;
        EntrUserUpdateEntrUser4(TextBuf3);
        EntrUserUpdateEntrUser15(1);
      end;
    end
    else if Num = 1300 then
    begin
      Temp7 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Num7 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Mem[Temp7: Num7] := Value6;
    end
    else if Num = 1301 then
    begin
      Temp7 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Value6 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      Port[Temp7] := Value6;                                          { Access the hardware port. }
    end
    else if Num = 1400 then
    begin
      TextBuf := GetArchHan2(PByte(Addr)^);
      TextBuf2 := GetArchHan2(PByte(Addr)^);
      Value14 := 0;
      for Value6 := 1 to 2 do
      begin
        if ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' then
        begin
          TextBuf3 := TextBuf3+' '+StriMessGetStriMess13(GetArchHan2(PByte(Addr)^), [32], 95);
        end;
      end;
      FileSendClearConvert('/FAX /SEND '+TextBuf+' '+TextBuf2+' '+TextBuf3);
      PortResult := FileArea47;
      FileArea47 := 0;
    end
    else if Num = 1500 then
    begin
      Randomize;
    end
    else if Num = 1501 then
    begin
      ObjeArea4 := 1;
    end
    else if Num = 1502 then
    begin
      ObjeArea4 := 1;
      if ArchHan2GetArchHan2(PByte(Addr)^)=#0#0#0#0#0'###QUEUEEMPTY###' then
      begin
        FileArea47 := 1;
      end
      else
      begin
        FileArea47 := Word(StriMessGetStriMess5(GetArchHan2(PByte(Addr)^)));
      end;
    end;
    if ArchHan2GetArchHan2(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' then
    begin
      Num4 := 65533;
    end;
  end;
  Dispose(Temp29, DoneArchHan2);                                      { Release the heap storage. }
  ObjeTyp3GetObjeTyp33 := Num4;
end;

{$F+}
function ObjeTyp3ReadReset(Arg4: TStr79; Arg3: String; var Arg): Word;
var
  Num13: Word;
begin
  ObjeTyp3ReadReset := 0;
  Assign(TFile(Arg), StriHelpGetStriHelp3(Arg4, 'TSC'));              { Associate the file with its DOS name. }
  Reset(TFile(Arg), 1);
  if IOResult <> 0 then
  begin
    ObjeTyp3ReadReset := 65535;
  end
  else
  begin
    TFields22(Arg).v := Arg3;
    BlockRead(TFile(Arg), TFields42(Arg).v, 484, Num13);
    if Num13 <> 484 then
    begin
      ObjeTyp3ReadReset := 65534;
    end
    else
    begin
      {$I+}Num13 := Word(FileSize(TFile(Arg)));                       { Get the file length in records. }
      if (Num13 + 16384<MaxAvail) and (Num13 < 32768) then
      begin
        TFields10(Arg).v := Num13;
        GetMem(TFields9(Arg).v, Num13);
        if TFields11(Arg).v<>0 then
        begin
          {$I-}BlockRead(TFile(Arg), PByte(TFields9(Arg).v)^, TFields10(Arg).v, Num13);
          if TFields10(Arg).v - 484 = Num13 then
          begin
            TFields8(Arg).v := 1;
            TFields16(Arg).v := 484;
          end;
        end;
      end;
      TFields43(Arg).v := Longint(New(PObjeTyp4Object, InitObjeTyp4(TFields44(Arg).v)));
      ObjeTyp3ReadReset := ObjeTyp3GetObjeTyp33(484, Byte(Arg));
      Dispose(TFields45(Arg).v, DoneObjeTyp4);                        { Release the heap storage. }
    end;
    Close(TFile(Arg));
  end;
end;

{$F+}
function ObjeTyp3GetObjeTyp34(Arg3: TStr79; Arg: String): Longint;
var
  Total3: Longint;
  Value30: Byte;
  Temp36: TByteArray1;
  Addr3: Pointer absolute Total3;
  Temp37: PObjeTyp3Object absolute Total3;
begin
  for Value30 := 1 to 4 do
  begin
    ObjeArea7View[Value30].v := 0;
    ObjeArea11View[Value30].v := 0;
  end;
  Total3 := Longint(New(PObjeTyp3Object, InitObjeTyp3));
  ObjeTyp3ReadReset(Arg3, Arg, PByte(Addr3)^);
  Dispose(Temp37, DoneObjeTyp3);                                      { Release the heap storage. }
  for Value30 := 1 to 4 do
  begin
    if ObjeArea7View[Value30].v <> 0 then
    begin
      Close(ObjeArea8View[Value30].v);
      KeysArea22 := IOResult;
    end;
    if ObjeArea11View[Value30].v <> 0 then
    begin
      Close(ObjeArea12View[Value30].v);                               { Release the file handle. }
      KeysArea22 := IOResult;
    end;
  end;
end;

end.
