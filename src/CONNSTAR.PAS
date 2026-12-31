{ Start a connection. }
{$G+,A+}
unit ConnStar;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, PbFiles, TermKeys, EntrUser, ConnStri, DosUti24,
  DosUti26, ColoSele, DosUti28, WritRese, DosUti27, TimeSlic, MousAsse, StriMess, StriHelp, OpCrt;
type
  TItems = array[0..4999] of TStr12;
  TItem = record v: Byte; x: array[1..12] of Byte end;
  TItems2 = array[0..4999] of TItem;
  TItems3 = array[0..64999] of Byte;
  TFields = record x: array[1..191] of Byte; v: Byte end;
  TItems4 = array[0..16249] of Pointer;
  PFields = ^TFields;
  TFields2 = record x: array[1..223] of Byte; v: Word end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..225] of Byte; v: Word end;
  PFields3 = ^TFields3;
  TFields4 = record x: array[1..190] of Byte; v: Byte end;
  PFields4 = ^TFields4;
  PWord = ^Word;
  TFields5 = record x: array[1..2] of Byte; v: Byte end;
  PFields5 = ^TFields5;
  TFields6 = record x: array[1..2] of Byte; v: String end;
  PFields6 = ^TFields6;
  TFields7 = record x: array[1..75] of Byte; v: Byte end;
  PFields7 = ^TFields7;
  TFields8 = record x: array[1..66] of Byte; v: Byte end;
  PFields8 = ^TFields8;
  TItems5 = array[0..1665] of TStr38;
  TFields9 = record x: array[1..66] of Byte; v: String end;
  PFields9 = ^TFields9;
  TFields10 = record x: array[1..107] of Byte; v: Byte end;
  PFields10 = ^TFields10;
  TFields11 = record x: array[1..221] of Byte; v: Byte end;
  PFields11 = ^TFields11;
  TFields12 = record x: array[1..219] of Byte; v: Byte end;
  PFields12 = ^TFields12;
  TFields13 = record x: array[1..192] of Byte; v: String end;
  PFields13 = ^TFields13;
  TFields14 = record x: array[1..210] of Byte; v: Byte end;
  PFields14 = ^TFields14;
  TFields15 = record x: array[1..210] of Byte; v: String end;
  PFields15 = ^TFields15;
  TFields16 = record x: array[1..33] of Byte; v: String end;
  PFields16 = ^TFields16;
  TFields17 = record x: array[1..201] of Byte; v: Byte end;
  PFields17 = ^TFields17;
  TFields18 = record x: array[1..201] of Byte; v: String end;
  PFields18 = ^TFields18;
  TFields19 = record x: array[1..58] of Byte; v: Byte end;
  PFields19 = ^TFields19;
  TFields20 = record x: array[1..103] of Byte; v: Word end;
  PFields20 = ^TFields20;
  TFields21 = record x: array[1..105] of Byte; v: Word end;
  PFields21 = ^TFields21;
  TItems6 = array[0..1249] of TStr51;
  TFields22 = record x: array[1..77] of Byte; v: Byte end;
  PFields22 = ^TFields22;
  TFields23 = record x: array[1..76] of Byte; v: Byte end;
  PFields23 = ^TFields23;
  TItems7 = array[0..16249] of Longint;
  TFields24 = record x: array[1..59] of Byte; v: Longint end;
  PFields24 = ^TFields24;
  TItems8 = array[0..293] of TStr220;
  TFields25 = record x: array[1..78] of Byte; v: Byte end;
  PFields25 = ^TFields25;
  TView = record case Byte of 0: (FieldText: String);
    1: (Filler: array[1..31] of Byte; FieldText2: String);
    2: (Filler2: array[1..57] of Byte; FieldCount: Longint);
    3: (Filler3: array[1..61] of Byte; FieldValue: Byte);
    4: (Filler4: array[1..76] of Byte; FieldText3: String);
    5: (Filler5: array[1..105] of Byte; FieldValue2: Byte);
    6: (Filler6: array[1..106] of Byte; FieldText4: String);
    7: (Filler7: array[1..147] of Byte; FieldText5: String);
    8: (Filler8: array[1..225] of Byte; FieldWord: Word);
    9: (Filler9: array[1..227] of Byte; FieldCount2: Longint);
    10: (Filler10: array[1..231] of Byte; FieldCount3: Longint);
    11: (Filler11: array[1..235] of Byte; FieldCount4: Longint);
    12: (Filler12: array[1..239] of Byte; FieldCount5: Longint) end;
  TFields26 = record x: array[1..2] of Byte; v: TView end;
  PFields26 = ^TFields26;
  TFields27 = record x: array[1..33] of Byte; v: Byte end;
  PFields27 = ^TFields27;
  TItem2 = record v: Byte; x: array[1..20] of Byte end;
  TItems9 = array[0..3094] of TItem2;
  TItems10 = array[0..3094] of TStr20;
  TFields28 = record x: array[1..63] of Byte; v: Byte end;
  PFields28 = ^TFields28;
  TFields29 = record x: array[1..108] of Byte; v: String end;
  PFields29 = ^TFields29;
  TFields30 = record x: array[1..149] of Byte; v: String end;
  PFields30 = ^TFields30;
  TFields31 = record x: array[1..227] of Byte; v: Word end;
  PFields31 = ^TFields31;
  TFields32 = record x: array[1..241] of Byte; v: Longint end;
  PFields32 = ^TFields32;
  TFields33 = record x: array[1..33] of Byte; v: TStr24 end;
  PFields33 = ^TFields33;
  TItem3 = record v: Word; x: array[1..219] of Byte end;
  TItems11 = array[0..293] of TItem3;
  TItem4 = record v: Byte; x: array[1..46] of Byte end;
  TItems12 = array[0..1381] of TItem4;
  TItem5 = record v: Byte; x: array[1..51] of Byte end;
  TItems13 = array[0..1249] of TItem5;
  TFields34 = record x: array[1..2] of Byte; v: TStr30 end;
  PFields34 = ^TFields34;
var
  KeysArea21Ptr: Pointer absolute KeysArea21;
  ConnArea3Ptr: Pointer absolute ConnArea3;
  WritArea33Value: Byte absolute WritArea33;
  ConnArea4Value: Byte absolute ConnArea4;
  HostArea37Count: Longint absolute HostArea37;
  HostArea38Count: Longint absolute HostArea38;
  WritArea34Value: Byte absolute WritArea34;
  HostArea40Word: Word absolute HostArea40;
  ConnArea8Value: Byte absolute ConnArea8;
  KeysArea30Text: String absolute KeysArea30;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  SetuArea110Value: Byte absolute SetuArea110;
  DownArea23Text: String absolute DownArea23;
  LogCArea2Text: String absolute LogCArea2;
  ConnArea4View: TStr50 absolute ConnArea4;
  ConnArea8Flag: Boolean absolute ConnArea8;
  WritArea39Word: Word absolute WritArea39;
  DownArea21Word: Word absolute DownArea21;
  DownArea18Value: Byte absolute DownArea18;
  InfoArea5View: TStr12 absolute InfoArea5;
  ConnArea11Ptr: Pointer absolute ConnArea11;
  KeysArea9View: TStr8 absolute KeysArea9;
  PbSeArea21Value: Byte absolute PbSeArea21;
  WritArea64Value: Byte absolute WritArea64;
  WritArea114Ptr: Pointer absolute WritArea114;
  ConnArea20Index: Integer absolute ConnArea20;
  DownArea7Text: String absolute DownArea7;
  LogCArea3Index: Integer absolute LogCArea3;
  DownArea6Value: Byte absolute DownArea6;
  WritArea38Index: Integer absolute WritArea38;
  WritArea38Value: Byte absolute WritArea38;
  ScrArea24Value: Byte absolute ScrArea24;
  ScrArea24View: TStr8 absolute ScrArea24;
  PbFiArea8Ptr: Pointer absolute PbFiArea8;
  ClosArea151Value: Byte absolute ClosArea151;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  ClosArea149View: TStr79 absolute ClosArea149;
  ClosArea149Text: String absolute ClosArea149;
  LogCAreaValue: Byte absolute LogCArea;
  WritArea41Ptr: Pointer absolute WritArea41;
  ClosArea152View: TByteArray8 absolute ClosArea152;
  HostArea29View: TItems absolute HostArea29;
  HostArea29View2: TItems2 absolute HostArea29;
  PbFiArea8View: TItems4 absolute PbFiArea8;
  DownArea47View: TItems5 absolute DownArea47;
  ModeArea52View: TItems6 absolute ModeArea52;
  ModeArea55View: TItems6 absolute ModeArea55;
  DownArea7View: TItems3 absolute DownArea7;
  ConnectRatesView: TItems7 absolute ConnectRates;
  CostArea46View: TItems8 absolute CostArea46;
  CostArea48View: TItems8 absolute CostArea48;
  FidoArea5View2: TItems9 absolute FidoArea5;
  FidoArea5View: TItems10 absolute FidoArea5;
  ModeArea71View3: TItems11 absolute ModeArea71;
  ModeArea72View: TItems12 absolute ModeArea72;
  CostArea70View3: TItems13 absolute CostArea70;
  CostArea72View: TItems6 absolute CostArea72;
function GetConnect(Arg: Byte): String;
procedure UpdateConnStar;
procedure ConnStarUpdateConnect(Arg: Word);
procedure SetStart(Arg2: String; Arg: Byte);
procedure ConnStarUpdateConnStar(Arg: Word);
procedure ConnStarUpdateConnStar2(Arg2: Byte; Arg: Byte);
procedure OpenReset(Arg: Word);
procedure ConnStarWriteWrite(Arg: Word);
procedure ConnStarUpdateConnStar3(Arg: Word);
procedure UpdateTime(Arg: Word);
procedure SetDial(Arg: Byte);
implementation

