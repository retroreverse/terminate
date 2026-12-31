{ File and resource handling. }
{$G+,A+}
unit ClosRes7;
interface
uses TTypes, TermVars, Dos, TermCnst, Dialogs, DosUti29, CounCode, FileText, PbFiles, TermKeys, ClosRe10, ConnStri,
  DosUti26, ColoSele, DosUti28, TermMain, DosUti27, StriMess, StriHelp, OpCrt;
type
  TItem = record v: Byte; x: array[1..46] of Byte end;
  TItems = array[0..1381] of TItem;
  PByte = ^Byte;
  TFields = record x: array[1..22] of Byte; v: Longint end;
  TFields2 = record x: array[1..26] of Byte; v: Longint end;
  TFields3 = record x: array[1..2] of Byte; v: Word end;
  TFields4 = record x: array[1..4] of Byte; v: Word end;
  TFields5 = record x: array[1..6] of Byte; v: Word end;
  TItem2 = record v: Byte; x: array[1..20] of Byte end;
  TItems2 = array[1..3094] of TItem2;
  TFields6 = record x: array[1..20] of Byte; v: TItems2 end;
  PFields = ^TFields6;
  TItem3 = record v: Word; x: array[1..19] of Byte end;
  TItems3 = array[1..3095] of TItem3;
  PFields2 = ^TItems3;
  TFields7 = record x: array[1..2] of Byte; v: TItems3 end;
  PFields3 = ^TFields7;
  TFields8 = record x: array[1..4] of Byte; v: TItems3 end;
  PFields4 = ^TFields8;
  TItems4 = array[1..3094] of TItem3;
  TFields9 = record x: array[1..6] of Byte; v: TItems4 end;
  PFields5 = ^TFields9;
  TFields10 = record x: array[1..12] of Byte; v: TItems4 end;
  PFields6 = ^TFields10;
  TItem4 = record v: Longint; x: array[1..17] of Byte end;
  TItems5 = array[1..3094] of TItem4;
  TFields11 = record x: array[1..14] of Byte; v: TItems5 end;
  PFields7 = ^TFields11;
  TFields12 = record x: array[1..18] of Byte; v: TItems2 end;
  PFields8 = ^TFields12;
  TItems6 = array[1..3094] of TStr20;
  TFields13 = record x: array[1..8] of Byte; v: TItems6 end;
  PFields9 = ^TFields13;
  TItems7 = array[0..64999] of Byte;
  TFields14 = record x: array[1..19] of Byte; v: TItems2 end;
  PFields10 = ^TFields14;
  TItem5 = record v: TByteArray8; x: array[1..13] of Byte end;
  TItems8 = array[1..3095] of TItem5;
  PFields11 = ^TItems8;
  TFields15 = record x: array[1..10] of Byte; v: Byte end;
  TItems9 = array[1..3095] of TItem2;
  PFields12 = ^TItems9;
  TItem6 = record v: TStr3; x: array[1..17] of Byte end;
  TItems10 = array[1..3094] of TItem6;
  TFields16 = record x: array[1..8] of Byte; v: TItems10 end;
  PFields13 = ^TFields16;
  TFields17 = record x: array[1..21] of Byte; v: Byte end;
  TFields18 = record x: array[1..30] of Byte; v: String end;
  TFields19 = record x: array[1..30] of Byte; v: Byte end;
  TFields20 = record x: array[1..40] of Byte; v: Byte end;
  TItems11 = array[1..3095] of TByteArray21;
  PFields14 = ^TItems11;
  TItems12 = array[1..6500] of TByteArray10;
  PFields15 = ^TItems12;
  TFields21 = record x: array[1..1] of Byte; v: Word end;
  TFields22 = record x: array[1..5] of Byte; v: Byte end;
  TFields23 = record x: array[1..6] of Byte; v: Longint end;
  TItems13 = array[0..16249] of TStr3;
  TItems14 = array[0..7221] of TStr8;
  TItem7 = record v: Byte; x: array[1..8] of Byte end;
  TItems15 = array[0..7221] of TItem7;
  TItem8 = record v: Byte; x: array[1..51] of Byte end;
  TItems16 = array[0..1249] of TItem8;
  TItems17 = array[0..1249] of TStr51;
  TFields24 = record x: array[1..8] of Byte; v: Word end;
  TFields25 = record x: array[1..10] of Byte; v: Word end;
  TFields26 = record x: array[1..1] of Byte; v: Byte end;
  TFields27 = record x: array[1..33] of Byte; v: String end;
  TItems18 = array[0..16249] of Pointer;
  PFields16 = ^TFields27;
  TFields28 = record x: array[1..78] of Byte; v: String end;
  PFields17 = ^TFields28;
  TFields29 = record x: array[1..10] of Byte; v: TItems2 end;
  PFields18 = ^TFields29;
  TFields30 = record x: array[1..9] of Byte; v: TItems2 end;
  PFields19 = ^TFields30;
  TItem9 = record v: Word; x: array[1..219] of Byte end;
  TItems19 = array[0..293] of TItem9;
  TFields31 = record x: array[1..13] of Byte; v: Longint end;
var
  PhonArea18Text: String absolute PhonArea18;
  SetuArea9Index: Integer absolute SetuArea9;
  DosStatus: Word absolute DosError;                              { DOS result code }
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  DownArea21Word: Word absolute DownArea21;
  LogCArea2Text: String absolute LogCArea2;
  NodeMasksValue: Byte absolute NodeMasks;
  ImpoArea5Value: Byte absolute ImpoArea5;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  ClosArea143Text: String absolute ClosArea143;
  LogCAreaValue: Byte absolute LogCArea;
  ClosArea149View: TStr79 absolute ClosArea149;
  ClosArea149Text: String absolute ClosArea149;
  SetuArea110Value: Byte absolute SetuArea110;
  LogCArea20Value: Byte absolute LogCArea20;
  KeysArea15View: TStr8 absolute KeysArea15;
  ClosArea67View: TStr8 absolute ClosArea67;
  LogCArea20View: TFile absolute LogCArea20;
  WritArea41Ptr: Pointer absolute WritArea41;
  WritArea43Ptr: Pointer absolute WritArea43;
  KeysArea14Value: Byte absolute KeysArea14;
  WritArea43Value: Byte absolute WritArea43;
  WritArea38Index: Integer absolute WritArea38;
  SetuArea9Value: Byte absolute SetuArea9;
  ClosArea152Value: Byte absolute ClosArea152;
  ClosArea146View: TStr79 absolute ClosArea146;
  ClosArea146Text: String absolute ClosArea146;
  ClosArea152View: TByteArray8 absolute ClosArea152;
  ClosArea86View: TStr8 absolute ClosArea86;
  WritArea38Value: Byte absolute WritArea38;
  ClosArea119Value: Byte absolute ClosArea119;
  AllCharsView: TSet32 absolute AllChars;
  ClosArea68Value: Byte absolute ClosArea68;
  ClosArea120Value: Byte absolute ClosArea120;
  ClosArea150Value: Byte absolute ClosArea150;
  LogCArea3Index: Integer absolute LogCArea3;
  KeysArea40Value: Byte absolute KeysArea40;
  PbSeArea412Value: Byte absolute PbSeArea412;
  PbSeArea413Value: Byte absolute PbSeArea413;
  PbSeArea414Value: Byte absolute PbSeArea414;
  ModeArea55Value: Byte absolute ModeArea55;
  KeysArea30Text: String absolute KeysArea30;
  DownArea23Text: String absolute DownArea23;
  PbSeArea403File: Text absolute PbSeArea403;
  PbSeArea403View: TFile absolute PbSeArea403;
  FidoArea3Value: Byte absolute FidoArea3;
  ModeArea72View: TItems absolute ModeArea72;
  ModeArea73View3: TItems absolute ModeArea73;
  ClosArea143View: TItems7 absolute ClosArea143;
  MonthAbbrevView: TItems13 absolute MonthAbbrev;
  CostArea74View2: TItems14 absolute CostArea74;
  PbSeArea379View: TItems15 absolute PbSeArea379;
  PbSeArea380View: TItems15 absolute PbSeArea380;
  CostArea70View3: TItems16 absolute CostArea70;
  CostArea72View: TItems17 absolute CostArea72;
  CostArea71View: TItems17 absolute CostArea71;
  PbFiArea8View: TItems18 absolute PbFiArea8;
  ModeArea52View: TItems17 absolute ModeArea52;
  ModeArea71View3: TItems19 absolute ModeArea71;
procedure UpdateClosRes7(Arg: Byte);
function GetClosRes7(Arg: Word): String;
function ClosRes7GetClosRes7(Arg: TByteArray8): TStr79;
function ClosRes7GetClosRes72(Arg: TByteArray8): TStr79;
procedure ClosRes7UpdateClosRes7(Arg: Byte);
function ClosRes7GetClosRes73: Byte;
procedure ClosRes7UpdateClosRes73(Arg: Byte);
function GetAddress(Arg2: String; Arg: String): Byte;
function ClosRes7GetClosRes77(Arg3: Word; Arg4: Word; Arg2: Byte; var Arg): Byte;
function ClosRes7GetClosRes78(var Arg5; var Arg6; var Arg7; var Arg8; Arg9: Byte; Arg10: String; Arg11: Word; var Arg12;
  var Arg3; var Arg2; var Arg): Byte;
procedure ClosRes7SetClose;
procedure ClosRes7UpdateClosRes74;
procedure ClosRes7UpdateClosRes75;
implementation

{$F+}
procedure UpdateClosRes7(Arg: Byte);
var
  Temp: TByteArray18;
  Num: TFile;
  Temp2: Longint;
  Value: Byte;
  Num2: TByteArray5;
  Temp3: TFile;
  Temp4: TByteArray44;
  Value2: Byte;
  Temp5: TStr80;
  Temp6: Text;
  Temp7: TByteArray254;
  Value3: Byte;
  Value4: Byte;
  TextBuf: String;
  Addr: Pointer;
  Num3: Word;
  Value5: Byte;
  Temp8: TByteArray5;
  Temp9: TByteArray4;
  Temp10: Word;
  Temp11: Word;
  Num4: Word;
  Num5: Word;
  Num6: Word;
  Total: Longint;
  Total2: Longint;
  Temp12: TFileB absolute Num;
  Value6: Byte absolute Temp;
  Value7: Byte absolute Num3;
  Temp13: TByteArray43 absolute Temp4;
  Temp14: TFields31 absolute Temp;
  Temp15: TFields absolute Temp4;
  Temp16: TFields2 absolute Temp4;
  Addr2: Pointer absolute Total;
  Idx: Integer absolute Num3;
  Temp17: TStr79 absolute Temp5;
  Value8: Byte absolute Temp5;
  Temp18: TStr12 absolute Temp;
  Temp19: Word absolute Temp9;
  TextBuf2: String absolute Value4;
  Value9: Byte absolute Num2;
  Temp20: TFields21 absolute Num2;
  Total3: Longint absolute Temp8;
  Temp21: TFileB absolute Temp3;
  Value10: Byte absolute Temp6;
  {$F+}
  procedure ClosRes7CloseClose;
  begin
    Value4 := 0;
    while (Value4 = 0) and (Byte(Eof(Temp6)) = 0) do                  { Check for the end of the file. }
    begin
      Total3 := FileTextGetFileText7(Value10);
      ReadLn(Temp6, TextBuf2);
      KeysArea22 := IOResult;
      if (Value4 <> 0) and (Value3 in [37, 59]) then
      begin
        Value4 := 0;
      end;
    end;
  end;