{$F+}
function GetConnect(Arg: Byte): String;
begin
  case Arg of
    1:
      begin
        GetConnect := '@INFO';
      end;
    2:
      begin
        GetConnect := '@START';
      end;
    3:
      begin
        GetConnect := '@CONNECT';
      end;
    4:
      begin
        GetConnect := '@MINIMUM';
      end;
    5:
      begin
        GetConnect := '@MAXIMUM';
      end;
    6:
      begin
        GetConnect := '@CONNECTSEC';
      end;
    7:
      begin
        GetConnect := '@CHARGESECOND';
      end;
    8:
      begin
        GetConnect := '@STARTATONCE';
      end;
    9:
      begin
        GetConnect := '@PAYBYPERIOD';
      end;
    10:
      begin
        GetConnect := '@DISCOUNT';
      end;
  else
    GetConnect := '';
  end;
end;

{$F+}
procedure UpdateConnStar;
begin
  KeysArea21Ptr := nil;
  ConnArea3Ptr := nil;
  WritArea33Value := 0;
  ConnArea4Value := 0;
  ConnArea5 := HostArea36;
  ConnArea11 := HostArea37Count;
  ConnArea6 := HostArea38Count;
  ConnArea9 := ConnArea28;
  WritArea34Value := HostArea39;
  ConnArea7 := HostArea40Word;
  ConnArea8Value := HostArea41;
  ConnArea10 := PbSeArea371;
  ConnArea12 := HostArea42;
end;

{$F+}
procedure ConnStarUpdateConnect(Arg: Word);
var
  Temp: TStr61;
  Dispatch30: TStr61;
  Value: Byte absolute Dispatch30;
  Temp2: TStr60 absolute Temp;
  Temp3: TStr60 absolute Dispatch30;