begin
  if MaxAvail<10000 then                                              { Check the largest free heap block. }
  begin
    Exit;
  end;
  Assign(Num, PhonArea18Text+'TER-NODE.INC');
  Assign(Temp3, PhonArea18Text+'TER-NODE.IDX');
  Value2 := Arg;
  Reset(Num, 17);
  if IOResult <> 0 then
  begin
    Value2 := 1;
  end
  else
  begin
    Num3 := 0;
    for SetuArea9Index := 1 to 8 do
    begin
      if (ModeArea72View[SetuArea9].v <> 0) and (ModeArea73View3[SetuArea9].v <> 0) then
      begin
        Inc(Num3);
      end;
    end;
    if Num3 = 0 then
    begin
      {$I+}Close(Num);
      Exit;
    end;
    if Num3<>FileSize(Num) then                                       { Get the file length in records. }
    begin
      Value2 := 1;
    end
    else
    begin
      Num3 := 0;
      while (Byte(Eof(Num)) = 0) and (Value2 = 0) and (Num3 <= 8) do
      begin
        Inc(Num3);
        if ModeArea72View[Num3].v <> 0 then
        begin
          {$I-}Read(Temp12, Value6);
          if IOResult <> 0 then                                       { Check the file operation. }
          begin
            Value2 := 1;
          end
          else
          begin
            FindFirst(FindTermKeys(Value7), 32, SearchRec(Temp13));
            if (DosStatus <> 0) or (Temp14.v<>Temp15.v) then
            begin
              Value2 := 1;
            end;
          end;
        end;
      end;
    end;
    {$I+}Close(Num);
  end;
  { Start the directory search. }
  FindFirst(PhonArea18Text+'TER-NODE.IDX', 32, SearchRec(Temp13));
  if (DosStatus <> 0) or (Temp16.v=0) then
  begin
    Value2 := 1;
  end;
  if Value2 <> 0 then
  begin
    WriteMemory(CentreCol - 30, 2, CentreCol + 30, 23, InfoArea7, InfoArea8, 1, 0, ScrArea30, ' Compiling nodelists ');
    DosUti28ReadTimeDosUti28(6);
    {$I-}Erase(Num);
    if IOResult = 0 then                                              { Check the file operation. }
    begin
    end;
    Erase(Temp3);
    if IOResult = 0 then
    begin
    end;
    Rewrite(Num, 17);
    if IOResult = 0 then
    begin
      Rewrite(Temp3, 10);                                             { Start a new file. }
      if IOResult <> 0 then
      begin
        {$I+}Close(Num);
      end
      else
      begin
        GetMem(Addr, 8192);
        Num4 := 0;
        Num5 := 0;
        Num6 := 0;
        Addr2 := nil;
        for Idx := 1 to 8 do
        begin
          Temp17 := FindTermKeys(Value7);
          if (ModeArea72View[Num3].v <> 0) and (Value8 <> 0) then
          begin
            Assign(Temp6, Temp5);                                     { Associate the file with its DOS name. }
            SetTextBuf(Temp6, PByte(Addr)^, 8192);
            {$I-}Reset(Temp6);
            if IOResult = 0 then
            begin
              {$I+}WriteLn(#10#13' '#254' Compiling: ', Temp5);
              Temp18 := ClosRe10GetClosRe10(Temp5);
              FindFirst(Temp5, 32, SearchRec(Temp13));
              Temp14.v := Temp15.v;
              Write(Temp12, Value6);
              Temp19 := 0;
              Temp10 := 0;
              Temp11 := 0;
              Value5 := 1;
              repeat
                ClosRes7CloseClose;
                if (KeysArea22 = 0) and (Value4 <> 0) then
                begin
                  if Value3 = 44 then
                  begin
                    Inc(Total);
                  end
                  else
                  begin
                    TextBuf := StriHelpGetStriHelp12(StriMessGetStriMess31(TextBuf2, 1));
                    if TextBuf='ZONE' then
                    begin
                      Value5 := 1;
                      Temp19 := Word(StriMessGetStriMess5(StriMessGetStriMess31(TextBuf2, 2)));
                      FillChar(Value9, 10, 0);                        { Initialise the work area. }
                      Value9 := 0;
                      Temp20.v := Temp19;
                      Value := Value7;
                      Temp2 := Total3;
                      Write(Temp21, Value9);
                      Inc(Num4);
                      FillChar(Value9, 10, 0);
                      Value9 := 2;
                      Temp20.v := Temp19;
                      Value := Value7;
                      Temp2 := Total3;
                      Write(Temp21, Value9);                          { Send the next part of the output. }
                      Inc(Num6);
                      WriteLn;
                    end
                    else if TextBuf='REGION' then
                    begin
                      Value5 := 1;
                      Temp10 := Word(StriMessGetStriMess5(StriMessGetStriMess31(TextBuf2, 2)));
                      FillChar(Value9, 10, 0);
                      Value9 := 1;
                      Temp20.v := Temp10;
                      Value := Value7;
                      Temp2 := Total3;
                      Write(Temp21, Value9);                          { Send the next part of the output. }
                      Inc(Num5);
                    end
                    else if TextBuf='HOST' then
                    begin
                      Value5 := 1;
                      Temp11 := Word(StriMessGetStriMess5(StriMessGetStriMess31(TextBuf2, 2)));
                      FillChar(Value9, 10, 0);
                      Value9 := 2;
                      Temp20.v := Temp11;
                      Value := Value7;
                      Temp2 := Total3;
                      Write(Temp21, Value9);                          { Send the next part of the output. }
                      Inc(Num6);
                    end;
                    if Value5 <> 0 then
                    begin
                      Write(#13' Zone: ', Temp19: 3, '   Region: ', Temp10: 4, '   Net: ', Temp11: 6);
                      Value5 := 0;
                    end;
                  end;
                end;
                if KeyReady <> 0 then
                begin
                  LastKey := GetDosUti27;                             { Check the keyboard input. }
                end;
                if (KeysArea22 <> 0) or (LastKey = 27) then
                begin
                  Num3 := 8;
                end;
              until (Byte(Eof(Temp6)) <> 0) or (LastKey = 27);
              {$I-}Close(Temp6);
              {$I+}WriteLn;
            end
            else
            begin
              ModeArea72View[Num3].v := 0;
              { Finish the output line. }
              WriteLn(#13#10' '#254' Cannot open '+Temp5+', disabling use');
            end;
          end;
        end;
        WriteLn(#13#10' Totals: Zones: ', Num4, '  Regions: ', Num5, '  Nets: ', Num6, '  Nodes: ', Total);
        FreeMem(Addr, 8192);
        KeysArea22 := IOResult;
        {$I-}Close(Num);
        Close(Temp3);
        Total2 := DosUti28GetDosUti28(6);
        if Total2=0 then
        begin
          Total2 := 1;
        end;
        {$I+}WriteLn(#10, ' ', Total2, ' seconds used. ', (Num4 + (Num6 + Total + Num5)) div Total2, ' lines/second');
        DosUti28UpdateDosUti28(500);
        DosUti26UpdateDosUti2610;
        LastKey := 0;                                                 { Check the keyboard input. }
        ColoSeleUpdateColoSele28;
      end;
    end;
  end;
end;

{$F+}
function GetClosRes7(Arg: Word): String;
begin
  if Arg = ClosArea107 then
  begin
    GetClosRes7 := StriMessGetStriMess23(FExpand(ClosArea114));
  end
  else
  begin
    { Extract the required part of the string. }
    GetClosRes7 := StriMessGetStriMess23(StriMessGetStriMess24(FExpand(ClosArea114))+'.'+Copy(DosUti29GetDosUti292(Arg),
  2, 3));
  end;
end;

{$F+}
function ClosRes7GetClosRes7(Arg: TByteArray8): TStr79;
var
  Dispatch21: TStr79;
  Num7: Word absolute Arg;
  Temp22: TFields3 absolute Arg;
  Temp23: TFields4 absolute Arg;
  Temp24: TFields5 absolute Arg;
begin
  if Num7 = ClosArea107 then
  begin
    Dispatch21 := StriMessGetStriMess23(FExpand(ClosArea114));
  end
  else
  begin
    { Extract the required part of the string. }
    Dispatch21 := StriMessGetStriMess23(StriMessGetStriMess24(FExpand(ClosArea114))+'.'+Copy(DosUti29GetDosUti292(Num7),
  2, 3));
  end;
  Dispatch21 := Dispatch21+DosUti29GetDosUti292(Temp22.v)+DosUti29GetDosUti292(Temp23.v);
  if Temp24.v <> 0 then
  begin
    Dispatch21 := Dispatch21+'.PNT\0000'+DosUti29GetDosUti292(Temp24.v);
  end;
  Dispatch21 := Dispatch21+'.';
  ClosRes7GetClosRes7 := Dispatch21;
end;

{$F+}
function ClosRes7GetClosRes72(Arg: TByteArray8): TStr79;
var
  Dispatch21: TStr79;
  Num7: Word absolute Arg;
  Temp24: TFields5 absolute Arg;
  Temp22: TFields3 absolute Arg;
  Temp23: TFields4 absolute Arg;
begin
  if Num7 = ClosArea107 then
  begin
    Dispatch21 := StriMessGetStriMess23(FExpand(ClosArea114));
  end
  else
  begin
    { Extract the required part of the string. }
    Dispatch21 := StriMessGetStriMess23(StriMessGetStriMess24(FExpand(ClosArea114))+'.'+Copy(DosUti29GetDosUti292(Num7),
  2, 3));
  end;
  if Temp24.v <> 0 then
  begin
    Dispatch21 := Dispatch21+DosUti29GetDosUti292(Temp22.v)+DosUti29GetDosUti292(Temp23.v)+'.PNT\';
  end;
  ClosRes7GetClosRes72 := Dispatch21;
end;

{$F+}
procedure ClosRes7UpdateClosRes7(Arg: Byte);
var
  Value11: Byte;
  Value12: Byte;
  Value13: Byte;
  Temp25: TByteArray1;
begin
  if Arg <> 0 then
  begin
    Value13 := 0;
    Value11 := ScreenRows - 2;                                        { Allow for the current screen height. }
    Value12 := 2;
  end
  else
  begin
    Value13 := 1;
    Value12 := 21;
    Value11 := 14;
    ColoSeleUpdateColoSele12(21, 2, ScreenCols - 2, 15, InfoArea8, 32);
  end;
  CostArea99 := InfoArea8;
  DownArea21Word := ClosArea84;
  if Value11 < DownArea21Word then
  begin
    DownArea21Word := Value11;
  end;
  for SetuArea9 := 1 to DownArea21Word do
  begin
    if PFields(ClosArea83)^.v[SetuArea9].v <> 0 then
    begin
      ColoSeleUpdateColoSele14(Value12 + 1, Value13 + SetuArea9, 'Manual');
    end
    else
    begin
      ColoSeleUpdateColoSele14(Value12, Value13 + SetuArea9, StriMessGetStriMess(PFields2(ClosArea83)^[SetuArea9].v, 4)+
  ':'+StriMessGetStriMess2(
PFields3(ClosArea83)^.v[SetuArea9].v)+'/'+StriMessGetStriMess2(PFields4(ClosArea83)^.v[SetuArea9].v)+'.'+
StriMessGetStriMess2(PFields5(ClosArea83)^.v[SetuArea9].v));
    end;
    ColoSeleUpdateColoSele14(Value12 + 28, Value13 + SetuArea9, StriMessGetStriMess(PFields6(ClosArea83)^.v[SetuArea9].v,
  5));
    ColoSeleUpdateColoSele14(Value12 + 34, Value13 + SetuArea9, StriMessGetStriMess11(PFields7(
  ClosArea83)^.v[SetuArea9].v, 11));
    LogCArea2Text := #250#250#250#250#250#250#250;
    if PFields8(ClosArea83)^.v[SetuArea9].v and ClosArea39 = ClosArea39 then
    begin
      CostArea8 := 73;
    end;
    if PFields8(ClosArea83)^.v[SetuArea9].v and ClosArea37 = ClosArea37 then
    begin
      ImpoArea2 := 82;
    end;
    if PFields8(ClosArea83)^.v[SetuArea9].v and ClosArea35 = ClosArea35 then
    begin
      ImpoArea3 := 67;
    end;
    if PFields8(ClosArea83)^.v[SetuArea9].v and ClosArea36 = ClosArea36 then
    begin
      ClosArea73 := 72;
    end;
    if PFields8(ClosArea83)^.v[SetuArea9].v and ClosArea34 = ClosArea34 then
    begin
      InitArea := 70;
    end;
    if PFields8(ClosArea83)^.v[SetuArea9].v and NodeMasksValue = NodeMasksValue then
    begin
      ImpoArea4 := 68;
    end;
    if Copy(PFields9(ClosArea83)^.v[SetuArea9], 2, 2)='UT' then       { Extract the required part of the string. }
    begin
      ImpoArea5Value := 77;
    end;
    ColoSeleUpdateColoSele14(Value12 + 49, Value13 + SetuArea9, LogCArea2Text);
  end;
  if Arg = 0 then
  begin
    if ClosArea84 > 14 then
    begin
      ColoSeleUpdateColoSele16(78, 15, ScrArea30, #25);
    end;
  end
  else if ClosArea84 > ScreenRows - 2 then
  begin
    ColoSeleUpdateColoSele16(58, ScreenRows - 2, ScrArea30, #25);
  end;
end;

{$F+}
function ClosRes7GetClosRes73: Byte;
var
  Value12: Byte;
  Value13: Byte;
begin
  ClosRes7GetClosRes73 := 0;
  Value12 := 1;
  Value13 := ClosArea84;
  if Value13 > 14 then
  begin
    if Value13 > ScreenRows - 2 then                                  { Allow for the current screen height. }
    begin
      Value13 := ScreenRows - 2;
    end;
    WriteMemory(21, 1, ScreenCols, Value13 + 2, CostArea20, ScrArea30, 3, 0, HostArea15, '');
    ClosRes7UpdateClosRes7(1);
    SetuArea9 := DosUti26ClearDosUti26(1, Value13, Value12, CostArea23, 1, 0, 0);
    if SetuArea9 <> 27 then
    begin
      ClosRes7GetClosRes73 := Value12;
    end;
    ColoSeleUpdateColoSele28;
  end
  else
  begin
    SetuArea9 := DosUti26ClearDosUti26(2, Value13, Value12, CostArea23, 21, 0, 0);
    if SetuArea9 <> 27 then
    begin
      ClosRes7GetClosRes73 := Value12;
    end;
  end;
end;

{$F+}
procedure ClosRes7UpdateClosRes73(Arg: Byte);
var
  Dispatch10: TByteArray44;
  Temp26: TByteArray22;
  Dispatch16: Word;
  Temp27: TByteArray21 absolute Temp26;
  Temp28: TByteArray43 absolute Dispatch10;
  Temp29: TFields2 absolute Dispatch10;
  {$F+}
  function ClosRes7GetClosRes74(InnerArg: TStr12): Word;
  begin
    { Extract the required part of the string. }
    ClosRes7GetClosRes74 := Word(UppercaseDosUti29(Copy(InnerArg, 1, 4)));
  end;

  {$F+}
  function ClosRes7GetClosRes75(InnerArg: TStr12): Word;
  begin
    ClosRes7GetClosRes75 := Word(UppercaseDosUti29(Copy(InnerArg, 5, 4)));
  end;

  {$F+}
  function ClosRes7GetClosRes76(InnerArg: TStr20): Byte;
  var
    Value14: Byte;
    Value15: Byte absolute InnerArg;
    Temp30: TItems7 absolute InnerArg;
  begin
    for Value14 := 1 to Value15 do
    begin
      if not (Temp30[Value14] in [48..57, 65..70, 97..102]) then
      begin
        ClosRes7GetClosRes76 := 0;
        Exit;
      end;
    end;
    ClosRes7GetClosRes76 := 1;
  end;

  {$F+}
  procedure ClosRes7UpdateClosRes72(InnerArg2: TStr79; InnerArg: Word);
  var
    Temp31: TByteArray44;
    Temp32: TByteArray44;
    Temp33: TByteArray254;
    Value16: Byte;
    Value17: Byte;
    Temp34: TByteArray43 absolute Temp31;
    Temp35: TFields17 absolute Temp31;
    Temp36: TFields18 absolute Temp31;
    Temp37: TByteArray43 absolute Temp32;
    Temp38: TFields19 absolute Temp32;
    Temp39: TFields18 absolute Temp32;
    Temp40: TFields2 absolute Temp32;
    Temp41: TFields19 absolute Temp31;
    Temp42: TFields2 absolute Temp31;
    TextBuf3: String absolute Value17;
    Temp43: TFields20 absolute Temp31;
    {$F+}
    procedure FindReset(cC: TStr12; Total4: Longint);
    var
      Temp44: TFields15 absolute cC;
    begin
      if Copy(cC, 10, 3)='REQ' then                                   { Extract the required part of the string. }
      begin
        PFields7(ClosArea83)^.v[ClosArea84].v := Total4;
        PFields8(ClosArea83)^.v[ClosArea84].v := ClosArea37;
        PFields10(ClosArea83)^.v[ClosArea84].v := 2;
        Assign(LogCArea20, ClosRes7GetClosRes7(PFields11(ClosArea83)^[ClosArea84].v)+'REQ');
        {$I-}Reset(LogCArea20);
        if IOResult = 0 then
        begin
          {$I+}while Byte(Eof(LogCArea20)) = 0 do
          begin
            ReadLn(LogCArea20, ClosArea147);                          { Read through the end of the line. }
            Inc(PFields6(ClosArea83)^.v[ClosArea84].v);
          end;
          {$I-}Close(LogCArea20);
          KeysArea22 := IOResult;
        end;
      end
      else if Copy(cC, 11, 2)='LO' then
      begin
        case Temp44.v of
          73:
            begin
              PFields8(ClosArea83)^.v[ClosArea84].v := ClosArea39;
            end;
          67:
            begin
              PFields8(ClosArea83)^.v[ClosArea84].v := ClosArea35;
            end;
          72:
            begin
              PFields8(ClosArea83)^.v[ClosArea84].v := ClosArea36;
            end;
          68:
            begin
              PFields8(ClosArea83)^.v[ClosArea84].v := NodeMasksValue;
            end;
          70:
            begin
              PFields8(ClosArea83)^.v[ClosArea84].v := ClosArea34;
            end;
        else
          PFields8(ClosArea83)^.v[ClosArea84].v := ClosArea35;
        end;
        if Temp44.v = 72 then
        begin
          PFields10(ClosArea83)^.v[ClosArea84].v := 3;
        end
        else
        begin
          PFields10(ClosArea83)^.v[ClosArea84].v := 1;
        end;
        { Associate the file with its DOS name. }
        Assign(LogCArea20, ClosRes7GetClosRes7(PFields11(ClosArea83)^[ClosArea84].v)+Copy(cC, 10, 3));
        Reset(LogCArea20);
        if IOResult = 0 then
        begin
          {$I+}while Byte(Eof(LogCArea20)) = 0 do
          begin
            ReadLn(LogCArea20, TextBuf3);
            if (Value17 <> 0) and (Value16 in [35, 94]) then
            begin
              Delete(TextBuf3, 1, 1);
            end;
            FindFirst(TextBuf3, 32, SearchRec(Temp28));               { Start the directory search. }
            while DosStatus = 0 do
            begin
              Inc(PFields6(ClosArea83)^.v[ClosArea84].v);
              Inc(PFields7(ClosArea83)^.v[ClosArea84].v, Temp29.v);
              FindNext(SearchRec(Temp28));
            end;
          end;
          {$I-}Close(LogCArea20);
          KeysArea22 := IOResult;
        end;
      end
      else if Copy(cC, 11, 2)='UT' then
      begin
        PFields6(ClosArea83)^.v[ClosArea84].v := 1;
        PFields7(ClosArea83)^.v[ClosArea84].v := Total4;
        case Temp43.v of
          73:
            begin
              PFields8(ClosArea83)^.v[ClosArea84].v := ClosArea39;
            end;
          67:
            begin
              PFields8(ClosArea83)^.v[ClosArea84].v := ClosArea35;
            end;
          72:
            begin
              PFields8(ClosArea83)^.v[ClosArea84].v := ClosArea36;
            end;
          68:
            begin
              PFields8(ClosArea83)^.v[ClosArea84].v := NodeMasksValue;
            end;
          70:
            begin
              PFields8(ClosArea83)^.v[ClosArea84].v := ClosArea34;
            end;
        else
          PFields8(ClosArea83)^.v[ClosArea84].v := ClosArea35;
        end;
        if Temp44.v = 72 then
        begin
          PFields10(ClosArea83)^.v[ClosArea84].v := 3;
        end
        else
        begin
          PFields10(ClosArea83)^.v[ClosArea84].v := 0;
        end;
      end
      else
      begin
        Dec(ClosArea84);
      end;
    end;

  begin
    Dispatch16 := 0;
    FindFirst(InnerArg2+'*.*', 48, SearchRec(Temp34));                { Start the directory search. }
    if DosStatus = 3 then
    begin
      TermKeysUpdateTermKeys8('Outbound not found: '+InnerArg2, 1);
    end
    else if ((DosStatus = 2) or (DosStatus = 18)) and (InnerArg <> ClosArea107) then
    begin
      RmDir(StriMessGetStriMess24(InnerArg2));
      KeysArea22 := IOResult;
    end
    else
    begin
      { Check the DOS return code. }
      while (DosStatus = 0) and (ClosArea84 < 250) and (LastKey <> 27) do
      begin
        if (Temp35.v and 16 = 16) and (Copy(Temp36.v, 9, 4)='.PNT') then
        begin
          Inc(Dispatch16);
          FindFirst(InnerArg2+Temp36.v+'\*.*', 32, SearchRec(Temp37));
          if (DosStatus = 2) or (DosStatus = 18) then
          begin
            RmDir(InnerArg2+Temp36.v);
            KeysArea22 := IOResult;
          end
          else
          begin
            { Check the DOS return code. }
            while (DosStatus = 0) and (ClosArea84 < 250) and (LastKey = 0) do
            begin
              if (ClosRes7GetClosRes76(Copy(Temp36.v, 1, 8)) <> 0) and (Temp38.v = 12) then
              begin
                Inc(ClosArea84);
                FillChar(PFields12(ClosArea83)^[ClosArea84].v, 21, 0);
                if Arg <> 0 then
                begin
                  ColoSeleUpdateColoSele14(21, 2, StriMessGetStriMess(ClosArea84, 3));
                end;
                PFields2(ClosArea83)^[ClosArea84].v := InnerArg;
                { Extract the required part of the string. }
                PFields13(ClosArea83)^.v[ClosArea84].v := Copy(Temp39.v, 10, 3);
                PFields3(ClosArea83)^.v[ClosArea84].v := ClosRes7GetClosRes74(Temp36.v);
                PFields4(ClosArea83)^.v[ClosArea84].v := ClosRes7GetClosRes75(Temp36.v);
                PFields5(ClosArea83)^.v[ClosArea84].v := ClosRes7GetClosRes75(Temp39.v);
                FindReset(Temp39.v, Temp40.v);
              end;
              FindNext(SearchRec(Temp37));
              if KeyReady <> 0 then
              begin
                LastKey := GetDosUti27;
              end;
            end;
          end;
        end
        else if (ClosRes7GetClosRes76(Copy(Temp36.v, 1, 8)) <> 0) and (Temp41.v = 12) or (InnerArg = ClosArea107) and (
  Copy(
Temp36.v, 1, 8)='MANUMAIL') and (SetuArea7 = 187) then
        begin
          Inc(Dispatch16);
          Inc(ClosArea84);
          FillChar(PFields12(ClosArea83)^[ClosArea84].v, 21, 0);      { Initialise the work area. }
          if Arg <> 0 then
          begin
            ColoSeleUpdateColoSele14(21, 2, StriMessGetStriMess(ClosArea84, 3));
          end;
          PFields2(ClosArea83)^[ClosArea84].v := InnerArg;
          PFields13(ClosArea83)^.v[ClosArea84].v := Copy(Temp36.v, 10, 3);
          if Copy(Temp36.v, 1, 8)='MANUMAIL' then
          begin
            PFields(ClosArea83)^.v[ClosArea84].v := 1;
          end
          else
          begin
            PFields3(ClosArea83)^.v[ClosArea84].v := ClosRes7GetClosRes74(Temp36.v);
            PFields4(ClosArea83)^.v[ClosArea84].v := ClosRes7GetClosRes75(Temp36.v);
          end;
          FindReset(Temp36.v, Temp42.v);
        end;
        FindNext(SearchRec(Temp34));                                  { Continue the directory search. }
        if KeyReady <> 0 then
        begin
          LastKey := GetDosUti27;
        end;
      end;
    end;
    if (Dispatch16 = 0) and (InnerArg <> ClosArea107) then
    begin
      RmDir(StriMessGetStriMess24(InnerArg2));
      KeysArea22 := IOResult;                                         { Check the file operation. }
    end;
    DosStatus := 0;
  end;

begin
  DosUti26UpdateDosUti2610;
  if Arg <> 0 then
  begin
    TermKeysUpdateTermKeys7('Scanning outbound    ');
  end;
  ClosArea84 := 0;
  FillChar(PByte(ClosArea83)^, 5250, 0);                              { Initialise the work area. }
  FindFirst(ClosArea114+'*.*', 32, SearchRec(ModeArea76View));
  if DosStatus = 3 then
  begin
    ClosRe10GetClosRe105(ClosArea114);
  end;
  LastKey := 0;
  ClosRes7UpdateClosRes72(ClosArea114, ClosArea107);
  if LastKey <> 27 then
  begin
    LogCArea2Text := StriMessGetStriMess24(FExpand(ClosArea114));
    FindFirst(LogCArea2Text+'.*', 16, SearchRec(ModeArea76View));     { Start the directory search. }
    while (DosStatus = 0) and (LastKey <> 27) and (ClosArea84 < 250) do
    begin
      WritArea38 := Pos('.', ClosArea143Text);
      if (WritArea38 <> 0) and (ClosArea143View[WritArea38 + 1] in [48..57, 65..70]) and (ClosArea143View[WritArea38 +
2] in [48..57, 65..70]) and (ClosArea143View[WritArea38 + 3] in [48..57, 65..70]) then
      begin
        ClosRes7UpdateClosRes72(StriMessGetStriMess23(Copy(LogCArea2Text, 1, LogCArea2 - WritArea38 + 1)+ClosArea143Text),
  Word(UppercaseDosUti29(Copy(ClosArea143Text, WritArea38 + 1,
3))));
      end;
      FindNext(SearchRec(ModeArea76View));                            { Continue the directory search. }
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;
      end;
    end;
  end;
  if ClosArea84 > 1 then
  begin
    for WritArea38 := 1 to ClosArea84 - 1 do
    begin
      for SetuArea9 := WritArea38 + 1 to ClosArea84 do
      begin
        if DosUti29GetDosUti292(PFields2(ClosArea83)^[WritArea38].v)+DosUti29GetDosUti292(PFields3(
ClosArea83)^.v[WritArea38].v)+DosUti29GetDosUti292(PFields4(ClosArea83)^.v[WritArea38].v)+DosUti29GetDosUti292(PFields5(
ClosArea83)^.v[WritArea38].v)>DosUti29GetDosUti292(PFields2(ClosArea83)^[SetuArea9].v)+DosUti29GetDosUti292(PFields3(
ClosArea83)^.v[SetuArea9].v)+DosUti29GetDosUti292(PFields4(ClosArea83)^.v[SetuArea9].v)+DosUti29GetDosUti292(PFields5(
ClosArea83)^.v[SetuArea9].v) then
        begin
          Temp27 := PFields14(ClosArea83)^[WritArea38];
          PFields14(ClosArea83)^[WritArea38] := PFields14(ClosArea83)^[SetuArea9];
          PFields14(ClosArea83)^[SetuArea9] := Temp27;
        end;
      end;
    end;
    for WritArea38 := 1 to ClosArea84 - 1 do
    begin
      for SetuArea9 := WritArea38 + 1 to ClosArea84 do
      begin
        if (PFields10(ClosArea83)^.v[WritArea38].v = 2) and (PFields10(ClosArea83)^.v[SetuArea9].v
<> 2) then
        begin
          Temp27 := PFields14(ClosArea83)^[WritArea38];
          PFields14(ClosArea83)^[WritArea38] := PFields14(ClosArea83)^[SetuArea9];
          PFields14(ClosArea83)^[SetuArea9] := Temp27;
        end;
      end;
    end;
  end;
  if Arg <> 0 then
  begin
    ColoSeleUpdateColoSele28;
    ClosRes7UpdateClosRes7(0);
  end;
end;

{$F+}
function GetAddress(Arg2: String; Arg: String): Byte;
var
  Value18: Byte;
  Temp45: TByteArray3;
  Temp46: TStr45;
  Temp47: TStr81;
  Temp48: TStr81;
  Num8: Word;
  Temp49: TStr80 absolute Temp47;
  Temp50: TStr80 absolute Temp48;
  Value19: Byte absolute Temp46;
  Num9: Word absolute Temp45;
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - 35, 11, CentreCol + 34, 23, InfoArea7, InfoArea8, 1, 0, InfoArea8, ' Found match ');
  CostArea99 := InfoArea8;
  ColoSeleUpdateColoSele14(11, 0, #194);
  ColoSeleUpdateColoSele14(2, 1, 'Address  '#179);
  ColoSeleUpdateColoSele14(2, 2, 'Sysop    '#179);
  ColoSeleUpdateColoSele14(2, 3, 'System   '#179);
  ColoSeleUpdateColoSele14(2, 4, 'Location '#179);
  ColoSeleUpdateColoSele14(2, 5, 'Number   '#179);
  ColoSeleUpdateColoSele14(2, 6, 'Baud     '#179);
  ColoSeleUpdateColoSele14(2, 7, 'Flags    '#179);
  ColoSeleUpdateColoSele14(0, 8, #195#196#196#196#196#196#196#196#196#196#196#197+ClearStriMess(196, 57)+#180);
  ColoSeleUpdateColoSele14(2, 9, 'Accept   '#179);
  ColoSeleUpdateColoSele14(2, 10, 'Continue '#179);
  ColoSeleUpdateColoSele14(2, 11, 'Exit     '#179);
  ColoSeleUpdateColoSele14(11, 12, #193);
  CostArea99 := ScrArea30;
  ColoSeleUpdateColoSele14(13, 1, Arg2);
  ColoSeleUpdateColoSele14(13, 2, StriMessGetStriMess13(Copy(StriMessGetStriMess31(Arg, 5), 1, 45), [95], 32));
  ColoSeleUpdateColoSele14(13, 3, StriMessGetStriMess13(Copy(StriMessGetStriMess31(Arg, 3), 1, 45), [95], 32));
  { Extract the required part of the string. }
  Temp49 := StriMessGetStriMess13(Copy(StriMessGetStriMess31(Arg, 4), 1, 45), [95], 32);
  Temp50 := Copy(StriMessGetStriMess31(Arg, 6), 1, 4);
  if Pos('-', Temp48) <> 0 then
  begin
    Num8 := Word(StriMessGetStriMess5(Copy(Temp48, 1, Pos('-', Temp48) - 1)));
    Temp50 := Copy(CounCodeGetCounCode4(Num8), 1, 40);
    WritArea38 := Pos('/', Temp48);
    if WritArea38 <> 0 then
    begin
      Delete(Temp48, WritArea38, 255);
    end;
    Temp49 := Temp47+', '+Temp48;
  end;
  ColoSeleUpdateColoSele14(13, 4, Copy(Temp47, 1, 55));
  ColoSeleUpdateColoSele14(13, 5, Copy(StriMessGetStriMess31(Arg, 6), 1, 45));
  ColoSeleUpdateColoSele14(13, 6, Copy(StriMessGetStriMess31(Arg, 7), 1, 45));
  ColoSeleUpdateColoSele10(2, 9, 2, 11, ScrArea30);
  ColoSeleUpdateColoSele10(11, 0, 11, 12, InfoArea7);
  ColoSeleUpdateColoSele10(0, 8, 69, 8, InfoArea7);
  Value18 := 8;
  if StriHelpGetStriHelp12(StriMessGetStriMess31(Arg, 1))='PVT' then
  begin
    Temp46 := '*PRIVATE* ';
  end
  else
  begin
    Value19 := 0;
  end;
  while (Length(StriMessGetStriMess31(Arg, Value18)) <> 0) and (Value19 < 45) do
  begin
    Temp46 := Temp46+StriMessGetStriMess31(Arg, Value18)+' ';
    Inc(Value18);
  end;
  ColoSeleUpdateColoSele14(13, 7, Temp46);
  Value18 := 1;
  CostArea9 := 65;
  ModeArea27 := 67;
  CostArea10 := 69;
  Num9 := DosUti26ClearDosUti26(9, 3, Value18, CostArea23, 1, 10, 0);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  if Num9 = 27 then
  begin
    GetAddress := 3;
    LastKey := 65535;                                                 { Check the keyboard input. }
  end
  else
  begin
    GetAddress := Value18;
  end;
end;

{$F+}
function ClosRes7GetClosRes77(Arg3: Word; Arg4: Word; Arg2: Byte; var Arg): Byte;
var
  Temp51: TByteArray11;
  Dispatch34: TFile;
  Dispatch35: Pointer;
  Num: Word;
  Dispatch36: Word;
  Value20: Byte;
  Temp2: TByteArray1;
  Value: Byte;
  Temp52: TByteArray3;
  Num2: Word;
  Temp53: TByteArray534;
  Temp54: TByteArray1;
  Num10: Word absolute Temp52;
  vCb: Byte absolute Temp51;
  Temp55: TFields21 absolute Temp51;
  Temp56: TFields22 absolute Temp51;
  Temp57: TFields23 absolute Temp51;
  Temp58: TByteArray10 absolute Temp51;
  {$F+}
  procedure ClosRes7ReadReset;
  begin
    Inc(Dispatch36);
    if (Num = 0) or (Dispatch36 >= 1024) then
    begin
      {$I+}BlockRead(Dispatch34, PByte(Dispatch35)^, 1024, Num);
      Dispatch36 := 1;
    end;
    Temp58 := PFields15(Dispatch35)^[Dispatch36];
    { Check for the end of the file. }
    if (Dispatch36 = Num) and (Byte(Eof(Dispatch34)) <> 0) or (Num = 0) then
    begin
      Value20 := 1;
    end;
  end;

begin
  Longint(Arg) := -1;
  ClosRes7GetClosRes77 := 0;
  Assign(Dispatch34, 'TER-NODE.IDX');
  {$I-}Reset(Dispatch34, 10);
  if IOResult = 0 then                                                { Check the file operation. }
  begin
    GetMem(Dispatch35, 10240);
    Dispatch36 := 0;
    Num := 0;
    Num10 := 0;
    Num2 := 0;
    Value := 0;
    Value20 := 0;
    while (Value = 0) and (Value20 = 0) do
    begin
      ClosRes7ReadReset;
      case vCb of
        0:
          begin
            Num10 := Temp55.v;
            Num2 := Num10;
          end;
        1, 2:
          begin
            Num2 := Temp55.v;
          end;
      end;
      if (Num2 <> 0) and (Num10 = Arg3) and (Num2 = Arg4) and (Arg2 = Temp56.v) then
      begin
        Value := 1;
      end;
    end;
    {$I+}Close(Dispatch34);
    FreeMem(Dispatch35, 10240);                                       { Return the work area to the heap. }
    if Value <> 0 then
    begin
      Longint(Arg) := Temp57.v;
      ClosRes7GetClosRes77 := 1;
    end;
  end;
end;

{$F+}
function ClosRes7GetClosRes78(var Arg5; var Arg6; var Arg7; var Arg8; Arg9: Byte; Arg10: String; Arg11: Word; var Arg12;
  var Arg3; var Arg2; var Arg): Byte;
var
  Value21: Byte;
  Value22: TByteArray5;
  Value23: Byte absolute Value22;
  Total5: Longint absolute Value22;
  Value24: Byte absolute Arg10;
  Temp59: TFields26 absolute Arg10;
  {$F+}
  procedure ClosRes7CloseClose2(InnerArg: Byte);
  var
    Temp60: TStr81;
    Value25: Byte;
    Value26: Byte;
    Value27: Byte;
    Value28: Byte;
    Value29: Byte;
    Temp61: TByteArray5;
    Temp62: TByteArray12;
    Temp63: TStr31;
    Temp64: TStr80 absolute Temp60;
    Value30: Byte absolute Temp60;
    Total6: Longint absolute Temp61;
    Temp65: TFields4 absolute Temp62;
    Temp66: TFields3 absolute Temp62;
    Num11: Word absolute Temp62;
    Temp67: TFields5 absolute Temp62;
    Temp68: TFields24 absolute Temp62;
    Temp69: TFields25 absolute Temp62;
    Temp70: TStr30 absolute Temp63;
  begin
    ClosArea86 := 0;
    CostArea93 := ClosArea113;
    LastKey := 0;                                                     { Check the keyboard input. }
    LogCAreaValue := TermKeysGetTermKeys8(ClosArea149View, Arg11);
    TStr80(Arg7) := ClosArea149Text;
    ClosArea71 := FileMode;
    FileMode := 192;
    Value25 := 1;
    Value26 := 0;
    repeat
      Temp64 := FindTermKeys(Value25);
      if (ModeArea72View[Value25].v <> 0) and (Value30 <> 0) then
      begin
        Assign(LogCArea20, Temp60);                                   { Associate the file with its DOS name. }
        SetTextBuf(LogCArea20, SetuArea110Value, 4096);
        {$I-}Reset(LogCArea20);
        KeysArea22 := IOResult;
        if KeysArea22 = 0 then
        begin
          if (LogCAreaValue <> 0) and (ClosRes7GetClosRes77(Word(StriMessGetStriMess5(KeysArea16)), Word(
  StriMessGetStriMess5(KeysArea17)), Value25, Value23) <> 0) then
          begin
            FileTextGetFileText5(LogCArea20Value, Total5);
            KeysArea15View := KeysArea16;
            ClosArea67View := KeysArea17;
          end;
          WriteMemory(CentreCol - 35, 1, CentreCol + 34, 10, InfoArea7, InfoArea8, 1, 0, InfoArea8, ' Searching ');
          ColoSeleUpdateColoSele14(2, 1, Temp60);
          GetFTime(LogCArea20View, Total6);                           { Read the packed file time. }
          UnpackTime(Total6, DateTime(Temp62));
          FindFirst(Temp60, 32, SearchRec(ModeArea76View));
          if FileArea101=0 then
          begin
            FileArea101 := 1;
          end;
          ColoSeleUpdateColoSele14(2, 2, 'Size: '+StriMessGetStriMess(FileArea101, 8)+'  Date/Time: '+
  StriMessGetStriMess3(Temp65.v, 2)+ClosArea63+
MonthAbbrevView[Temp66.v]+ClosArea63+StriMessGetStriMess2(Num11)+' '+StriMessGetStriMess3(Temp67.v, 2)+DosUArea26+
  StriMessGetStriMess3(
Temp68.v, 2)+DosUArea26+StriMessGetStriMess3(Temp69.v, 2));
          ColoSeleUpdateColoSele14(2, 4, 'Searching for: '+ClosArea149Text);
          ColoSeleUpdateColoSele14(5, 8, '% '+ClearStriMess(176, 50));
          DownArea23 := 0;
          WritArea41Ptr := nil;
          LastKey := 0;                                               { Check the keyboard input. }
          Value26 := 0;
          LastKey := 0;
          Value29 := 0;
          WritArea43Ptr := nil;
          {$I+}while (Byte(Eof(LogCArea20)) = 0) and (LastKey <> 27) and (Value26 = 0) do
          begin
            ReadTermKeys(0);
            Value28 := KeysArea14Value;
            if (WritArea41 mod 100=0) or (Value28 <> Value29) then
            begin
              if KeyReady <> 0 then
              begin
                LastKey := GetDosUti27;                               { Check the keyboard input. }
              end;
              if KeysArea14Value <> 0 then
              begin
                ColoSeleUpdateColoSele14(2, 6, 'Point list   ('+StriMessGetStriMess2(WritArea41)+')');
              end
              else
              begin
                ColoSeleUpdateColoSele14(2, 6, 'Raw nodelist ('+StriMessGetStriMess2(WritArea41)+')');
              end;
              Temp70 := KeysArea15+':'+ClosArea67+'/'+ClosArea68;
              if ClosArea69<>'0' then
              begin
                Temp70 := Temp63+'.'+ClosArea69;
              end;
              ColoSeleUpdateColoSele14(30, 6, StriMessClearStriMess(Copy(Temp63, 1, 25), 25));
              Value29 := Value28;
              WritArea42 := FileTextGetFileText7(LogCArea20Value);
              WritArea42 := WritArea42 * 100 div FileArea101;
              if (WritArea42 div 2>WritArea43) and (WritArea42>0) then
              begin
                WritArea43 := WritArea42 div 2;
                ColoSeleUpdateColoSele14(7, 8, ClearStriMess(177, WritArea43Value));
              end;
              ColoSeleUpdateColoSele14(2, 8, StriMessGetStriMess(WritArea42, 3));
            end;
            if LogCArea2 <> 0 then
            begin
              if LogCAreaValue <> 0 then
              begin
                if (LogCArea2 <> 0) and (TermKeysGetTermKeys10 <> 0) then
                begin
                  Value26 := 1;
                end;
              end
              else if Pos(ClosArea149Text, StriHelpGetStriHelp12(LogCArea2Text)) <> 0 then
              begin
                TStr80(Arg7) := KeysArea15+':'+ClosArea67+'/'+ClosArea68;
                if ClosArea69<>'0' then
                begin
                  TStr80(Arg7) := String(Arg7)+'.'+ClosArea69;
                end;
                Value26 := 1;
              end;
              if (Value26 <> 0) and (InnerArg <> 0) then
              begin
                if KeysArea14Value <> 0 then
                begin
                  ColoSeleUpdateColoSele14(2, 6, 'Point list   ('+StriMessGetStriMess2(WritArea41)+')');
                end
                else
                begin
                  ColoSeleUpdateColoSele14(2, 6, 'Raw nodelist ('+StriMessGetStriMess2(WritArea41)+')');
                end;
                WritArea38 := GetAddress(String(Arg7), LogCArea2Text);
                case WritArea38 of
                  1:
                    begin
                      LastKey := 13;                                  { Check the keyboard input. }
                    end;
                  2:
                    begin
                      Value26 := 0;
                    end;
                  3:
                    begin
                      LastKey := 27;
                    end;
                end;
              end;
            end;
          end;
          {$I-}Close(LogCArea20);
          KeysArea22 := IOResult;                                     { Check the file operation. }
          ColoSeleUpdateColoSele28;
          if Value26 <> 0 then
          begin
            for WritArea38Index := 1 to 16 do
            begin
              if WritArea38 = 16 then
              begin
                Byte(Arg3) := ClosArea115;
              end
              else
              begin
                SetuArea9 := 8;
                while Length(StriMessGetStriMess31(LogCArea2Text, SetuArea9Value)) <> 0 do
                begin
                  if CostArea74View2[WritArea38]=StriHelpGetStriHelp12(StriMessGetStriMess31(LogCArea2Text,
  SetuArea9Value)) then
                  begin
                    Byte(Arg2) := PbSeArea379View[WritArea38].v;
                    Byte(Arg3) := PbSeArea380View[WritArea38].v;
                    SetuArea9 := 50;
                    WritArea38 := 16;
                  end;
                  Inc(SetuArea9);
                end;
              end;
            end;
            { Extract the required part of the string. }
            ClosArea149View := Copy(StriMessGetStriMess13(StriMessGetStriMess31(LogCArea2Text, 3), [95], 32), 1, 30);
            PbSeArea414 := Copy(StriMessGetStriMess13(StriMessGetStriMess31(LogCArea2Text, 5), [95], 32), 1, 35);
            ClosArea151 := Copy(StriMessGetStriMess13(StriMessGetStriMess31(LogCArea2Text, 6), [95], 32), 1, 25);
            if TermKeysGetTermKeys7(ClosArea151, Value27) <> 0 then
            begin
              Delete(ClosArea151, 1, CostArea70View3[Value27].v);
              ClosArea151 := CostArea72View[Value27]+ClosArea151;
              TStr25(Arg) := CostArea71View[Value27];
            end
            else
            begin
              TStr25(Arg) := CostArea73;
              ClosArea151 := ModeArea55+ClosArea151;
            end;
          end;
          if (Value24 <> 0) or (LastKey <> 27) then                   { Check the keyboard input. }
          begin
            ClearTermKeys(String(Arg7), ClosArea152Value);
            Byte(Arg6) := 0;
            if TermKeysSetReset3(CostArea72) <> 0 then
            begin
              ClosArea72 := 0;
              {$I+}while (Byte(Eof(LogCArea20)) = 0) and (ClosArea72 = 0) do
              begin
                ReadLn(LogCArea20, ClosArea146View);
                if StriMessGetStriMess29(StriHelpGetStriHelp12(ClosArea146Text), 1)='@MINBAUD' then
                begin
                  Longint(Arg12) := StriMessGetStriMess5(StriMessGetStriMess29(ClosArea146Text, 2));
                end
                else if (ClosArea146 <> 0) and not (ImpoArea18 in [37, 59]) and (TermKeysGetTermKeys12(
  StriMessGetStriMess29(ClosArea146Text, 1), ClosArea152View) <> 0)
then
                begin
                  ClosArea72 := 1;
                  { Extract the required part of the string. }
                  TStr80(Arg6) := Copy(StriMessGetStriMess29(ClosArea146Text, 2), 1, 25);
                  ClosArea86View := Copy(StriMessGetStriMess29(ClosArea146Text, 3), 1, 8);
                end;
              end;
              {$I-}Close(LogCArea20);
              KeysArea22 := IOResult;
            end;
            ClosRes7GetClosRes78 := 1;
            TStr80(Arg5) := ClosArea151;
          end;
        end
        else
        begin
          TermKeysUpdateTermKeys8('Error opening nodelist: '+Temp60, 1);
        end;
      end;
      Inc(Value25);
    until (Value26 <> 0) or (Value25 > 8) or (LastKey = 27);          { Check the keyboard input. }
    if LastKey <> 27 then
    begin
      if Value26 = 0 then
      begin
        TermKeysUpdateTermKeys8('Could not find system', 1);
        ClosRes7GetClosRes78 := 0;
      end;
      LastKey := 0;
    end;
    FileMode := ClosArea71;
  end;

begin
  Byte(Arg2) := 255;
  Byte(Arg3) := ClosArea115;
  Pointer(Arg12) := nil;
  ClosRes7GetClosRes78 := 0;
  ClosArea85 := 0;
  Byte(Arg) := 0;
  if (Value24 <> 0) and (Temp59.v = 255) then
  begin
    Value21 := 0;
    Delete(Arg10, 1, 1);                                              { Remove characters from the string. }
  end;
  if Value24 = 0 then
  begin
    WritArea38 := 1;
    if ClosArea84 = 0 then
    begin
      WritArea38 := 2;
    end;
    ClosArea71 := DialogsGetDialogs13(' Destination ', 'Outbound', 'Nodelist', 'Manual', 4, WritArea38Value);
  end
  else
  begin
    ClosArea149View := Arg10;
    ClosRes7CloseClose2(0);
    ClosArea71 := 4;
  end;
  case ClosArea71 of
    1:
      begin
        if ClosArea84 > 0 then
        begin
          ClosArea71 := ClosRes7GetClosRes73;
          if ClosArea71 <> 0 then
          begin
            if PFields9(ClosArea83)^.v[ClosArea71]<>'MAN' then
            begin
              Arg11 := PFields2(ClosArea83)^[ClosArea71].v;
              ClosArea149View := TermKeysGetTermKeys9(PFields11(ClosArea83)^[ClosArea71].v);
              ClosRes7CloseClose2(1);
            end
            else
            begin
              ClosArea85 := 1;
            end;
          end;
        end
        else
        begin
          TermKeysUpdateTermKeys8('Nothing in outbound', 1);
        end;
      end;
    2:
      begin
        CostArea := 1;
        SetuArea9 := TermKeysGetTermKeys17(ClosArea119Value, 'Node or searchstring', 25, AllCharsView);
        ClosArea149View := ClosArea119;
        CostArea := 0;
        if (SetuArea9 <> 27) and (ClosArea149 <> 0) then
        begin
          ClosRes7CloseClose2(1);
        end;
        if LastKey = 27 then                                          { Check the keyboard input. }
        begin
          ClosRes7GetClosRes78 := 0;
        end;
      end;
    3:
      begin
        if Arg9 <> 0 then
        begin
          ClosArea68Value := 0;
          Byte(Arg6) := 0;
          SetuArea9 := TermKeysGetTermKeys17(ClosArea120Value, 'Number or Phone entry (P+num, P12,P14)', 40,
  AllCharsView);
          ClosArea149View := ClosArea120;
          if (SetuArea9 <> 27) and (ClosArea149 <> 0) then
          begin
            if SetuArea7 = 187 then
            begin
              ClosArea85 := 1;
              case ClosArea150Value of
                80, 112:
                  begin
                    if ClosArea65 = 0 then
                    begin
                      SetSize;
                    end;
                    { Extract the required part of the string. }
                    WritArea38 := Word(StriMessGetStriMess5(Copy(ClosArea149Text, 2, 255)));
                    if (WritArea38 >= 1) and (Longint(WritArea38)<=LogCArea3Index) then
                    begin
                      TStr80(Arg5) := PFields16(PbFiArea8View[WritArea38])^.v;
                      TStr80(Arg6) := Copy(PFields17(PbFiArea8View[WritArea38])^.v, 1, 8);
                      if TermKeysGetTermKeys17(Byte(Arg6), 'Password', 10, AllCharsView) = 13 then
                      begin
                        ClosRes7GetClosRes78 := 1;
                      end;
                    end
                    else
                    begin
                      TermKeysUpdateTermKeys8('Not in phonebook', 1);
                    end;
                  end;
              else
                TStr80(Arg5) := ClosArea149Text;
                ClosRes7GetClosRes78 := 1;
              end;
            end
            else
            begin
              DialogsUpdateMenu;
            end;
          end;
        end
        else if SetuArea7 = 187 then
        begin
          ClosArea85 := 1;
          ClosRes7GetClosRes78 := 1;
        end
        else
        begin
          DialogsUpdateMenu;
        end;
      end;
  end;
end;

{$F+}
procedure ClosRes7SetClose;
var
  Value11: Byte;
  Value12: Boolean;
  Value31: Byte absolute Value12;
begin
  if ClosArea84 > 0 then
  begin
    Value11 := 1;
    ModeArea4 := 1;
    ModeArea40 := 339;
    Value11 := ClosRes7GetClosRes73;
    if Value11 = 0 then
    begin
      Exit;
    end;
    if PFields(ClosArea83)^.v[Value11].v <> 0 then
    begin
      LogCArea2Text := 'MANUAL';
    end
    else
    begin
      LogCArea2Text := TermKeysGetTermKeys9(PFields11(ClosArea83)^[Value11].v);
    end;
    if DialogsGetDialogs11('Are you sure you want to kill entry '+LogCArea2Text, 0, 1) <> 0 then
    begin
      if PFields(ClosArea83)^.v[Value11].v <> 0 then
      begin
        { Associate the file with its DOS name. }
        Assign(ImpoArea17, ClosArea114+'MANUMAIL.'+PFields9(ClosArea83)^.v[Value11]);
        Erase(ImpoArea17);
        KeysArea22 := IOResult;
      end
      else if PFields10(ClosArea83)^.v[Value11].v = 2 then
      begin
        Assign(ImpoArea17, ClosRes7GetClosRes7(PFields11(ClosArea83)^[Value11].v)+PFields9(ClosArea83)^.v[Value11]);
        Erase(ImpoArea17);
        KeysArea22 := IOResult;
      end
      else
      begin
        { Associate the file with its DOS name. }
        Assign(LogCArea20, ClosRes7GetClosRes7(PFields11(ClosArea83)^[Value11].v)+PFields9(ClosArea83)^.v[Value11]);
        Reset(LogCArea20);
        if IOResult = 0 then
        begin
          while Byte(Eof(LogCArea20)) = 0 do
          begin
            ReadLn(LogCArea20, LogCArea2Text);
            if (LogCArea2 <> 0) and (CostArea8 in [35, 94]) then
            begin
              Value12 := CostArea8 = 94;
              Delete(LogCArea2Text, 1, 1);                            { Remove characters from the string. }
              if (Pos('\', LogCArea2Text) <> 0) or (Pos(':', LogCArea2Text) <> 0) then
              begin
                Assign(ImpoArea17, LogCArea2Text);
              end
              else
              begin
                Assign(ImpoArea17, GetClosRes7(PFields2(ClosArea83)^[Value11].v)+LogCArea2Text);
              end;
              if Value31 = 0 then
              begin
                if DialogsGetDialogs11('Truncate '+LogCArea2Text, 0, 1) <> 0 then
                begin
                  Rewrite(ImpoArea17, 1);                             { Start a new file. }
                  Close(ImpoArea17);
                  KeysArea22 := IOResult;
                end;
              end
              else if DialogsGetDialogs11('Delete '+LogCArea2Text, 0, 1) <> 0 then
              begin
                Erase(ImpoArea17);
                KeysArea22 := IOResult;
              end;
            end;
          end;
          Close(LogCArea20);                                          { Release the file handle. }
          Assign(ImpoArea17, ClosRes7GetClosRes7(PFields11(ClosArea83)^[Value11].v)+PFields9(ClosArea83)^.v[Value11]);
          Erase(ImpoArea17);
          KeysArea22 := IOResult;
        end
        else
        begin
          TermKeysUpdateTermKeys8('Could not open file', 1);
        end;
      end;
    end;
  end
  else
  begin
    TermKeysUpdateTermKeys8('Nothing in outbound', 1);
  end;
end;

{$F+}
procedure ClosRes7UpdateClosRes74;
var
  Value11: Byte;
  Value12: Byte;
  TextBuf4: String;
  TextBuf5: Longint;
  Value32: Byte;
  Value22: Byte;
  Temp71: TStr25;
  Value33: Byte absolute TextBuf5;
  Value34: Byte absolute Temp71;
  {$F+}
  procedure ClosRes7WriteWrite;
  var
    Temp72: TByteArray1;
  begin
    if Value12 > ScreenRows - 11 then                                 { Allow for the current screen height. }
    begin
      Value12 := 0;
      CostArea99 := ModeArea44;
      {$I+}Write('   More (Y/n) ');
      LastKey := DosUti26GetDosUti2619(GetDosUti27);
      CostArea99 := CostArea22;
      Write(#13'              '#13);
      if (LastKey = 78) or (LastKey = 27) then
      begin
        LastKey := 27;                                                { Check the keyboard input. }
      end
      else
      begin
        LastKey := 0;
      end;
    end;
  end;

begin
  if ClosArea84 > 0 then
  begin
    Value11 := ClosRes7GetClosRes73;
    if Value11 <> 0 then
    begin
      WriteMemory(1, 1, ScreenCols, ScreenRows - 1, CostArea20, CostArea21, 3, 0, HostArea15, ' Point system ');
      CostArea99 := CostArea22;
      if PFields(ClosArea83)^.v[Value11].v <> 0 then
      begin
        WriteLn(' Manual');                                           { Finish the output line. }
      end
      else
      begin
        Write(' '+TermKeysGetTermKeys9(PFields11(ClosArea83)^[Value11].v));
        KeysArea40Value := 0;
        if ClosRes7GetClosRes78(ClosArea146, PbSeArea412Value, PbSeArea413Value, PbSeArea414Value, 0,
  StriMessGetStriMess2(PFields3(ClosArea83)^.v[Value11].v)+'/'+
StriMessGetStriMess2(PFields4(ClosArea83)^.v[Value11].v), PFields2(ClosArea83)^[Value11].v, Value33, Value32, Value22,
  Value34) <>
0 then
        begin
          WriteLn(', '+ClosArea149Text+', '+PbSeArea414);             { Finish the output line. }
          WriteLn(' Number: '''+ClosArea151+''', Password: '''+PbSeArea412+''''+' MinBaud: '+StriMessGetStriMess2(
  TextBuf5));
          Write(' Dial: '''+ModeArea52View[Value32]+Temp71+''' + '''+ClosArea146Text+''' + '''+ModeArea56+'''');
        end;
        WriteLn;
        WriteLn(' Device: '+GetError(Value22));
        Write(' Country guess: ');
        if Pos(ModeArea55, ClosArea151) = 1 then
        begin
          Delete(ClosArea151, 1, ModeArea55Value);
          WritArea38 := Pos('-', ClosArea151);                        { Locate the text in the string. }
          WriteLn(CounCodeGetCounCode4(Word(StriMessGetStriMess5(Copy(ClosArea151, 1, WritArea38 - 1)))));
        end
        else
        begin
          WriteLn(CounCodeGetCounCode4(PbSeArea53));
        end;
        WriteLn;
      end;
      ColoSeleUpdateColoSele16(9, 6, ModeArea44, 'Size  Filename');
      SetWindow(2, 8, ScreenCols - 1, ScreenRows - 2);
      MoveCursor(1, 1);                                               { Position the cursor in the window. }
      if Copy(PFields9(ClosArea83)^.v[Value11], 2, 2)='UT' then
      begin
        CostArea99 := CostArea21;
        FindFirst(ClosRes7GetClosRes7(PFields11(ClosArea83)^[Value11].v)+PFields9(ClosArea83)^.v[Value11], 32,
SearchRec(ModeArea76View));
        WriteLn(StriMessGetStriMess11(FileArea101, 12)+'  '+ClosRes7GetClosRes7(PFields11(ClosArea83)^[Value11].v)+
PFields9(ClosArea83)^.v[Value11]);
        WritArea38 := DialogsGetDialogs13('Inspect file', 'PKTVIEW', 'External viewer', 'Countries', 0, 1);
        if WritArea38 = 1 then
        begin
          if TermKeysFindTermKeys('PKTVIEW.EXE') <> 0 then
          begin
            LogCArea2Text := KeysArea30Text;
          end
          else
          begin
            LogCArea2Text := PhonArea18Text;
          end;
          if (ColoArea = 0) or (CostArea20 = 15) and (HostArea15 = 112) then
          begin
            DownArea23Text := ' M';
          end
          else
          begin
            DownArea23 := 0;
          end;
          RunExternalProgram(LogCArea2Text+'PKTVIEW.EXE', ClosRes7GetClosRes7(PFields11(ClosArea83)^[Value11].v)+PFields9(
ClosArea83)^.v[Value11]+DownArea23Text, 1, 0, 0);
        end
        else if WritArea38 = 2 then
        begin
          if ReportDialogsList(ClosRes7GetClosRes7(PFields11(ClosArea83)^[Value11].v)+PFields9(ClosArea83)^.v[Value11],
  0) <>
0 then
          begin
          end;
        end
        else if WritArea38 = 3 then
        begin
          DialogsUpdateDialogs14;
        end;
      end
      else
      begin
        CostArea99 := CostArea21;
        if PFields(ClosArea83)^.v[Value11].v <> 0 then
        begin
          DownArea23Text := GetClosRes7(ClosArea107)+'MANUMAIL.'+PFields9(ClosArea83)^.v[Value11];
        end
        else
        begin
          DownArea23Text := ClosRes7GetClosRes7(PFields11(ClosArea83)^[Value11].v)+PFields9(ClosArea83)^.v[Value11];
        end;
        FindFirst(DownArea23Text, 32, SearchRec(ModeArea76View));     { Start the directory search. }
        WriteLn(StriMessGetStriMess11(FileArea101, 12)+'  '+DownArea23Text);
        CostArea99 := CostArea22;
        Assign(LogCArea20, DownArea23Text);
        {$I-}Reset(LogCArea20);
        if IOResult = 0 then
        begin
          LastKey := 0;
          Value12 := 0;
          while (Byte(Eof(LogCArea20)) = 0) and (LastKey = 0) do
          begin
            ReadLn(LogCArea20, LogCArea2Text);                        { Read through the end of the line. }
            if PFields10(ClosArea83)^.v[Value11].v = 2 then
            begin
              WriteLn('              '+LogCArea2Text);
              Inc(Value12);
              ClosRes7WriteWrite;
            end
            else
            begin
              SetuArea9 := 0;
              if CostArea8 = 35 then
              begin
                SetuArea9 := 1;
              end
              else if CostArea8 = 94 then
              begin
                SetuArea9 := 2;
              end;
              if SetuArea9 > 0 then
              begin
                Delete(LogCArea2Text, 1, 1);                          { Remove characters from the string. }
              end;
              FindFirst(LogCArea2Text, 32, SearchRec(ModeArea76View));
              while DosStatus = 0 do
              begin
                Write(StriMessGetStriMess11(FileArea101, 12)+'  '+StriMessGetStriMess23(StriHelpGetStriHelp7(
  LogCArea2Text))+ClosArea143Text+' ');
                if SetuArea9 = 1 then
                begin
                  WriteLn('(Truncate)');
                end
                else if SetuArea9 = 2 then
                begin
                  WriteLn('(Delete)');                                { Finish the output line. }
                end
                else
                begin
                  WriteLn;
                end;
                FindNext(SearchRec(ModeArea76View));
                Inc(Value12);
                ClosRes7WriteWrite;
              end;
            end;
          end;
          Close(LogCArea20);                                          { Release the file handle. }
          KeysArea22 := IOResult;
          if PFields10(ClosArea83)^.v[Value11].v <> 2 then
          begin
            CostArea99 := ModeArea44;
            {$I+}WriteLn(StriMessGetStriMess11(PFields7(ClosArea83)^.v[Value11].v, 12)+'  Total');
          end;
          LastKey := GetDosUti27;
          WritArea38 := DialogsGetDialogs13('Inspect file', 'Edit file', 'Countries', 'Exit', 0, 1);
          if WritArea38 = 2 then
          begin
            DialogsUpdateDialogs14;
          end
          else if WritArea38 = 1 then
          begin
            Assign(LogCArea20, DownArea23Text);                       { Associate the file with its DOS name. }
            Assign(PbSeArea403File, Copy(DownArea23Text, 1, DownArea23 - 1)+'$');
            {$I-}Reset(LogCArea20);
            Rewrite(PbSeArea403File);
            WriteLn(PbSeArea403File, '% Terminate notes');
            if PFields10(ClosArea83)^.v[Value11].v = 2 then
            begin
              WriteLn(PbSeArea403File, '% If the file requires a password: SECRET.ARJ !password');
            end
            else
            begin
              { Finish the output line. }
              WriteLn(PbSeArea403File, ('% A ''^''/''#'' before the filename means '+
'delete/zero file after it has been sent'));
            end;
            WriteLn(PbSeArea403File, '% All blank lines and lines starting with a ''%'' are removed');
            WriteLn(PbSeArea403File, '%');
            while Byte(Eof(LogCArea20)) = 0 do
            begin
              ReadLn(LogCArea20, TextBuf4);
              WriteLn(PbSeArea403File, TextBuf4);
            end;
            Close(LogCArea20);                                        { Release the file handle. }
            Close(PbSeArea403File);
            Erase(LogCArea20View);
            Rename(PbSeArea403View, DownArea23Text);
            KeysArea22 := IOResult;
            if ReportDialogsEditor(DownArea23Text) <> 0 then
            begin
            end;
            DialogsAssignFile(DownArea23Text, 37);
          end;
        end
        else
        begin
          CostArea99 := ModeArea44 or 128;
          {$I+}WriteLn(' Could not open file');
          LastKey := GetDosUti27;                                     { Check the keyboard input. }
        end;
      end;
      DosUti26UpdateDosUti2610;
      ColoSeleUpdateColoSele28;
      ClosRes7UpdateClosRes73(1);
    end;
  end
  else
  begin
    TermKeysUpdateTermKeys8('Nothing in outbound', 1);
  end;
end;

{$F+}
procedure ClosRes7UpdateClosRes75;
var
  Temp25: TByteArray4;
  Value35: Byte;
  Value36: Byte;
  TextBuf5: String;
  Temp73: TByteArray36;
  Value37: Byte absolute Temp25;
  Value38: Byte absolute Temp73;
  {$F+}
  function SetMail(InnerArg3: TStr79; InnerArg: TStr79): Byte;
  var
    Temp74: TFile;
    Temp75: TFile;
    Temp33: TByteArray4;
    Num12: Word absolute Temp33;
    Value15: Byte absolute InnerArg;
  begin
    SetMail := 0;
    FindFirst(InnerArg, 32, SearchRec(ModeArea76View));               { Start the directory search. }
    if DosStatus = 0 then
    begin
      SetMail := 1;
      if Copy(InnerArg, Value15 - 1, 2)='UT' then
      begin
        if DialogsGetDialogs11('Merge bundles ?', 0, 1) <> 0 then
        begin
          Assign(Temp74, InnerArg);
          Assign(Temp75, InnerArg3);
          {$I-}Reset(Temp74, 1);
          Reset(Temp75, 1);                                           { Open an existing file. }
          Seek(Temp74, FileSize(Temp74) - 2);
          Seek(Temp75, 58);
          repeat
            BlockRead(Temp75, SetuArea110Value, 4096, Num12);
            BlockWrite(Temp74, SetuArea110Value, Num12);
          until Num12 <> 4096;
          Close(Temp74);
          Close(Temp75);
          Erase(Temp75);
          KeysArea22 := IOResult;                                     { Check the file operation. }
        end;
      end
      else if DialogsGetDialogs11('Mail allready exist for this node, append to end of that ?', 0, 1) <> 0 then
      begin
        Assign(LogCArea20, InnerArg);
        Append(LogCArea20);
        KeysArea22 := IOResult;
        if KeysArea22 = 0 then
        begin
          Assign(PbSeArea403File, InnerArg3);                         { Associate the file with its DOS name. }
          Reset(PbSeArea403File);
          if IOResult = 0 then
          begin
            while Byte(Eof(PbSeArea403File)) = 0 do
            begin
              ReadLn(PbSeArea403File, TextBuf5);
              WriteLn(LogCArea20, TextBuf5);
            end;
            Close(PbSeArea403File);
            Erase(PbSeArea403View);                                   { Remove the file from disk. }
          end;
          Close(LogCArea20);
          KeysArea22 := IOResult;
        end
        else
        begin
          TermKeysUpdateTermKeys8('Could not append : '+FormatDialogsError(KeysArea22), 1);
        end;
      end;
    end;
  end;

begin
  if ClosArea84 <> 0 then
  begin
    Value35 := ClosRes7GetClosRes73;
    if Value35 <> 0 then
    begin
      Value36 := 0;
      if PFields10(ClosArea83)^.v[Value35].v = 2 then
      begin
        Value36 := 2;
      end
      else
      begin
        Value36 := DialogsGetDialogs12('Change outbound mail for '+TermKeysGetTermKeys9(PFields11(
  ClosArea83)^[Value35].v), 'Change status',
'Change destination', 0, 1);
      end;
      if Value36 <> 0 then
      begin
        case Value36 of
          1:
            begin
              if PFields18(ClosArea83)^.v[Value35].v = 85 then
              begin
                DownArea23Text := 'UT';
              end
              else
              begin
                DownArea23Text := 'LO';
              end;
              if PFields19(ClosArea83)^.v[Value35].v = 67 then
              begin
                WritArea38 := 2;
              end
              else
              begin
                WritArea38 := 1;
              end;
              WritArea38 := DialogsGetDialogs12('Change status to what ?            ', 'Crash (.C'+DownArea23Text+
  ' = Send mail/files)',
'Hold  (.H'+DownArea23Text+' = Do not send mail/files)', 0, WritArea38Value);
              if WritArea38 <> 0 then
              begin
                LogCArea2Text := ClosRes7GetClosRes7(PFields11(ClosArea83)^[Value35].v);
                if WritArea38 = 1 then
                begin
                  LogCArea2Text := LogCArea2Text+'C'+DownArea23Text;
                end
                else
                begin
                  LogCArea2Text := LogCArea2Text+'H'+DownArea23Text;
                end;
                if SetMail(ClosRes7GetClosRes7(PFields11(ClosArea83)^[Value35].v)+PFields9(ClosArea83)^.v[Value35],
LogCArea2Text) = 0 then
                begin
                  { Associate the file with its DOS name. }
                  Assign(LogCArea20, ClosRes7GetClosRes7(PFields11(ClosArea83)^[Value35].v)+PFields9(
ClosArea83)^.v[Value35]);
                  Rename(LogCArea20View, LogCArea2Text);
                  KeysArea22 := IOResult;
                  if KeysArea22 <> 0 then
                  begin
                    TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
                  end;
                end;
              end;
            end;
          2:
            begin
              if PFields10(ClosArea83)^.v[Value35].v = 2 then
              begin
                if PFields(ClosArea83)^.v[Value35].v <> 0 then
                begin
                  if DialogsGetDialogs11('Change destination for MANUAL request', 0, 1) = 0 then
                  begin
                    Exit;
                  end;
                end
                else if DialogsGetDialogs11('Change destination for '+TermKeysGetTermKeys9(PFields11(
  ClosArea83)^[Value35].v), 0, 1) =
0 then
                begin
                  Exit;
                end;
              end;
              ClosArea72 := ClosRes7GetClosRes78(ClosArea146, PbSeArea412Value, PbSeArea413Value, PbSeArea414Value, 0, '',
  ModeArea71View3[ClosArea113].v, Value37, FidoArea3Value,
DownArea22, Value38);
              ClearTermKeys(StriMessGetStriMess29(PbSeArea413, 1), ClosArea152Value);
              if (PFields2(ClosArea83)^[Value35].v <> ClosArea152) or (PFields3(ClosArea83)^.v[Value35].v <>
ClosArea153) or (PFields4(ClosArea83)^.v[Value35].v <> ClosArea154) or (PFields5(ClosArea83)^.v[Value35].v <>
ClosArea155) or (ClosArea85 <> 0) then
              begin
                if (ClosArea72 = 0) and (TermKeysGetTermKeys11(ClosArea152View) = 0) then
                begin
                  ClosArea72 := DialogsGetDialogs11('Change anyway to '+TermKeysGetTermKeys9(ClosArea152View)+' ?', 0, 0);
                end;
                if ClosArea72 <> 0 then
                begin
                  if ClosArea85 <> 0 then
                  begin
                    LogCArea2Text := 'MANUMAIL.'+PFields9(ClosArea83)^.v[Value35];
                    ClosArea152 := ClosArea107;
                  end
                  else
                  begin
                    LogCArea2Text := DosUti29GetDosUti292(ClosArea153)+DosUti29GetDosUti292(ClosArea154)+'.'+PFields9(
  ClosArea83)^.v[Value35];
                  end;
                  if SetMail(ClosRes7GetClosRes7(PFields11(ClosArea83)^[Value35].v)+PFields9(
ClosArea83)^.v[Value35], ClosRes7GetClosRes72(ClosArea152View)+LogCArea2Text) = 0 then
                  begin
                    { Start the directory search. }
                    FindFirst(GetClosRes7(ClosArea152)+'*.*', 32, SearchRec(ModeArea76View));
                    if DosStatus = 3 then
                    begin
                      ClosRe10GetClosRe105(GetClosRes7(ClosArea152));
                    end;
                    if PFields(ClosArea83)^.v[Value35].v <> 0 then
                    begin
                      Assign(ImpoArea17, GetClosRes7(ClosArea152)+'MANUMAIL.'+PFields9(ClosArea83)^.v[Value35]);
                    end
                    else
                    begin
                      { Associate the file with its DOS name. }
                      Assign(ImpoArea17, ClosRes7GetClosRes7(PFields11(ClosArea83)^[Value35].v)+PFields9(
ClosArea83)^.v[Value35]);
                    end;
                    Rename(ImpoArea17, GetClosRes7(ClosArea152)+LogCArea2Text);
                    KeysArea22 := IOResult;
                    if KeysArea22 <> 0 then
                    begin
                      TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
                    end;
                  end;
                end;
              end;
            end;
        end;
        ClosRes7UpdateClosRes73(1);
      end;
    end;
  end;
end;

end.