begin
  WriteMemory(CentreCol - 38, 4, CentreCol + 38, 17, InfoArea7, InfoArea8, 1, 1, InfoArea8, ' Cost control ');
  ColoSeleUpdateColoSele22;
  CostArea99 := InfoArea7;
  ColoSeleUpdateColoSele11(18, 1, 18, 12, CostArea5);
  ColoSeleUpdateColoSele14(18, 13, #193);
  ColoSeleUpdateColoSele14(18, 0, #194);
  if Arg > 0 then
  begin
    ColoSeleUpdateColoSele14(65, 13, #180' P Pause '#195);
    ColoSeleUpdateColoSele10(66, 13, 74, 13, InfoArea8);
  end;
  CostArea99 := InfoArea8;
  ColoSeleUpdateColoSele14(2, 1, 'Costfile');
  ColoSeleUpdateColoSele14(2, 2, 'Location');
  ColoSeleUpdateColoSele14(2, 3, 'Start cost');
  ColoSeleUpdateColoSele14(2, 4, 'Connect costs');
  ColoSeleUpdateColoSele14(2, 5, 'Minimum cost');
  ColoSeleUpdateColoSele14(2, 6, 'Maximum cost');
  ColoSeleUpdateColoSele14(2, 7, 'Connect seconds');
  ColoSeleUpdateColoSele14(2, 8, 'Charge second');
  ColoSeleUpdateColoSele14(2, 9, 'Start at once');
  ColoSeleUpdateColoSele14(2, 10, 'Minute / period');
  ColoSeleUpdateColoSele14(2, 11, 'Discount');
  ColoSeleUpdateColoSele14(20, 1, StriMessGetStriMess22(KeysArea30Text+HostArea29View[ConnArea16], 50));
  ColoSeleUpdateColoSele14(20, 2, ConnArea4);
  ColoSeleUpdateColoSele14(20, 3, WritArea112+' '+StriMessGetStriMess43(ConnArea5));
  ColoSeleUpdateColoSele14(20, 4, WritArea112+' '+StriMessGetStriMess43(ConnArea11));
  ColoSeleUpdateColoSele14(20, 5, WritArea112+' '+StriMessGetStriMess43(ConnArea6));
  ColoSeleUpdateColoSele14(20, 6, WritArea112+' '+StriMessGetStriMess43(ConnArea9));
  ColoSeleUpdateColoSele14(20, 7, StriMessGetStriMess2(WritArea34Value)+' seconds');
  ColoSeleUpdateColoSele14(20, 8, StriMessGetStriMess2(ConnArea7)+' seconds');
  ColoSeleUpdateColoSele14(20, 9, StriMessGetStriMess28(ConnArea8Value));
  ColoSeleUpdateColoSele14(20, 11, StriMessGetStriMess2(ConnArea12)+'%');
  if Arg = 0 then
  begin
    ColoSeleUpdateColoSele14(2, 12, 'Used this call');
  end
  else
  begin
    ColoSeleUpdateColoSele14(2, 12, 'Found at line');
  end;
  if ConnArea10 = 0 then
  begin
    ColoSeleUpdateColoSele14(20, 10, 'Minute charge');
    ColoSeleUpdateColoSele16(36, 10, ScrArea30, WritArea112+' '+StriMessGetStriMess43(ConnArea3));
  end
  else
  begin
    ColoSeleUpdateColoSele14(20, 10, 'Pay by period');
    ColoSeleUpdateColoSele16(36, 10, ScrArea30, 'Add '+WritArea112+' '+StriMessGetStriMess43(ConnArea10)+' every '+
  StriMessGetStriMess2(ConnArea3)+' seconds');
  end;
  if Arg = 0 then
  begin
    Value := 0;
    while KeyReady = 0 do
    begin
      Temp2 := StriMessGetStriMess43(WritReseGetWritRese3(DosUti28GetDosUti28(1)))+'  '+StriMessGetStriMess(
  WritArea34Value + DosUti28GetDosUti28(1), 5)+' seconds';
      if Dispatch30<>Temp then
      begin
        ColoSeleUpdateColoSele14(20, 12, WritArea112+' '+Temp);
        Temp3 := Temp;
      end;
    end;
  end
  else
  begin
    ColoSeleUpdateColoSele16(20, 12, InfoArea8, StriMessGetStriMess2(Arg));
    DosUti28ReadTimeDosUti28(8);
    while (DosUti28GetDosUti282(8)<320) and (KeyReady = 0) do
    begin
      TimeSlicUpdateTimeSlic;
    end;
    if KeyReady <> 0 then
    begin
      LastKey := DosUti26GetDosUti2619(GetDosUti27);                  { Check the keyboard input. }
      if LastKey = 80 then
      begin
        ColoSeleUpdateColoSele16(67, 13, InfoArea8 or 128, 'Paused ');
        LastKey := GetDosUti27;
      end;
    end;
    LastKey := 0;
  end;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure SetStart(Arg2: String; Arg: Byte);
var
  Num: Word;
  Num2: Word;
  Num3: Word;
  Num4: Word;
  Idx: Integer;
  Num5: Word;
  TextBuf: String;
  Num6: Word;
  Value2: Byte absolute Idx;
  Num7: Word absolute Idx;
  Temp4: TItems3 absolute TextBuf;
begin
  UpdateConnStar;
  Num6 := 0;
  if (PbSeArea368 <> 0) and (HostArea29View2[ConnArea16].v <> 0) then
  begin
    { Associate the file with its DOS name. }
    Assign(LogCArea20, KeysArea30Text+HostArea29View[ConnArea16]);
    SetTextBuf(LogCArea20, SetuArea110Value, 4096);
    Reset(LogCArea20);
    if IOResult = 0 then
    begin
      DownArea23Text := StriMessGetStriMess12(Arg2, [32, 45]);
      ClosArea72 := 0;
      ClosArea71 := DosUti28ReadDateDosUti28;
      if ClosArea71 = 0 then
      begin
        ClosArea71 := 7;
      end;
      {$I+}while (Byte(Eof(LogCArea20)) = 0) and (ClosArea72 = 0) do
      begin
        ReadLn(LogCArea20, LogCArea2Text);                            { Read through the end of the line. }
        Inc(Num6);
        TextBuf := LogCArea2Text;
        LogCArea2Text := StriHelpGetStriHelp12(LogCArea2Text);
        if (LogCArea2 <> 0) and (CostArea8 = 64) then
        begin
          LogCArea2Text := StriMessGetStriMess29(LogCArea2Text, 1);
          Num5 := 0;
          for Idx := 1 to 10 do
          begin
            if LogCArea2Text=GetConnect(Value2) then
            begin
              Num5 := Num7;
              Break;
            end;
          end;
          if Num5 > 0 then
          begin
            case Num5 of
              1:
                begin
                  { Extract the required part of the string. }
                  ConnArea4View := Copy(StriMessGetStriMess16(StriMessGetStriMess30(TextBuf, 1)), 1, 50);
                end;
              2:
                begin
                  ConnArea5 := StriMessGetStriMess5(StriMessGetStriMess29(TextBuf, 2));
                end;
              3:
                begin
                  ConnArea11 := StriMessGetStriMess5(StriMessGetStriMess29(TextBuf, 2));
                end;
              4:
                begin
                  ConnArea6 := StriMessGetStriMess5(StriMessGetStriMess29(TextBuf, 2));
                end;
              5:
                begin
                  ConnArea9 := StriMessGetStriMess5(StriMessGetStriMess29(TextBuf, 2));
                end;
              6:
                begin
                  WritArea34Value := Word(StriMessGetStriMess5(StriMessGetStriMess29(TextBuf, 2)));
                end;
              7:
                begin
                  ConnArea7 := Word(StriMessGetStriMess5(StriMessGetStriMess29(TextBuf, 2)));
                end;
              8:
                begin
                  ConnArea8Flag := StriHelpGetStriHelp12(StriMessGetStriMess29(TextBuf, 2))='ON';
                end;
              9:
                begin
                  ConnArea10 := Word(StriMessGetStriMess5(StriMessGetStriMess29(TextBuf, 2)));
                end;
              10:
                begin
                  ConnArea12 := Word(StriMessGetStriMess5(StriMessGetStriMess29(TextBuf, 2)));
                end;
            end;
          end;
        end
        else if (LogCArea2 <> 0) and not (CostArea8 in [37, 59]) and (Length(StriMessGetStriMess29(LogCArea2Text, 4)) <>
  0) and ((Pos(
StriMessGetStriMess12(StriMessGetStriMess13(StriMessGetStriMess29(LogCArea2Text, 1), [95], 32), [32, 45]),
  DownArea23Text) = 1) or (StriMessGetStriMess29(LogCArea2Text, 1)='ALL')) then
        begin
          TextBuf := StriMessGetStriMess29(LogCArea2Text, 2);
          GetDate(Num, Num2, Num3, Num4);                             { Read the system date. }
          if (Temp4[ClosArea71] in [88, 120]) or (Copy(TextBuf, 1, 3)='DT:') and (Num3=StriMessGetStriMess5(Copy(TextBuf,
  4,
2))) and (Num2=StriMessGetStriMess5(Copy(TextBuf, 6, 2))) then
          begin
            TextBuf := StriMessGetStriMess29(LogCArea2Text, 3);
            WritArea39Word := Word(StriMessGetStriMess5(Copy(TextBuf, 1, 2)) * 60 + StriMessGetStriMess5(Copy(TextBuf, 4,
  2)));
            ConnArea13 := Word(StriMessGetStriMess5(Copy(TextBuf, 7, 2)) * 60 + StriMessGetStriMess5(Copy(TextBuf, 10,
  2)));
            if WritArea39Word > ConnArea13 then
            begin
              ConnArea13 := ConnArea13 + 1440;
            end;
            if DosUti28ReadTimeDosUti284 < WritArea39Word then
            begin
              DownArea21Word := DosUti28ReadTimeDosUti284 + 1440;
            end
            else
            begin
              DownArea21Word := DosUti28ReadTimeDosUti284;
            end;
            if (DownArea21Word >= WritArea39Word) and (DownArea21Word <= ConnArea13) then
            begin
              ConnArea3 := StriMessGetStriMess5(StriMessGetStriMess29(LogCArea2Text, 4));
              LogCArea2Text := 'Costs ';
              if ConnArea5<>0 then
              begin
                LogCArea2Text := LogCArea2Text+', start '+WritArea112+' '+StriMessGetStriMess43(ConnArea5)+' ';
              end;
              if ConnArea10 = 0 then
              begin
                LogCArea2Text := LogCArea2Text+WritArea112+' '+StriMessGetStriMess43(ConnArea3)+' / minute';
              end
              else
              begin
                LogCArea2Text := LogCArea2Text+' Period '+StriMessGetStriMess2(ConnArea3)+' seconds / '+
  StriMessGetStriMess43(ConnArea10);
              end;
              DownArea23Text := LogCArea2Text;
              if Arg <> 0 then
              begin
                ConnStarUpdateConnect(Num6);
              end;
              ClosArea72 := 1;
            end;
          end;
        end;
      end;
      {$I-}Close(LogCArea20);
      KeysArea22 := IOResult;                                         { Check the file operation. }
      if ClosArea72 = 0 then
      begin
        TermKeysUpdateTermKeys8('Unknown cost', 1);
      end;
    end
    else
    begin
      TermKeysUpdateTermKeys8('File not found '+KeysArea30Text+HostArea29View[ConnArea16], 1);
    end;
    DosUti26UpdateDosUti2610;
  end;
  if DosUti24GetDosUti249(WritArea15) <> 0 then
  begin
    TermKeysUpdateTermKeys4;
  end;
end;

{$F+}
procedure ConnStarUpdateConnStar(Arg: Word);
begin
  if (ObjeArea5 = 0) and (ModeArea8<>ConnArea17) and ((ConnArea17=1200) or (ConnArea17=2400) or (ConnArea17=4800) or (
  ConnArea17=9600) or (
ConnArea17=19200)) then
  begin
    WritReseUpdateDial(ModeArea64, 0);
    ModeArea8 := ConnArea17;
    WritReseUpdateOpen(1);
    WritReseUpdateDial(ModeArea65, 0);
  end;
  FileArea51 := PFields(PbFiArea8View[Arg])^.v;
  PFields2(PbFiArea8View[Arg])^.v := KeysArea20;
  PFields3(PbFiArea8View[Arg])^.v := DosUti28ReadTimeDosUti284;
  DownArea18Value := PFields4(PbFiArea8View[Arg])^.v;
  DosUArea28 := 0;
  PWord(PbFiArea8View[Arg])^ := 0;
  if (SetuArea47 <> 0) and (PFields5(PbFiArea8View[Arg])^.v > 5) then
  begin
    for WritArea38 := 1 to LogCArea3 do
    begin
      { Locate the text in the string. }
      if Pos(StriHelpGetStriHelp12(Copy(PFields6(PbFiArea8View[Arg])^.v, 1, 6)), StriHelpGetStriHelp12(PFields6(
PbFiArea8View[WritArea38])^.v)) <> 0 then
      begin
        PWord(PbFiArea8View[WritArea38])^ := 0;
      end;
    end;
  end;
  WritArea28 := 0;
  WritArea29 := 0;
  SessArea := 0;
  DownArea25 := DownArea49;
  SendArea := Arg;
  if DownArea29 <> PFields7(PbFiArea8View[Arg])^.v then
  begin
    DownArea29 := PFields7(PbFiArea8View[Arg])^.v;
    TermKeysUpdateTermKeys15(PFields7(PbFiArea8View[Arg])^.v);
    if PFields8(PbFiArea8View[Arg])^.v = 0 then
    begin
      ClearLoad(DownArea47View[DownArea29]);
    end;
  end;
  if PFields8(PbFiArea8View[Arg])^.v <> 0 then
  begin
    ClearLoad(PFields9(PbFiArea8View[Arg])^.v);
  end;
  DosUArea45 := PFields10(PbFiArea8View[Arg])^.v;
  EmulArea25 := PFields11(PbFiArea8View[Arg])^.v;
  WritArea59 := PFields12(PbFiArea8View[Arg])^.v;
  InfoArea5View := PFields13(PbFiArea8View[Arg])^.v;
  WritReseReadRead;
  if PFields14(PbFiArea8View[Arg])^.v <> 0 then
  begin
    ClosArea40 := PFields15(PbFiArea8View[Arg])^.v;
  end;
  SetStart(PFields16(PbFiArea8View[Arg])^.v, ClosArea109);
  if ConnArea11>0 then
  begin
    Inc(ConnArea5, ConnArea11);
    ConnArea11Ptr := nil;
  end;
  if WritArea26 <> 0 then
  begin
    SetCapture(0);
  end;
  if PFields17(PbFiArea8View[Arg])^.v <> 0 then
  begin
    KeysArea9View := PFields18(PbFiArea8View[Arg])^.v;
    if DownArea24 <> 0 then
    begin
      SetCapture(0);
    end;
  end
  else
  begin
    KeysArea9View := SetuArea98;
  end;
end;

{$F+}
procedure ConnStarUpdateConnStar2(Arg2: Byte; Arg: Byte);
var
  Value3: Byte;
  Value4: TByteArray1;
begin
  if Arg2 <> 255 then
  begin
    if Arg2 = 0 then
    begin
      Value3 := PbSeArea21Value;
    end
    else
    begin
      Value3 := Arg2;
    end;
    if FileArea52 <> Value3 then
    begin
      WritReseUpdateWritRese21;
      WritReseUpdateWritRese20(Value3);
      WritReseUpdateOpen(1);
      if Arg <> 0 then
      begin
        DialogsUpdateCarrier3(0, ModeArea67, 1);
        UpdateDosUti28(150);
      end;
      WritReseClearWritRese;
    end
    else
    begin
      WritReseUpdateWritRese20(Value3);
      WritReseUpdateOpen(1);
    end;
    ConnArea17 := ModeArea8;
  end;
end;

{$F+}
procedure OpenReset(Arg: Word);
var
  Dispatch19: TStr79;
  Value5: Byte;
begin
  DownArea13 := 0;
  ConnStarUpdateConnStar2(PFields19(PbFiArea8View[Arg])^.v, 1);
  WritArea64Value := 0;
  WritReseGetWritRese4(ConnArea14, ConnArea15);
  Value5 := 1;
  if (WritArea113>0) and (WritArea114>WritArea113) then
  begin
    TermKeysUpdateTermKeys9('Maximum costs was exceeded, you have used '+StriMessGetStriMess43(WritArea114), 40, 1);
    if DialogsGetDialogs11('Reset costs used today ?', 0, 0) <> 0 then
    begin
      WritArea114Ptr := nil;
    end;
    Value5 := DialogsGetDialogs11('Would you like spend more money anyway ?', 0, 0);
  end;
  WritArea38 := PFields20(PbFiArea8View[Arg])^.v;
  SetuArea9 := PFields21(PbFiArea8View[Arg])^.v;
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
    Value5 := DialogsGetDialogs11('System is closed or person not available, call anyway', 0, 0);
    if Value5 = 0 then
    begin
      if ConnArea20Index <= 0 then
      begin
        LastKey := 27;                                                { Check the keyboard input. }
      end
      else
      begin
        PWord(PbFiArea8View[Arg])^ := 0;
        Dec(ConnArea20);
        if ConnArea20 = 0 then
        begin
          LastKey := 27;
        end
        else
        begin
          LastKey := 32;                                              { Check the keyboard input. }
        end;
      end;
    end;
  end;
  if Value5 <> 0 then
  begin
    Dispatch19 := ModeArea52View[PFields22(PbFiArea8View[Arg])^.v]+PFields16(
PbFiArea8View[Arg])^.v+ModeArea55View[PFields23(PbFiArea8View[Arg])^.v];
    UpdateDosUti28(12);
    WritReseClearWritRese;
    UpdateDosUti28(12);
    WritReseUpdateDial(Dispatch19, 0);
    WritReseUpdateWritRese('Dialing '+Dispatch19);
  end;
  DosUti28ReadTimeDosUti28(1);
end;

{$F+}
procedure ConnStarWriteWrite(Arg: Word);
begin
  ClosArea72 := 0;
  while ClosArea72 = 0 do
  begin
    DosUti28ReadTimeDosUti28(6);
    CostArea99 := CostArea22;
    while (GetWritRese(FileArea50) <> 0) and (DosUti28GetDosUti28(6)<4) do
    begin
      {$I+}Write(Chr(FileArea50));
    end;
    { Locate the text in the string. }
    SetuArea9 := Pos(ConnArea24, StriHelpGetStriHelp12(DownArea7Text));
    if SetuArea9 <> 0 then
    begin
      DownArea21Word := SetuArea9;
      while (DownArea21Word < 256) and (DownArea7View[DownArea21Word] <> 13) do
      begin
        Inc(DownArea21Word);
      end;
      if (DownArea21Word < 256) and (DownArea7View[DownArea21Word] = 13) then
      begin
        { Extract the required part of the string. }
        ConnArea2 := Copy(DownArea7Text, SetuArea9, DownArea21Word - SetuArea9);
        DownArea21Word := 23;
        while (DownArea21Word >= 1) and (ClosArea72 = 0) do
        begin
          if Pos(StriMessGetStriMess2(ConnectRatesView[DownArea21Word]), ConnArea2) <> 0 then
          begin
            ConnArea17 := ConnectRatesView[DownArea21Word];
            if SetuArea52 <> 0 then
            begin
              PFields24(PbFiArea8View[Arg])^.v := ConnArea17;
            end;
            ClosArea72 := 1;
          end;
          Dec(DownArea21Word);
        end;
        ClosArea72 := 1;
        if ConnArea17=0 then
        begin
          ConnArea17 := ModeArea8;
          ClosArea72 := 1;
        end;
      end;
    end;
    if DosUti28GetDosUti28(7)>=3 then
    begin
      ClosArea72 := 1;
    end;
  end;
end;

{$F+}
procedure ConnStarUpdateConnStar3(Arg: Word);
var
  Value4: Word;
  Temp5: Word;
  Num8: Word;
  Num9: Word;
  Num10: Word;
  Value6: Byte;
  Value7: Byte;
  Num11: Word;
  Value8: Byte;
  Dispatch4: TByteArray5;
  Idx2: Integer absolute Temp5;
  Value9: Byte absolute Temp5;
  Value10: Byte absolute Num8;
  Addr: Pointer absolute Dispatch4;
  Value11: Byte absolute Dispatch4;
  Total: Longint absolute Dispatch4;
  {$F+}
  procedure WriteHangup;
  var
    Num12: Word;
    Addr2: Pointer;
    Value12: Byte absolute Addr2;
    Total2: Longint absolute Addr2;
  begin
    CostArea99 := CostArea22;
    if ConnArea20Index <= 0 then
    begin
      Num12 := 1;
    end
    else
    begin
      Num12 := ConnArea20;
    end;
    ColoSeleUpdateColoSele14(57, 1, StriMessGetStriMess(Num12, 3));
    ColoSeleUpdateColoSele14(47, 2, StriMessGetStriMess2(Num9));
    ColoSeleUpdateColoSele14(17, 2, ReadDateDosUti28+' '+DosUti28ReadTimeDosUti283);
    with PFields26(PbFiArea8View[Value4])^.v do
    begin
      ColoSeleUpdateColoSele14(17, 4, StriMessClearStriMess(FieldText, 30));
      ColoSeleUpdateColoSele14(17, 5, StriMessClearStriMess(CostArea46View[FieldValue2], 50));
      ColoSeleUpdateColoSele14(17, 6, StriMessClearStriMess(TermKeysGetTermKeys15(FieldText2), 25));
      ColoSeleUpdateColoSele14(17, 7, StriMessClearStriMess(FieldText4, 40));
      ColoSeleUpdateColoSele14(17, 8, StriMessClearStriMess(FieldText5, 40));
      if PFields25(PbFiArea8View[Value4])^.v <> 0 then
      begin
        LogCArea2Text := TermKeysGetTermKeys14(FieldText3);
      end
      else
      begin
        LogCArea2Text := 'Default user password ('+TermKeysGetTermKeys14(CostArea48View[FieldValue2])+')';
      end;
      ColoSeleUpdateColoSele14(17, 9, StriMessClearStriMess(LogCArea2Text, 50));
      ColoSeleUpdateColoSele14(34, 10, StriMessGetStriMess(FieldWord, 5));
      Addr2 := nil;
      Move(FieldValue, Value12, 3);                                   { Copy the data to the destination. }
      ColoSeleUpdateColoSele14(62, 10, StriMessGetStriMess(Total2, 6));
      ColoSeleUpdateColoSele14(70, 10, StriMessGetStriMess(FieldCount, 6));
      ColoSeleUpdateColoSele14(31, 11, StriMessGetStriMess(FieldCount4, 8));
      ColoSeleUpdateColoSele14(60, 11, StriMessGetStriMess(FieldCount3, 8));
      ColoSeleUpdateColoSele14(30, 12, WritReseGetWritRese(FieldCount2));
      ColoSeleUpdateColoSele14(60, 12, StriMessGetStriMess43(FieldCount5));
    end;
    ColoSeleUpdateColoSele12(2, 18, 78, ScreenRows - 4, CostArea22, 32);
    MoveCursor(1, 1);
    if ConnArea <> 0 then
    begin
      UpdateMousAsse;
      MousAsseUpdateMousAsse15(CentreCol - 38, 18, CentreCol + 39, 18);
    end;
  end;

begin
  TermKeysUpdateTermKeys12;
  if SetuArea55 <> 0 then
  begin
    ClearSave(1);
  end;
  WritReseUpdateWritRese2(0);
  UpdateConnStri(1);
  ClosArea72 := 1;
  if (DosUti24GetDosUti249(WritArea15) <> 0) or (ConnArea18 <> 0) then
  begin
    ClosArea72 := DialogsGetDialogs11('Carrier Detect is high, hangup ?', 0, 0);
    if ClosArea72 <> 0 then
    begin
      DialogsUpdateCarrier2(0);
      DosUti24UpdateDosUti2412(WritArea15);
      UpdateDosUti28(25);
    end
    else
    begin
      TermKeysUpdateTermKeys8('Can''t call while carrier detected, aborting', 1);
    end;
  end;
  if ClosArea72 <> 0 then
  begin
    DosUti26UpdateDosUti2611('PHONEBOO.HLP', '^hD^n');
    ConnArea18 := 0;
    ConnArea19 := DosUti24GetDosUti249(WritArea15);
    Value7 := WritArea59;
    WritArea59 := 0;
    WriteMemory(1, 1, ScreenCols, 1, 7, 7, 0, 0, 0, '');
    WriteMemory(CentreCol - 39, 2, CentreCol + 40, ScreenRows - 1, CostArea20, CostArea21, 3, 0, HostArea15,
  ' AutoDialer ');
    ColoSeleUpdateColoSele22;
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele14(0, 3, #195+ClearStriMess(196, 78)+#180);
    ColoSeleUpdateColoSele14(0, 15, #195+ClearStriMess(196, 78)+#180);
    ColoSeleUpdateColoSele14(0, 17, #195+ClearStriMess(196, 78)+#180);
    ColoSeleUpdateColoSele14(15, 0, Chr(CostArea3));
    for Idx2 := 1 to 14 do
    begin
      ColoSeleUpdateColoSele14(15, Value9, #179);
    end;
    ColoSeleUpdateColoSele14(15, 3, #197);
    ColoSeleUpdateColoSele14(15, 15, #193);
    ColoSeleUpdateColoSele14(70, ScreenRows - 3, Chr(ModeArea6)+' Modem '+Chr(ModeArea5));
    ColoSeleUpdateColoSele10(71, ScreenRows - 3, 77, ScreenRows - 3, HostArea15);
    ColoSeleUpdateColoSele14(1, ScreenRows - 3, Chr(ModeArea6)+' Alt-J DOS '+Chr(ModeArea5));
    ColoSeleUpdateColoSele10(2, ScreenRows - 3, 12, ScreenRows - 3, HostArea15);
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(2, 1, 'Dial start');
    ColoSeleUpdateColoSele14(42, 1, 'Entries tagged');
    ColoSeleUpdateColoSele14(2, 2, 'Attempt');
    ColoSeleUpdateColoSele14(42, 2, 'Try #');
    ColoSeleUpdateColoSele14(70, 2, 'seconds');
    ColoSeleUpdateColoSele14(2, 4, 'System');
    ColoSeleUpdateColoSele14(2, 5, 'Username');
    ColoSeleUpdateColoSele14(2, 6, 'Phone');
    ColoSeleUpdateColoSele14(2, 7, 'Comment 1');
    ColoSeleUpdateColoSele14(2, 8, 'Comment 2');
    ColoSeleUpdateColoSele14(2, 9, 'Password');
    ColoSeleUpdateColoSele14(17, 10, 'Connects                  Minimum/Last Baud');
    ColoSeleUpdateColoSele14(17, 11, 'Download kb               Upload kb');
    ColoSeleUpdateColoSele14(17, 12, 'Time used                 Costs      '+WritArea112);
    ColoSeleUpdateColoSele14(2, 13, 'Last attempt');
    ColoSeleUpdateColoSele14(2, 14, 'Next system');
    ColoSeleUpdateColoSele14(2, 16, 'Add 15 sec.  Untag  Edit  Retry  Space=cycle');
    ColoSeleUpdateColoSele9(2, 16, ModeArea44);
    ColoSeleUpdateColoSele9(15, 16, ModeArea44);
    ColoSeleUpdateColoSele9(22, 16, ModeArea44);
    ColoSeleUpdateColoSele9(28, 16, ModeArea44);
    ColoSeleUpdateColoSele10(35, 16, 39, 16, ModeArea44);
    if ConnArea23 <> 0 then
    begin
      ColoSeleUpdateColoSele14(48, 16, 'ESC=abort  Return=hangup/abort');
      ColoSeleUpdateColoSele10(48, 16, 50, 16, ModeArea44);
      ColoSeleUpdateColoSele10(59, 16, 64, 16, ModeArea44);
    end
    else
    begin
      ColoSeleUpdateColoSele14(48, 16, 'Return=abort  ESC=hangup/abort');
      ColoSeleUpdateColoSele10(48, 16, 53, 16, ModeArea44);
      ColoSeleUpdateColoSele10(62, 16, 64, 16, ModeArea44);
    end;
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(17, 1, ReadDateDosUti28+' '+DosUti28ReadTimeDosUti283);
    Num9 := 0;
    DosUti28ReadTimeDosUti28(5);
    if Arg = 0 then
    begin
      Num10 := 0;
      ConnArea20 := 65535;
    end
    else
    begin
      ConnArea20 := 0;
      for Temp5 := 1 to LogCArea3 do
      begin
        if (PWord(PbFiArea8View[Temp5])^ <> 0) and (PFields27(PbFiArea8View[Temp5])^.v <> 0) then
        begin
          Inc(ConnArea20);
        end;
      end;
      if ConnArea20 = 0 then
      begin
        Num10 := EntrArea11;
        ConnArea20 := 65535;
      end
      else
      begin
        Num10 := 1;
        while (PWord(PbFiArea8View[Num10])^ = 0) or (PFields27(PbFiArea8View[Num10])^.v = 0) do
        begin
          Inc(Num10);
        end;
      end;
    end;
    SetWindow(CentreCol - 37, 20, CentreCol + 38, ScreenRows - 2);
    WritReseClearWritRese;
    WritReseUpdateDial(ConnArea25, 0);
    WritReseClearWritRese;
    repeat
      LastKey := 0;                                                   { Check the keyboard input. }
      Num11 := ConnArea26;
      Value8 := 0;
      Value4 := Num10;
      DosUti28ReadTimeDosUti28(8);
      Inc(Num9);
      WriteHangup;
      if SetuArea50 <> 0 then
      begin
        ColoSeleUpdateColoSele14(2, 18, 'Private dialing enabled');
      end;
      OpenReset(Value4);
      if ConnArea20Index > 0 then
      begin
        Inc(Num10);
        while ((PWord(PbFiArea8View[Num10])^ = 0) or (PFields27(PbFiArea8View[Num10])^.v = 0)) and
(Longint(Num10)<=LogCArea3Index) do
        begin
          Inc(Num10);
        end;
        if Longint(Num10)>LogCArea3Index then
        begin
          Num10 := 1;
          while (PWord(PbFiArea8View[Num10])^ = 0) or (PFields27(PbFiArea8View[Num10])^.v = 0) do
          begin
            Inc(Num10);
          end;
          if ConnArea27 > 0 then
          begin
            Value8 := 1;
          end;
        end;
        if Longint(Num10)<=LogCArea3Index then
        begin
          ColoSeleUpdateColoSele14(17, 14, StriMessClearStriMess(PFields6(PbFiArea8View[Num10])^.v, 30));
        end;
      end
      else
      begin
        Value8 := 1;
      end;
      ColoSeleUpdateColoSele16(53, 2, CostArea21, 'Aborting in ');
      Value6 := 0;
      { Check the keyboard input. }
      while (Num11>DosUti28GetDosUti28(8)) and (ConnArea19 = 0) and (Value6 = 0) and (LastKey = 0) do
      begin
        if MousAsseGetMousAsse2 <> 0 then
        begin
          if KeyReady <> 0 then
          begin
            LastKey := GetDosUti27;
          end
          else if GetMousAsse <> 0 then
          begin
            LastKey := MousAsseGetMousAsse;                           { Check the keyboard input. }
            if LastKey = 60928 then
            begin
              if ConnArea23 <> 0 then
              begin
                LastKey := 27;
              end
              else
              begin
                LastKey := 13;
              end;
            end
            else if LastKey = 61184 then
            begin
              if SetuArea16 <= 14 then
              begin
                LastKey := 65;                                        { Check the keyboard input. }
              end
              else if SetuArea16 <= 21 then
              begin
                LastKey := 85;
              end
              else if SetuArea16 <= 27 then
              begin
                LastKey := 69;
              end
              else if SetuArea16 <= 34 then
              begin
                LastKey := 82;                                        { Check the keyboard input. }
              end
              else if SetuArea16 <= 47 then
              begin
                LastKey := 32;
              end
              else if SetuArea16 <= 61 then
              begin
                if ConnArea23 <> 0 then
                begin
                  LastKey := 27;                                      { Check the keyboard input. }
                end
                else
                begin
                  LastKey := 13;
                end;
              end
              else if ConnArea23 <> 0 then
              begin
                LastKey := 13;
              end
              else
              begin
                LastKey := 27;                                        { Check the keyboard input. }
              end;
            end;
          end;
          if ConnArea <> 0 then
          begin
            MousAsseUpdateMousAsse;
            MousAsseUpdateMousAsse3;
          end;
          case LastKey of
            315:
              begin
                SetupIntlUpdateSetupIntl9;
              end;
            292:
              begin
                TermKeysUpdateDirectory(SetuArea85, SwapMode);
              end;
            65, 97:
              begin
                if Num11 < 300 then
                begin
                  Inc(Num11, 15);
                end;
                LastKey := 0;                                         { Check the keyboard input. }
              end;
            69, 101:
              begin
                EntrUserUpdateEntrUser3(Value4, 0);
                WriteHangup;
              end;
            85, 117:
              begin
                if ConnArea20Index > 1 then
                begin
                  PWord(PbFiArea8View[Value4])^ := 0;
                  LastKey := 32;                                      { Check the keyboard input. }
                  Dec(ConnArea20);
                  if ConnArea20 = 0 then
                  begin
                    Num10 := EntrArea11;
                  end;
                end
                else if ConnArea20 = 1 then
                begin
                  PWord(PbFiArea8View[Value4])^ := 0;
                  LastKey := 27;                                      { Check the keyboard input. }
                end
                else
                begin
                  LastKey := 0;
                end;
              end;
            82, 114:
              begin
                Num10 := Value4;
                LastKey := 32;                                        { Check the keyboard input. }
              end;
            32, 13, 27:
              begin
              end;
          else
            LastKey := 0;
          end;
          if ConnArea <> 0 then
          begin
            UpdateMousAsse;
            MousAsseUpdateMousAsse15(CentreCol - 38, 18, CentreCol + 39, 18);
          end;
        end;
        ColoSeleUpdateColoSele16(66, 2, ModeArea44, StriMessGetStriMess(Num11 - DosUti28GetDosUti28(8), 3));
        if (ConnArea19 = 0) and (ClosArea157(WritArea15) <> 0) then
        begin
          CostArea99 := CostArea22;
          Temp5 := CursorCol;
          Num8 := OpCrtGetOpCrt10;
          SetWindow(CentreCol - 37, 20, CentreCol + 38, ScreenRows - 2);
          MoveCursor(Value9, Value10);                                { Position the cursor in the window. }
          DosUti28ReadTimeDosUti28(7);
          while (ClosArea157(WritArea15) <> 0) and (DosUti28GetDosUti28(7)<2) and (KeyReady = 0) do
          begin
            while GetWritRese(FileArea50) <> 0 do
            begin
              if SetuArea50 = 0 then
              begin
                Write(Chr(FileArea50));
              end;
            end;
            UpdateDosUti28(1);
          end;
          { Locate the text in the string. }
          if (Pos(ConnArea24, StriHelpGetStriHelp12(DownArea7Text)) <> 0) and (DosUti24GetDosUti249(WritArea15) <> 0) then
          begin
            ConnArea19 := 1;
            UpdateDosUti28(25);
          end;
          if ConnArea19 = 0 then
          begin
            for Idx2 := 1 to 6 do
            begin
              if (FidoArea5View2[Temp5].v <> 0) and (Pos(FidoArea5View[Temp5], StriHelpGetStriHelp12(DownArea7Text))
<> 0) then
              begin
                Value6 := Value9;
                if (ConnArea22 <> 0) and (ConnArea20 = 65535) then
                begin
                  TermKeysUpdateTermKeys8(FidoArea5View[Value6], 1);
                  LastKey := 4095;                                    { Check the keyboard input. }
                end;
              end;
            end;
            if Pos(TermKeysGetTermKeys19(ModeArea61), StriHelpGetStriHelp12(DownArea7Text)) <> 0 then
            begin
              LastKey := 13;
            end;
          end;
        end;
        WritReseGetWritRese4(ConnArea14, ConnArea15);
        TimeSlicUpdateTimeSlic;
      end;
      if ConnArea19 <> 0 then
      begin
        if ConnArea8Value = 0 then
        begin
          DosUti28ReadTimeDosUti28(1);
        end;
        CostArea99 := ModeArea44;
        ColoSeleUpdateColoSele14(17, 13, StriMessClearStriMess('Got carrier, determining connect speed', 61));
        DosUti28ReadTimeDosUti28(7);
        ConnStarWriteWrite(Value4);
        Addr := nil;
        Move(PFields28(PbFiArea8View[Value4])^.v, Value11, 3);        { Copy the data to the destination. }
        if (Total>0) and (ConnArea17<Total) then
        begin
          TermKeysUpdateTermKeys7('Connect baud only '+StriMessGetStriMess2(ConnArea17)+', minimum is '+
  StriMessGetStriMess2(Total)+
'. Press ESC to hangup now!');
          DosUti28ReadTimeDosUti28(6);
          while (KeyReady = 0) and (DosUti28GetDosUti28(6)<10) do
          begin
            ColoSeleUpdateColoSele14(3, 3, StriMessGetStriMess(10 - DosUti28GetDosUti28(6), 2));
          end;
          ColoSeleUpdateColoSele28;
          if KeyReady <> 0 then
          begin
            LastKey := GetDosUti27;                                   { Check the keyboard input. }
            if LastKey = 27 then
            begin
              DialogsUpdateCarrier2(1);
              Num10 := Value4;
              LastKey := 32;
              ConnArea19 := 0;
              Value8 := 0;
            end;
          end;
        end;
        if ConnArea19 <> 0 then
        begin
          if SetuArea49 <> 0 then
          begin
            WriteMemory(CentreCol - 39, 1, CentreCol + 40, 16, CostArea20, CostArea21, 0, 0, HostArea15, '');
            CostArea99 := CostArea21;
            ColoSeleUpdateColoSele14(4, 3, ('                       '#220'            '+
'          '#220#220#220#220'                       '));
            ColoSeleUpdateColoSele14(4, 4, ('  '#220#219#219#219#219#219#219#220'   '#220#219#219#219#219+
#219#219#220' '#219#219#219#220'   '#219#219#219' '#219#219#220+
'    '#219#219#219#222#219#219#219#219#219#219#219'  '#220+#219#219#219#219#219#219#220#223#219+
#219#219#219#219#219#219#219#219#220' '));
            ColoSeleUpdateColoSele14(4, 5, (' '#219#219#219#223'  '#223#219#219#219' '#219#219#219#223'  '+
#223#219#219#219#222#219#219#219#219+#220' '#219#219#219#221#219#219#219+
#219#220'  '#219#219#219#222#219#219#223'     '#219#219+#219#223'  '#223#219#219#221#223+
#223#223#219#219#219#223#223#223#223' '));
            ColoSeleUpdateColoSele14(4, 6, (' '#219#219#219'       '#222#219#219#221'   '+
  #222#219#219#221#219#219#219#223#219+
#219#220#222#219#219#221#219#219#219+#219#219#219#220#222#219#219#222#219+#219#220#220#220#219' '#222#219#219+
#221'          '#219#219#219#221'    '));
            ColoSeleUpdateColoSele14(4, 7, (' '#222#219#219#221'    '#220#220#222#219#219#221'   '+
#222#219#219#221#219#219#221' '#223+#219#219#219#219#219#221#219#219#219+
' '#223#219#219#219#219#219#222#219#219#219#223#223'  '#222#219#219+#221'    '#220#220'   '#222#219#219#219'     '));
            ColoSeleUpdateColoSele14(4, 8, ('  '#219#219#219#220#220#220#219#219#219#221#219#219#219#220#220#220+
#219#219#219' '#219#219#221'   '#223#219#219#219#221#219#219#221+
'   '#223#219#219#219#222#219#219#219#220' '#220#219' '#219#219+
#219#220#220#220#219#219#219'   '#222#219#219#219'     '));
            ColoSeleUpdateColoSele14(4, 9, ('   '#223#219#219#219#219#219#223'  '#223#219#219#219#219#219+
#219#223'  '#219#219#219'    '#222#219#219' '#219#219' '+'    '#222#219#219' '#219#219#219#219#219#219#219'  '#223+
#219#219#219#219#219#223'     '#219#219#221'     '));
            if SetuArea37 <> 0 then
            begin
              UpdateTransfer(1);
            end;
            DosUti28UpdateDosUti28(100);
            ColoSeleUpdateColoSele28;
          end
          else if SetuArea37 <> 0 then
          begin
            UpdateTransfer(1);
          end;
          LastKey := 4094;                                            { Check the keyboard input. }
        end;
      end;
      if (ConnArea19 = 0) and (LastKey = 0) then
      begin
        CostArea99 := ModeArea44;
        if Value6 = 0 then
        begin
          ColoSeleUpdateColoSele14(17, 13, StriMessClearStriMess('Time elapsed without connection', 61));
        end
        else
        begin
          ColoSeleUpdateColoSele14(17, 13, StriMessClearStriMess(FidoArea5View[Value6], 61));
        end;
        WritReseUpdateDial(ConnArea25, 0);
      end;
      if LastKey = 32 then                                            { Check the keyboard input. }
      begin
        WritReseUpdateDial(ConnArea25, 0);
        ColoSeleUpdateColoSele16(17, 13, ModeArea44, StriMessClearStriMess('Skipped', 61));
      end;
      if (ConnArea23 <> 0) and (LastKey = 13) or (ConnArea23 = 0) and (LastKey = 27) then
      begin
        ColoSeleUpdateColoSele16(17, 13, ModeArea44, StriMessClearStriMess('Hanging up', 61));
        WritReseUpdateDial(ConnArea25, 0);
        UpdateDosUti28(25);
        DialogsUpdateCarrier2(0);
        if ConnArea22 <> 0 then
        begin
          LastKey := 4095;                                            { Check the keyboard input. }
        end
        else
        begin
          LastKey := 4093;
        end;
      end;
      if (Value8 = 0) and (ConnArea19 = 0) and ((LastKey = 0) or (LastKey = 32)) then
      begin
        ColoSeleUpdateColoSele16(53, 2, CostArea21, 'Delaying for');
        DosUti28ReadTimeDosUti28(8);
        if ConnArea <> 0 then
        begin
          UpdateMousAsse;
          MousAsseUpdateMousAsse15(CentreCol - 4, 18, CentreCol + 6, 18);
        end;
        while (ClosArea102>DosUti28GetDosUti28(8)) and (MousAsseGetMousAsse2 = 0) do
        begin
          CostArea99 := ModeArea44;
          ColoSeleUpdateColoSele14(65, 2, StriMessGetStriMess(ClosArea102 - DosUti28GetDosUti28(8), 4));
          TimeSlicUpdateTimeSlic;
        end;
        if KeyReady <> 0 then
        begin
          LastKey := GetDosUti27;                                     { Check the keyboard input. }
          if LastKey = 292 then
          begin
            TermKeysUpdateDirectory(SetuArea85, SwapMode);
          end
          else if (LastKey = 27) or (LastKey = 13) then
          begin
            LastKey := 4093;
          end;
        end
        else if GetMousAsse <> 0 then
        begin
          LastKey := MousAsseGetMousAsse;                             { Check the keyboard input. }
          if LastKey = 60928 then
          begin
            if ConnArea23 <> 0 then
            begin
              LastKey := 27;
            end
            else
            begin
              LastKey := 13;
            end;
          end
          else if LastKey = 61184 then
          begin
            LastKey := 32;                                            { Check the keyboard input. }
          end;
        end;
      end;
      if (Value8 <> 0) and (LastKey < 4093) and (LastKey <> 27) and (LastKey <> 13) then
      begin
        ColoSeleUpdateColoSele16(53, 2, CostArea21, 'Pausing for ');
        DosUti28ReadTimeDosUti28(8);
        if ConnArea <> 0 then
        begin
          UpdateMousAsse;
          MousAsseUpdateMousAsse15(CentreCol - 4, 18, CentreCol + 6, 18);
        end;
        while (ConnArea27>DosUti28GetDosUti28(8)) and (MousAsseGetMousAsse2 = 0) do
        begin
          ColoSeleUpdateColoSele16(66, 2, ModeArea44, StriMessGetStriMess(ConnArea27 - DosUti28GetDosUti28(8), 3));
          WritReseGetWritRese4(ConnArea14, ConnArea15);
          TimeSlicUpdateTimeSlic;
        end;
        if KeyReady <> 0 then
        begin
          LastKey := GetDosUti27;                                     { Check the keyboard input. }
        end
        else if GetMousAsse <> 0 then
        begin
          LastKey := MousAsseGetMousAsse;
          if LastKey = 60928 then
          begin
            if ConnArea23 <> 0 then
            begin
              LastKey := 27;
            end
            else
            begin
              LastKey := 13;                                          { Check the keyboard input. }
            end;
          end
          else if LastKey = 61184 then
          begin
            LastKey := 32;
          end;
        end;
        if LastKey = 27 then
        begin
          LastKey := 4094;                                            { Check the keyboard input. }
        end;
      end;
    until (ConnArea19 <> 0) or (LastKey = 27) or (LastKey = 13) or (LastKey = 301) or (LastKey >= 4093) or (LastKey =
  4094);
    if (ConnArea19 <> 0) or (LastKey = 27) or (LastKey = 13) then
    begin
      ConnStarUpdateConnStar(Value4);
    end
    else
    begin
      WritArea59 := Value7;
    end;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele28;
  end;
  if ConnArea <> 0 then
  begin
    MousAsseUpdateMousAsse;
    MousAsseUpdateMousAsse3;
  end;
  UpdateConnStri(0);
  WritReseUpdateWritRese2(1);
  TermKeysUpdateTermKeys12;
end;

{$F+}
procedure UpdateTime(Arg: Word);
var
  Value3: Byte;
  Temp5: TByteArray3;
  Num8: Word;
  Value13: Byte;
  Num13: Word absolute Temp5;
begin
  if WritArea59 <> 0 then
  begin
    Value3 := 1;
    WritArea59 := 0;
  end
  else
  begin
    Value3 := 0;
  end;
  WriteMemory(CentreCol - 30, 4, CentreCol + 30, 19, CostArea20, CostArea21, 3, 2, HostArea15, ' Voice call ');
  ColoSeleUpdateColoSele22;
  if Arg = 0 then
  begin
    Num13 := 0;
  end
  else
  begin
    Num13 := EntrArea11;
  end;
  ColoSeleUpdateColoSele16(0, 9, CostArea20, #195+ClearStriMess(196, 59)+#180);
  ColoSeleUpdateColoSele14(12, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele11(12, 1, 12, 8, 179);
  ColoSeleUpdateColoSele14(12, 9, #193);
  ColoSeleUpdateColoSele16(2, 1, CostArea21, 'Human');
  ColoSeleUpdateColoSele14(2, 2, 'Number');
  ColoSeleUpdateColoSele14(2, 3, 'Time');
  ColoSeleUpdateColoSele14(2, 4, 'Time used');
  ColoSeleUpdateColoSele14(2, 5, WritArea112);
  ColoSeleUpdateColoSele14(2, 6, HostArea34);
  ColoSeleUpdateColoSele14(2, 7, 'Comments');
  DosUArea28 := 0;
  ColoSeleUpdateColoSele14(7, 11, 'Pick up phone then press space. Esc to abort');
  ColoSeleUpdateColoSele10(39, 11, 41, 11, ModeArea44);
  ColoSeleUpdateColoSele16(14, 1, CostArea22, PFields6(PbFiArea8View[Num13])^.v);
  ColoSeleUpdateColoSele14(14, 2, PFields16(PbFiArea8View[Num13])^.v);
  ColoSeleUpdateColoSele14(14, 7, PFields29(PbFiArea8View[Num13])^.v);
  ColoSeleUpdateColoSele14(14, 8, PFields30(PbFiArea8View[Num13])^.v);
  Num8 := ConnArea26;
  repeat
    ColoSeleUpdateColoSele16(7, 13, CostArea21, '(A)dd time, Timeout in     seconds');
    ColoSeleUpdateColoSele9(8, 13, ModeArea44);
    if DownArea6Value <> 1 then
    begin
      OpenReset(Num13);
    end;
    DosUti24UpdateDosUti2412(WritArea15);
    WritReseClearWritRese;
    DosUti28ReadTimeDosUti28(8);
    Num8 := ConnArea26;
    LastKey := 0;                                                     { Check the keyboard input. }
    Value13 := 0;
    while (Num8>DosUti28GetDosUti28(8)) and (Value13 = 0) and (LastKey = 0) do
    begin
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;
        case LastKey of
          292:
            begin
              TermKeysUpdateDirectory(SetuArea85, SwapMode);
            end;
          65, 97:
            begin
              if Num8 < 300 then
              begin
                Inc(Num8, 15);
              end;
              LastKey := 0;                                           { Check the keyboard input. }
            end;
        end;
      end;
      ColoSeleUpdateColoSele16(30, 13, ModeArea44, StriMessGetStriMess(Num8 - DosUti28GetDosUti28(8), 3));
      DosUti28ReadTimeDosUti28(7);
      while (ClosArea157(WritArea15) <> 0) and (DosUti28GetDosUti28(7)<2) and (KeyReady = 0) do
      begin
        while (GetWritRese(FileArea50) <> 0) and (DosUti28GetDosUti28(7)<3) do
        begin
          TimeSlicUpdateTimeSlic;
        end;
        UpdateDosUti28(1);
      end;
      { Locate the text in the string. }
      if Pos(ConnArea24, StriHelpGetStriHelp12(DownArea7Text)) <> 0 then
      begin
        TermKeysUpdateTermKeys8(ConnArea24, 1);
        Value13 := 255;
      end
      else
      begin
        for WritArea38Index := 1 to 6 do
        begin
          if (FidoArea5View2[WritArea38].v <> 0) and (Pos(FidoArea5View[WritArea38], StriHelpGetStriHelp12(
DownArea7Text)) <> 0) then
          begin
            Value13 := WritArea38Value;
            TermKeysUpdateTermKeys8(FidoArea5View[WritArea38], 1);
          end;
        end;
      end;
      WritReseGetWritRese4(ConnArea14, ConnArea15);
    end;
    if Value13 <> 255 then
    begin
      WritReseUpdateDial(ConnArea25, 0);
    end;
    if (LastKey <> 32) and (LastKey <> 27) then                       { Check the keyboard input. }
    begin
      ColoSeleUpdateColoSele16(7, 13, CostArea21, StriMessClearStriMess('Delaying in     seconds', 40));
      DosUti28ReadTimeDosUti28(8);
      while (ConnArea27>DosUti28GetDosUti28(8)) and (KeyReady = 0) do
      begin
        ColoSeleUpdateColoSele16(19, 13, ModeArea44, StriMessGetStriMess(ConnArea27 - DosUti28GetDosUti28(8), 3));
      end;
      LastKey := 0;
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;                                       { Check the keyboard input. }
      end;
      if LastKey <> 27 then
      begin
        LastKey := 0;
      end;
    end;
  until (LastKey = 27) or (LastKey = 32);
  ColoSeleUpdateColoSele16(7, 13, CostArea21, ClearStriMess(32, 40));
  if LastKey <> 27 then
  begin
    WritReseUpdateWritRese('Voice call  : '+PFields6(PbFiArea8View[Num13])^.v+', '+PFields16(
PbFiArea8View[Num13])^.v);
    ColoSeleUpdateColoSele14(7, 11, StriMessClearStriMess('Esc         Stop voice call', 48));
    ColoSeleUpdateColoSele14(7, 13, 'Return      Continue in Terminate');
    ColoSeleUpdateColoSele10(7, 11, 14, 13, ModeArea44);
    if ConnArea8Value = 0 then
    begin
      DosUti28ReadTimeDosUti28(1);
    end;
    SetStart(PFields16(PbFiArea8View[Num13])^.v, ClosArea109);
    if ConnArea11>0 then
    begin
      Inc(ConnArea5, ConnArea11);
      ConnArea11Ptr := nil;
    end;
    DownArea18Value := 0;
    ConnArea11Ptr := nil;
    WritArea34Value := 0;
    WritArea33Value := 1;
    ScrArea24Value := 0;
    WritArea28 := 0;
    WritArea29 := 0;
    ConnArea18 := 1;
    SetuArea9 := 0;
    while (SetuArea9 <> 27) and (SetuArea9 <> 13) and (ConnArea18 <> 0) do
    begin
      if ScrArea24<>DosUti28ReadTimeDosUti283 then
      begin
        ConnArea19 := 1;
        WritReseGetWritRese4(ConnArea14, ConnArea15);
        ConnArea19 := 0;
        CostArea99 := CostArea22;
        ColoSeleUpdateColoSele14(14, 3, DosUti28ReadTimeDosUti283);
        ColoSeleUpdateColoSele14(14, 4, GetDosUti28(1));
        KeysArea21 := WritReseGetWritRese3(DosUti28GetDosUti28(1));
        if (ConnArea28>0) and (KeysArea21>=ConnArea28) then
        begin
          CostArea99 := CostArea22 or 128;
        end
        else
        begin
          CostArea99 := CostArea22;
        end;
        ColoSeleUpdateColoSele14(14, 5, StriMessGetStriMess43(KeysArea21));
        if HostArea35<>0 then
        begin
          ColoSeleUpdateColoSele14(14, 6, StriMessGetStriMess43(KeysArea21 * HostArea35 div 1000));
        end;
        ScrArea24View := DosUti28ReadTimeDosUti283;
      end;
      TimeSlicUpdateTimeSlic;
      if KeyReady <> 0 then
      begin
        SetuArea9 := GetDosUti27;
        if DownArea6Value = 1 then
        begin
          DialogsUpdateMenu;
          SetuArea9 := 27;
        end;
        case SetuArea9 of
          27:
            begin
              DialogsUpdateCarrier2(1);
              SendArea := Num13;
              TermKeysUpdateTime(1, 0);
              Inc(PFields31(PbFiArea8View[Num13])^.v);
              if ConnArea22 <> 0 then
              begin
                LastKey := 4095;                                      { Check the keyboard input. }
              end;
            end;
          13:
            begin
              TermKeysUpdateTermKeys9('Press Alt-H to stop voice call and update costs', 61, 1);
            end;
        end;
      end;
    end;
    if SetuArea9 <> 13 then
    begin
      ConnArea18 := 0;
    end;
  end;
  ColoSeleUpdateColoSele28;
  if Value3 <> 0 then
  begin
    WritArea59 := 1;
  end;
  DosUArea28 := 0;
end;

{$F+}
procedure SetDial(Arg: Byte);
var
  Value3: Byte;
  Value4: Byte;
begin
  WriteMemory(CentreCol - 35, 5, CentreCol + 35, 11, CostArea20, CostArea21, 3, 2, HostArea15, ' Manual dialing ');
  CostArea99 := CostArea20;
  for WritArea38Index := 1 to 5 do
  begin
    ColoSeleUpdateColoSele14(21, WritArea38Value, #179);
  end;
  ColoSeleUpdateColoSele14(21, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(21, 6, Chr(CostArea4));
  ColoSeleUpdateColoSele16(2, 1, CostArea21, 'Dial modem number');
  ColoSeleUpdateColoSele14(2, 2, 'Dial voice number');
  ColoSeleUpdateColoSele14(2, 3, 'Search nodelist');
  ColoSeleUpdateColoSele14(2, 4, 'Nodelists');
  ColoSeleUpdateColoSele14(2, 5, 'Edit manual record');
  ColoSeleUpdateColoSele16(23, 1, CostArea22, PFields16(PbFiArea8Ptr)^.v);
  ColoSeleUpdateColoSele14(23, 2, PFields16(PbFiArea8Ptr)^.v);
  PFields5(PbFiArea8Ptr)^.v := 0;
  PFields32(PbFiArea8Ptr)^.v := WritArea94;
  ProtArea3 := 1;
  ClosArea149 := 0;
  ClosArea151Value := 0;
  PFields22(PbFiArea8Ptr)^.v := 1;
  repeat
    DosUti26UpdateDosUti2611('PHONEBOO.HLP', '^hM^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 5, ProtArea3, CostArea23, 1, 20, 0);
    if LastKey = 13 then
    begin
      case ProtArea3 of
        1..2:
          begin
            SetuArea9 := WritReseGetWritRese2(23, ProtArea3, 25, PFields33(PbFiArea8Ptr)^.v);
            LastKey := 0;
            if (SetuArea9 <> 27) and (PFields27(PbFiArea8Ptr)^.v <> 0) then
            begin
              if Arg = 0 then
              begin
                TermKeysUpdateTermKeys8('You cannot call from here', 1);
              end
              else if ProtArea3 = 1 then
              begin
                LastKey := 57344;                                     { Check the keyboard input. }
              end
              else
              begin
                LastKey := 57345;
              end;
            end;
          end;
        3:
          begin
            CostArea := 1;
            SetuArea9 := WritReseGetWritRese2(31, 3, 38, ClosArea149View);
            CostArea := 0;
            ClosArea149View := StriHelpGetStriHelp12(ClosArea149Text);
            if (SetuArea9 <> 27) and (ClosArea149 <> 0) then
            begin
              LogCAreaValue := TermKeysGetTermKeys8(ClosArea149View, ModeArea71View3[ClosArea113].v);
              ColoSeleUpdateColoSele16(31, 3, CostArea22, StriMessClearStriMess(ClosArea149Text, 38));
              ClosArea71 := FileMode;
              FileMode := 192;
              Value4 := 1;
              ColoSeleUpdateColoSele14(23, 3, StriMessGetStriMess2(Value4));
              repeat
                ClosArea72 := 0;
                if (Length(FindTermKeys(Value4)) <> 0) and (ModeArea72View[Value4].v <> 0) then
                begin
                  Assign(LogCArea20, FindTermKeys(Value4));           { Associate the file with its DOS name. }
                  SetTextBuf(LogCArea20, SetuArea110Value, 4096);
                  {$I-}Reset(LogCArea20);
                  KeysArea22 := IOResult;
                  if KeysArea22 = 0 then
                  begin
                    ColoSeleUpdateColoSele14(23, 3, StriMessGetStriMess2(Value4));
                    DownArea23 := 0;
                    WritArea41Ptr := nil;
                    LastKey := 0;
                    ClosArea72 := 0;
                    {$I+}while (Byte(Eof(LogCArea20)) = 0) and (LastKey <> 27) and (ClosArea72 = 0) do
                    begin
                      if WritArea41 mod 100=0 then
                      begin
                        ColoSeleUpdateColoSele14(25, 3, StriMessGetStriMess(WritArea41, 5));
                        if KeyReady <> 0 then
                        begin
                          LastKey := GetDosUti27;                     { Check the keyboard input. }
                        end;
                      end;
                      ReadTermKeys(0);
                      if LogCArea2 <> 0 then
                      begin
                        if LogCAreaValue <> 0 then
                        begin
                          if (TermKeysGetTermKeys10 <> 0) and (LogCArea2 <> 0) then
                          begin
                            ClosArea72 := 1;
                          end;
                        end
                        else if Pos(ClosArea149Text, StriHelpGetStriHelp12(LogCArea2Text)) <> 0 then
                        begin
                          ClosArea72 := 1;
                        end;
                      end;
                      if ClosArea72 <> 0 then
                      begin
                        ClosArea152 := Word(StriMessGetStriMess5(KeysArea15));
                        ClosArea153 := Word(StriMessGetStriMess5(ClosArea67));
                        ClosArea154 := Word(StriMessGetStriMess5(ClosArea68));
                        ClosArea155 := Word(StriMessGetStriMess5(ClosArea69));
                        CostArea9 := 89;
                        ModeArea27 := 78;
                        { Extract the required part of the string. }
                        WritArea38 := DialogsGetDialogs13(Copy(TermKeysGetTermKeys9(ClosArea152View)+', '+Copy(
  StriMessGetStriMess13(StriMessGetStriMess31(LogCArea2Text, 5), [95],
32), 1, 35)+', '+Copy(StriMessGetStriMess13(StriMessGetStriMess31(LogCArea2Text, 3), [95], 32), 1, 30), 1, ScreenCols -
  10), 'Yes', 'No', 'Exit', 3, 1);
                        case WritArea38 of
                          1:
                            begin
                              LastKey := 13;
                            end;
                          2:
                            begin
                              ClosArea72 := 0;
                            end;
                          3:
                            begin
                              LastKey := 27;                          { Check the keyboard input. }
                              ClosArea72 := 0;
                            end;
                        end;
                      end;
                    end;
                    {$I-}Close(LogCArea20);
                    KeysArea22 := IOResult;
                    ColoSeleUpdateColoSele14(25, 3, StriMessGetStriMess(WritArea41, 5));
                    CostArea99 := CostArea22;
                    if ClosArea72 <> 0 then
                    begin
                      { Extract the required part of the string. }
                      ClosArea149View := Copy(StriMessGetStriMess13(StriMessGetStriMess31(LogCArea2Text, 3), [95], 32), 1,
  30);
                      ClosArea151 := Copy(StriMessGetStriMess13(StriMessGetStriMess31(LogCArea2Text, 6), [95], 32), 1,
  25);
                      PFields22(PbFiArea8Ptr)^.v := ClosArea115;
                      if TermKeysGetTermKeys7(ClosArea151, Value3) <> 0 then
                      begin
                        Delete(ClosArea151, 1, CostArea70View3[Value3].v);
                        ClosArea151 := CostArea72View[Value3]+ClosArea151;
                      end
                      else
                      begin
                        ClosArea151 := ModeArea55+ClosArea151;
                      end;
                      for WritArea38Index := 1 to 2 do
                      begin
                        ColoSeleUpdateColoSele14(23, WritArea38Value, StriMessClearStriMess(Copy(ClosArea151, 1, 30),
  30));
                      end;
                      { Extract the required part of the string. }
                      ClosArea149View := Copy(StriMessGetStriMess13(StriMessGetStriMess31(LogCArea2Text, 3)+', '+
  StriMessGetStriMess31(LogCArea2Text, 5), [95], 32), 1, 39);
                      ColoSeleUpdateColoSele14(31, 3, StriMessClearStriMess(Copy(ClosArea149Text, 1, 38), 38));
                      PFields34(PbFiArea8Ptr)^.v := ClosArea149Text;
                      PFields33(PbFiArea8Ptr)^.v := ClosArea151;
                    end
                    else
                    begin
                      ColoSeleUpdateColoSele14(31, 3, StriMessClearStriMess('No luck', 38));
                    end;
                  end
                  else
                  begin
                    TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
                  end;
                end;
                Inc(Value4);
              { Check the keyboard input. }
              until (ClosArea72 <> 0) or (Value4 > 8) or (LastKey = 27);
              LastKey := 0;
              FileMode := ClosArea71;
            end;
            LastKey := 0;
          end;
        4:
          begin
            FindSetup;
          end;
        5:
          begin
            PFields32(PbFiArea8Ptr)^.v := WritArea94;
            EntrUserUpdateEntrUser3(0, 0);
            WritArea94 := PFields32(PbFiArea8Ptr)^.v;
            LastKey := 0;                                             { Check the keyboard input. }
          end;
      end;
    end;
  until (LastKey = 27) or (LastKey >= 57344);
  ColoSeleUpdateColoSele28;
  if LastKey = 57344 then
  begin
    ConnStarUpdateConnStar3(0);
  end
  else if LastKey = 57345 then
  begin
    UpdateTime(0);
  end;
end;

end.
