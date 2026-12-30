{ Table operations. }
{$G+,A+}
unit KeyTables;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, Dialogs, TermKeys, ConnStar, DosUti26, ColoSele, DosUti28, WritRese,
  DosUti27, StriMess, StriHelp, OpCrt;
type
  TFields = record x: array[1..14] of Byte; v: TStr7 end;
  TFields2 = record x: array[1..22] of Byte; v: Word end;
  TFields3 = record x: array[1..24] of Byte; v: Word end;
  TFields4 = record x: array[1..26] of Byte; v: Longint end;
  TView = record case Byte of 0: (FieldText: String);
    1: (Filler: array[1..14] of Byte; FieldText2: String);
    2: (Filler2: array[1..22] of Byte; FieldWord: Word);
    3: (Filler3: array[1..24] of Byte; FieldWord2: Word);
    4: (Filler4: array[1..26] of Byte; FieldCount: Longint) end;
  TItems = array[1..822] of TStr78;
  PFields = ^TItems;
  TItem = record v: Byte; x: array[1..78] of Byte end;
  TItems2 = array[1..821] of TItem;
  TFields5 = record x: array[1..78] of Byte; v: TItems2 end;
  PFields2 = ^TFields5;
  PByte = ^Byte;
  TItems3 = array[0..4999] of TStr12;
  TItem2 = record v: TStr77; x: array[1..1] of Byte end;
  TItems4 = array[1..822] of TItem2;
  PFields3 = ^TItems4;
  TItems5 = array[1..822] of TItem;
  PFields4 = ^TItems5;
  TFields6 = record x: array[1..1] of Byte; v: TItems5 end;
  PFields5 = ^TFields6;
  TItems6 = array[1..822] of TByteArray79;
  PFields6 = ^TItems6;
  TFields7 = record x: array[1..1] of Byte; v: Byte end;
  TItems7 = array[0..64999] of Byte;
var
  DownArea23Text: String absolute DownArea23;
  KeysArea30Text: String absolute KeysArea30;
  LogCArea2Text: String absolute LogCArea2;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  AllCharsView: TSet32 absolute AllChars;
  SetuArea9Value: Byte absolute SetuArea9;
  HostArea37Count: Longint absolute HostArea37;
  HostArea38Count: Longint absolute HostArea38;
  HostArea40Word: Word absolute HostArea40;
  KeyTAreaValue: Byte absolute KeyTArea;
  ConfigCharsView: TSet32 absolute ConfigChars;
  WritArea41Value: Byte absolute WritArea41;
  WritArea39Word: Word absolute WritArea39;
  HostArea29View: TItems3 absolute HostArea29;
procedure UpdateKeyTables(var Arg);
procedure UpdateKeyTables11(Arg: Byte);
implementation

{$F+}
procedure UpdateKeyTables(var Arg);
var
  Value: Byte;
begin
  Rewrite(Text(Arg));                                                 { Start a new file. }
  KeysArea22 := IOResult;
  if KeysArea22 = 0 then
  begin
    {$I+}WriteLn(Text(Arg), '%');
    WriteLn(Text(Arg), '% New costfile created '+ReadDateDosUti28+' '+DosUti28ReadTimeDosUti282);
    WriteLn(Text(Arg), '%');
    WriteLn(Text(Arg), '% Keywords:');
    WriteLn(Text(Arg), '%');
    for Value := 1 to 10 do
    begin
      WriteLn(Text(Arg), '% '+GetConnect(Value));                     { Finish the output line. }
    end;
    WriteLn(Text(Arg), '%');
    WriteLn(Text(Arg), '%             Days/DT Time-period Units/');
    WriteLn(Text(Arg), '%   Number    MTWTFSS Start-Stop  seconds');
    WriteLn(Text(Arg), '%-----------| |-----| |---------| |------|');
    WriteLn(Text(Arg), '4362          xxxxxxx 00:00-24:00       32');
    WriteLn(Text(Arg), 'ALL           xxxxxxx 00:00-24:00       75');
    {$I-}Close(Text(Arg));
    KeysArea22 := IOResult;
  end
  else
  begin
    TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
  end;
end;

{$F+}
procedure UpdateKeyTables11(Arg: Byte);
var
  Addr: Pointer;
  Total: Longint;
  Num: Word;
  Num2: Word;
  Dispatch4: TStr7;
  Temp: TStr13;
  Addr2: Pointer;
  Dispatch9: Word;
  Num3: Word;
  Temp2: TStr7;
  Dispatch15: TStr13;
  Num4: Word;
  Dispatch16: Word;
  Value2: Byte;
  Dispatch17: TByteArray3;
  Value3: Byte;
  Idx: Integer absolute Dispatch16;
  Num5: Word absolute Dispatch17;
  Total2: Longint absolute Dispatch16;
  Value4: Byte absolute Temp;
  Total3: Longint absolute Addr2;
  Idx2: Integer absolute Num4;
  Value5: Byte absolute Dispatch15;
  Temp3: TFields7 absolute Temp2;
  Temp4: TItems7 absolute Temp2;
  Value6: Byte absolute Addr2;
  Temp5: TView absolute Dispatch15;
  {$F+}
  procedure UpdateKeyTables2(InnerArg: String; var InnerArg2);
  begin
    TStr13(InnerArg2) := StriMessGetStriMess13(StriMessGetStriMess29(InnerArg, 1), [95], 32);
    TFields(InnerArg2).v := StriMessGetStriMess13(StriMessGetStriMess13(StriHelpGetStriHelp12(StriMessGetStriMess29(
  InnerArg, 2)), [46], 32), [88], 120);
    DownArea23Text := StriMessGetStriMess12(StriMessGetStriMess29(InnerArg, 3), [58]);
    { Extract the required part of the string. }
    TFields2(InnerArg2).v := Word(StriMessGetStriMess5(Copy(DownArea23Text, 1, 2)) * 60 + StriMessGetStriMess5(Copy(
  DownArea23Text, 3, 2)));
    TFields3(InnerArg2).v := Word(StriMessGetStriMess5(Copy(DownArea23Text, 6, 2)) * 60 + StriMessGetStriMess5(Copy(
  DownArea23Text, 8, 2)));
    TFields4(InnerArg2).v := StriMessGetStriMess5(StriMessGetStriMess29(InnerArg, 4));
  end;

  {$F+}
  procedure UpdateKeyTables3(var InnerArg2: OpenString);
  begin
    with Temp5 do
    begin
      InnerArg2 := StriMessClearStriMess(StriMessGetStriMess13(FieldText, [32], 95), 13)+' '+StriMessGetStriMess13(
  StriMessGetStriMess13(FieldText2, [32], 46), [254], 120)+
' '+StriMessGetStriMess3(FieldWord div 60, 2)+':'+StriMessGetStriMess3(FieldWord mod 60, 2)+'-'+StriMessGetStriMess3(
  FieldWord2 div 60, 2)+':'+
StriMessGetStriMess3(FieldWord2 mod 60, 2)+' '+StriMessGetStriMess(FieldCount, 8);
    end;
  end;

  {$F+}
  procedure UpdateKeyTables4;
  var
    Temp6: Boolean;
    Temp7: TByteArray3;
    Num6: Word absolute Temp7;
    Value7: Byte absolute Temp6;
  begin
    Temp6 := PbSeArea371 <> 0;
    for Num6 := 1 to Num5 do
    begin
      if StriHelpGetStriHelp12(StriMessGetStriMess29(PFields(Addr)^[Num6], 1))='@PAYBYPERIOD' then
      begin
        Temp6 := StriMessGetStriMess5(StriMessGetStriMess29(PFields(Addr)^[Num6], 2))<>0;
      end;
      PFields2(Addr)^.v[Num6].v := Value7;
    end;
  end;

  {$F+}
  function GetKeyTables: Byte;
  var
    Temp8: TByteArray257;
    Temp9: Text absolute Temp8;
    Value8: Byte absolute Temp8;
  begin
    GetKeyTables := 0;
    Value3 := 1;
    FillChar(PByte(Addr)^, 63200, 0);                                 { Initialise the work area. }
    Assign(Temp9, KeysArea30Text+HostArea29View[Arg]);
    Reset(Temp9);
    KeysArea22 := IOResult;
    if KeysArea22 <> 0 then
    begin
      if DialogsGetDialogs11('File not found, create new ?', 0, 1) <> 0 then
      begin
        UpdateKeyTables(Value8);
        Reset(Temp9);
        KeysArea22 := IOResult;                                       { Check the file operation. }
      end
      else
      begin
        Exit;
      end;
    end;
    if KeysArea22 = 0 then
    begin
      Num5 := 0;
      {$I+}while (Byte(Eof(Temp9)) = 0) and (Num5 < 800) do
      begin
        ReadLn(Temp9, LogCArea2Text);                                 { Read through the end of the line. }
        if (LogCArea2 <> 0) and (CostArea8 = 64) then
        begin
          LogCArea2Text := StriMessGetStriMess16(StriMessClearStriMess(StriMessGetStriMess29(LogCArea2Text, 1), 13)+' '+
  StriMessGetStriMess16(StriMessGetStriMess30(LogCArea2Text, 1)));
        end;
        Inc(Num5);
        PFields3(Addr)^[Num5].v := Copy(LogCArea2Text, 1, 78);
      end;
      {$I-}Close(Temp9);
      KeysArea22 := IOResult;
      GetKeyTables := 1;
    end;
    UpdateKeyTables4;
  end;

  {$F+}
  procedure UpdateKeyTables5;
  var
    Temp10: Text;
    Temp11: Text;
    Temp12: TFile absolute Temp11;
    Temp13: TFile absolute Temp10;
  begin
    Assign(Temp10, KeysArea30Text+'TERMINAT.TMP');                    { Associate the file with its DOS name. }
    Rewrite(Temp10);
    if IOResult = 0 then
    begin
      Assign(Temp11, KeysArea30Text+HostArea29View[Arg]);
      for WritArea38 := 1 to Num5 do
      begin
        if (PFields4(Addr)^[WritArea38].v <> 0) and not (PFields5(Addr)^.v[WritArea38].v in [37, 59,
64]) then
        begin
          UpdateKeyTables2(PFields(Addr)^[WritArea38], Value5);
          UpdateKeyTables3(PFields3(Addr)^[WritArea38].v);
        end;
        {$I+}WriteLn(Temp10, PFields(Addr)^[WritArea38]);
      end;
      {$I-}Close(Temp10);
      KeysArea22 := IOResult;                                         { Check the file operation. }
      Erase(Temp12);
      Rename(Temp13, KeysArea30Text+HostArea29View[Arg]);
      KeysArea22 := IOResult;
      Value3 := 1;
    end;
  end;

  {$F+}
  procedure UpdateKeyTables6(InnerArg3: Word; InnerArg2: Word);
  var
    Temp14: TStr81;
    Temp15: TStr80 absolute Temp14;
  begin
    if (PFields4(Addr)^[InnerArg2].v = 0) or (PFields5(Addr)^.v[InnerArg2].v in [37, 59, 64]) then
    begin
      LogCArea2Text := PFields(Addr)^[InnerArg2];
      if (LogCArea2 <> 0) and (CostArea8 = 64) then
      begin
        Temp15 := StriMessGetStriMess29(StriHelpGetStriHelp12(LogCArea2Text), 1);
        if (Temp14=GetConnect(2)) or (Temp14=GetConnect(3)) or (Temp14=GetConnect(4)) or (Temp14=GetConnect(5)) then
        begin
          LogCArea2Text := StriMessClearStriMess(Temp14, 13)+' '+StriMessGetStriMess43(StriMessGetStriMess5(
  StriMessGetStriMess29(LogCArea2Text, 2)));
        end;
      end;
    end
    else
    begin
      UpdateKeyTables2(PFields(Addr)^[InnerArg2], Value5);
      with Temp5 do
      begin
        LogCArea2Text := ' '+StriMessClearStriMess(StriMessGetStriMess13(FieldText, [32], 95), 13)+' '+
  StriMessGetStriMess13(FieldText2, [120], 254)+'  '+
StriMessGetStriMess3(FieldWord div 60, 2)+':'+StriMessGetStriMess3(FieldWord mod 60, 2)+'-'+StriMessGetStriMess3(
  FieldWord2 div 60, 2)+':'+
StriMessGetStriMess3(FieldWord2 mod 60, 2);
        if PFields2(Addr)^.v[InnerArg2].v = 0 then
        begin
          LogCArea2Text := LogCArea2Text+'               '+StriMessGetStriMess43(FieldCount);
        end
        else
        begin
          LogCArea2Text := LogCArea2Text+'               '+StriMessGetStriMess(FieldCount, 8);
        end;
      end;
    end;
    if (LogCArea2 = 0) or (CostArea8 in [37, 59]) then
    begin
      CostArea99 := CostArea21;
    end
    else if CostArea8 = 64 then
    begin
      CostArea99 := ModeArea44;
      LogCArea2Text := ' '+LogCArea2Text;
    end
    else
    begin
      CostArea99 := CostArea22;
    end;
    ColoSeleUpdateColoSele14(2, InnerArg3 + 3, StriMessClearStriMess(LogCArea2Text, 78));
  end;

  {$F+}
  procedure UpdateKeyTables7;
  begin
    ColoSeleUpdateColoSele10(2, Num4 + 3, 79, Num4 + 3, CostArea23);
    ColoSeleUpdateColoSele16(68, ScreenRows - 2, HostArea15, StriMessGetStriMess(Idx, 4)+'/'+StriMessClearStriMess(
  StriMessGetStriMess2(Num5), 4));
  end;

  {$F+}
  procedure UpdateKeyTables8;
  begin
    if Value2 >= Num5 then
    begin
      for WritArea38 := 1 to Num5 do
      begin
        UpdateKeyTables6(WritArea38, WritArea38);
      end;
      for WritArea38 := Num5 + 1 to Value2 do
      begin
        ColoSeleUpdateColoSele12(2, WritArea38 + 3, 79, WritArea38 + 3, CostArea22, 32);
      end;
    end
    else
    begin
      for WritArea38 := 1 to Value2 do
      begin
        if Num5>=Longint(Idx - Idx2) + WritArea38 then
        begin
          UpdateKeyTables6(WritArea38, Word(Longint(Idx - Idx2) + WritArea38));
        end
        else
        begin
          ColoSeleUpdateColoSele12(2, WritArea38 + 3, 79, WritArea38 + 3, CostArea22, 32);
        end;
      end;
    end;
    UpdateKeyTables7;
  end;

  {$F+}
  procedure UpdateKeyTables9;
  begin
    if Idx2 > 1 then
    begin
      UpdateKeyTables6(Num4, Dispatch16);
      Dec(Num4);
      Dec(Dispatch16);
      UpdateKeyTables7;
    end
    else if Idx > 1 then
    begin
      UpdateKeyTables6(Num4, Dispatch16);
      ColoSeleUpdateColoSele33(2, 2, 4, 79, ScreenRows - 3, 1, CostArea21);
      Dec(Dispatch16);
      UpdateKeyTables6(Num4, Dispatch16);
      UpdateKeyTables7;
    end;
  end;

  {$F+}
  procedure UpdateKeyTables10;
  begin
    if Longint(Idx)<Num5 then
    begin
      if Value2 > Idx2 then
      begin
        UpdateKeyTables6(Num4, Dispatch16);
        Inc(Num4);
        Inc(Dispatch16);
        UpdateKeyTables7;
      end
      else
      begin
        UpdateKeyTables6(Num4, Dispatch16);
        ColoSeleUpdateColoSele33(1, 2, 4, 79, ScreenRows - 3, 1, CostArea21);
        Inc(Dispatch16);
        UpdateKeyTables6(Num4, Dispatch16);
        UpdateKeyTables7;
      end;
    end;
  end;

begin
  if MaxAvail<67296 then                                              { Check the largest free heap block. }
  begin
    TermKeysUpdateTermKeys8('Need more memory', 1);
  end
  else
  begin
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, ScreenRows, CostArea20, CostArea21, 0, 0, HostArea15, '');
    ColoSeleUpdateColoSele26(1, 1, 80, ScreenRows - 2, CostArea20, 3, 1);
    CostArea99 := HostArea15;
    ColoSeleUpdateColoSele14(65, 1, Chr(ModeArea6)+' Cost editor '+Chr(ModeArea5));
    ColoSeleUpdateColoSele9(65, 1, CostArea20);
    ColoSeleUpdateColoSele9(79, 1, CostArea20);
    ColoSeleUpdateColoSele16(1, 3, CostArea20, #195+ClearStriMess(InfoArea, 78)+#180);
    ColoSeleUpdateColoSele16(66, ScreenRows - 2, CostArea20, Chr(ModeArea6)+'           '+Chr(ModeArea5));
    ColoSeleUpdateColoSele10(67, ScreenRows - 2, 77, ScreenRows - 2, HostArea15);
    LogCArea2Text := 'Units/minute or Period-seconds';
    ColoSeleUpdateColoSele16(3, 2, CostArea21, 'Phone #   Days:MTWTFSS  Hours        '+LogCArea2Text);
    LogCArea2Text := '^'+StriMessGetStriMess3(CostArea21, 3);
    DownArea23Text := '^'+StriMessGetStriMess3(ModeArea44, 3);
    ColoSeleUpdateColoSele17(2, ScreenRows - 1, DownArea23Text+'Enter'+LogCArea2Text+'=Edit Days:'+DownArea23Text+
  '1234567'+LogCArea2Text+' '+DownArea23Text+'D'+
LogCArea2Text+'=DT '+DownArea23Text+'A'+LogCArea2Text+'=Add '+DownArea23Text+'K'+LogCArea2Text+'=Keyword '+DownArea23Text+
  'C'+LogCArea2Text+'=Comment '+
DownArea23Text+'Ins'+LogCArea2Text+'/'+DownArea23Text+'Del'+LogCArea2Text+' '+DownArea23Text+'L'+LogCArea2Text+'=Reload '+
  DownArea23Text+'S'+LogCArea2Text+
'=Save');
    GetMem(Addr, 63200);                                              { Allocate the work area. }
    Num4 := 1;
    Dispatch16 := 1;
    Value2 := ScreenRows - 6;
    if GetKeyTables <> 0 then
    begin
      UpdateKeyTables8;
      repeat
        MoveCursor(2, Num4 + 3);
        LastKey := DosUti26GetDosUti2619(GetDosUti27);
        DosUti26UpdateDosUti2611('COSTMANA.HLP', '^hCost editor^n');
        if LastKey <> 27 then                                         { Check the keyboard input. }
        begin
          case LastKey of
            315:
              begin
                SetupIntlUpdateSetupIntl9;
              end;
            328:
              begin
                UpdateKeyTables9;
              end;
            336:
              begin
                UpdateKeyTables10;
              end;
            329:
              begin
                if Idx > 1 then
                begin
                  Dec(Dispatch16, Value2);
                  if Idx < 1 then
                  begin
                    Dispatch16 := 1;
                  end;
                  Num4 := 1;
                  UpdateKeyTables8;
                end;
              end;
            337:
              begin
                if Longint(Idx)<Num5 then
                begin
                  Inc(Dispatch16, Value2);
                  if Longint(Idx)>Num5 then
                  begin
                    Dispatch16 := Num5;
                  end;
                  if Value2 < Num5 then
                  begin
                    Num4 := Value2;
                  end
                  else
                  begin
                    Num4 := Num5;
                  end;
                  UpdateKeyTables8;
                end;
              end;
            327:
              begin
                if Idx > 1 then
                begin
                  Total2 := 65537;
                  UpdateKeyTables8;
                end;
              end;
            335:
              begin
                if Longint(Idx)<Num5 then
                begin
                  if Value2 < Num5 then
                  begin
                    Num4 := Value2;
                  end
                  else
                  begin
                    Num4 := Num5;
                  end;
                  Dispatch16 := Num5;
                  UpdateKeyTables8;
                end;
              end;
            67:
              begin
                if Num5 < 800 then
                begin
                  WritArea38 := 2;
                  if Longint(Num5)=Idx then
                  begin
                    WritArea38 := DialogsGetDialogs12('Comment line', 'Add at buttom', 'Insert', 0, 1);
                  end;
                  if WritArea38 = 2 then
                  begin
                    for WritArea38 := Num5 downto Dispatch16 do
                    begin
                      PFields6(Addr)^[WritArea38 + 1] := PFields6(Addr)^[WritArea38];
                    end;
                    WritArea38 := Dispatch16;
                  end
                  else if WritArea38 = 1 then
                  begin
                    WritArea38 := Num5 + 1;
                  end;
                  if WritArea38 > 0 then
                  begin
                    Value3 := 0;
                    PFields3(Addr)^[WritArea38].v := '% ';
                    LogCArea2 := 0;
                    TermKeysGetTermKeys17(LogCArea2, 'Comment text', 74, AllCharsView);
                    PFields3(Addr)^[WritArea38].v := PFields(Addr)^[WritArea38]+LogCArea2Text;
                    Inc(Num5);
                    UpdateKeyTables4;
                    UpdateKeyTables8;
                  end;
                end;
              end;
            75:
              begin
                if Num5 < 800 then
                begin
                  SetuArea9 := DialogsGetDialogs18('Select keyword', GetConnect(1), GetConnect(2), GetConnect(3),
  GetConnect(4),
GetConnect(5), GetConnect(6), GetConnect(7), GetConnect(8), GetConnect(9), GetConnect(10), 0, 1);
                  if SetuArea9 > 0 then
                  begin
                    WritArea38 := 2;
                    if Longint(Num5)=Idx then
                    begin
                      WritArea38 := DialogsGetDialogs12('New keyword', 'Add at buttom', 'Insert', 0, 1);
                    end;
                    if WritArea38 = 2 then
                    begin
                      for WritArea38 := Num5 downto Dispatch16 do
                      begin
                        PFields6(Addr)^[WritArea38 + 1] := PFields6(Addr)^[WritArea38];
                      end;
                      WritArea38 := Dispatch16;
                    end
                    else if WritArea38 = 1 then
                    begin
                      WritArea38 := Num5 + 1;
                    end;
                    if WritArea38 > 0 then
                    begin
                      Value3 := 0;
                      PFields3(Addr)^[WritArea38].v := StriMessClearStriMess(GetConnect(SetuArea9Value), 13)+' ';
                      case SetuArea9 of
                        1:
                          begin
                            LogCArea2 := 0;
                            TermKeysGetTermKeys17(LogCArea2, 'Information text', 50, AllCharsView);
                            PFields3(Addr)^[WritArea38].v := PFields(Addr)^[WritArea38]+LogCArea2Text;
                          end;
                        2:
                          begin
                            PFields3(Addr)^[WritArea38].v := PFields(Addr)^[WritArea38]+StriMessGetStriMess2(HostArea36);
                          end;
                        3:
                          begin
                            PFields3(Addr)^[WritArea38].v := PFields(Addr)^[WritArea38]+StriMessGetStriMess2(
  HostArea37Count);
                          end;
                        4:
                          begin
                            PFields3(Addr)^[WritArea38].v := PFields(Addr)^[WritArea38]+StriMessGetStriMess2(
  HostArea38Count);
                          end;
                        5:
                          begin
                            PFields3(Addr)^[WritArea38].v := PFields(Addr)^[WritArea38]+StriMessGetStriMess2(ConnArea28);
                          end;
                        6:
                          begin
                            PFields3(Addr)^[WritArea38].v := PFields(Addr)^[WritArea38]+StriMessGetStriMess2(HostArea39);
                          end;
                        7:
                          begin
                            PFields3(Addr)^[WritArea38].v := PFields(Addr)^[WritArea38]+StriMessGetStriMess2(
  HostArea40Word);
                          end;
                        8:
                          begin
                            PFields3(Addr)^[WritArea38].v := PFields(Addr)^[WritArea38]+StriHelpGetStriHelp12(
StriMessGetStriMess27(HostArea41));
                          end;
                        9:
                          begin
                            PFields3(Addr)^[WritArea38].v := PFields(Addr)^[WritArea38]+StriMessGetStriMess2(PbSeArea371);
                          end;
                        10:
                          begin
                            PFields3(Addr)^[WritArea38].v := PFields(Addr)^[WritArea38]+StriMessGetStriMess2(HostArea42);
                          end;
                      end;
                      Inc(Num5);
                      UpdateKeyTables4;
                      UpdateKeyTables8;
                    end;
                  end;
                end;
              end;
            65, 97, 338:
              begin
                if Num5 < 800 then
                begin
                  Value3 := 0;
                  Inc(Num5);
                  if LastKey = 338 then                               { Check the keyboard input. }
                  begin
                    for WritArea38 := Num5 - 1 downto Dispatch16 do
                    begin
                      PFields6(Addr)^[WritArea38 + 1] := PFields6(Addr)^[WritArea38];
                    end;
                    WritArea38 := Dispatch16;
                  end
                  else
                  begin
                    WritArea38 := Num5;
                  end;
                  if WritArea38 > 1 then
                  begin
                    SetuArea9 := WritArea38;
                    Dec(SetuArea9);
                    while (SetuArea9 > 0) and ((PFields4(Addr)^[SetuArea9].v = 0) or (PFields5(
Addr)^.v[SetuArea9].v in [37, 59, 64])) do
                    begin
                      Dec(SetuArea9);
                    end;
                    if SetuArea9 > 0 then
                    begin
                      UpdateKeyTables2(PFields(Addr)^[SetuArea9], Value4);
                      Dispatch15 := Temp;
                      Temp2 := Dispatch4;
                      Num3 := Num2;
                      Dispatch9 := Num;
                      Total3 := Total;
                      UpdateKeyTables3(PFields3(Addr)^[WritArea38].v);
                      WritArea38 := 10000;
                    end
                    else
                    begin
                      Dispatch15 := '_';
                      Temp2 := 'xxxxxxx';
                      Num3 := 0;
                      Dispatch9 := 1440;
                      Addr2 := nil;
                      UpdateKeyTables3(PFields3(Addr)^[WritArea38].v);
                      WritArea38 := 10000;
                    end;
                  end;
                  if WritArea38 <= 1 then
                  begin
                    Dispatch15 := '_';
                    Temp2 := 'xxxxxxx';
                    Num3 := 0;
                    Dispatch9 := 1440;
                    Addr2 := nil;
                    UpdateKeyTables3(PFields3(Addr)^[WritArea38].v);
                  end;
                  UpdateKeyTables4;
                  UpdateKeyTables8;
                end
                else
                begin
                  TermKeysUpdateTermKeys8('Maximum entries ('+StriMessGetStriMess2(800)+') has been reached', 1);
                end;
              end;
            339:
              begin
                if Num5 > 1 then
                begin
                  Value3 := 0;
                  for WritArea38 := Dispatch16 to Num5 do
                  begin
                    PFields6(Addr)^[WritArea38] := PFields6(Addr)^[WritArea38 + 1];
                  end;
                  Dec(Num5);
                  if Longint(Idx)>Num5 then
                  begin
                    Dispatch16 := Num5;
                  end;
                  if Longint(Idx2)>Num5 then
                  begin
                    Num4 := Num5;
                  end;
                  if Num4 = 0 then
                  begin
                    Num4 := 1;
                  end;
                  if Dispatch16 = 0 then
                  begin
                    Dispatch16 := 1;
                  end;
                  UpdateKeyTables8;
                end;
              end;
            49..55:
              begin
                if (PFields4(Addr)^[Dispatch16].v <> 0) and not (PFields5(Addr)^.v[Dispatch16].v in [37,
59, 64]) then
                begin
                  Value3 := 0;
                  UpdateKeyTables2(PFields(Addr)^[Dispatch16], Value5);
                  if Temp3.v <> 68 then
                  begin
                    if Temp4[LastKey - 48] = 32 then                  { Check the keyboard input. }
                    begin
                      Temp4[LastKey - 48] := 120;
                    end
                    else if Temp4[LastKey - 48] = 120 then
                    begin
                      Temp4[LastKey - 48] := 32;
                    end;
                  end;
                  UpdateKeyTables3(PFields3(Addr)^[Dispatch16].v);
                  UpdateKeyTables6(Num4, Dispatch16);
                  UpdateKeyTables7;
                end;
              end;
            68, 100:
              begin
                if (PFields4(Addr)^[Dispatch16].v <> 0) and not (PFields5(Addr)^.v[Dispatch16].v in [37,
59, 64]) then
                begin
                  Value3 := 0;
                  UpdateKeyTables2(PFields(Addr)^[Dispatch16], Value5);
                  if Copy(Temp2, 1, 3)<>'DT:' then                    { Extract the required part of the string. }
                  begin
                    Temp2 := 'DT:';
                  end;
                  KeyTAreaValue := 0;
                  CostArea := 1;
                  WritReseGetWritRese2(17, Num4 + 3, 7, Temp2);
                  CostArea := 0;
                  Temp2 := StriMessGetStriMess13(StriMessClearStriMess(Temp2, 7), [32], 46);
                  UpdateKeyTables3(PFields3(Addr)^[Dispatch16].v);
                  UpdateKeyTables6(Num4, Dispatch16);
                  UpdateKeyTables7;
                end;
              end;
            13, 32:
              begin
                Value3 := 0;
                UpdateKeyTables6(Num4, Dispatch16);
                if (PFields4(Addr)^[Dispatch16].v <> 0) and not (PFields5(Addr)^.v[Dispatch16].v in [37,
59, 64]) then
                begin
                  UpdateKeyTables2(PFields(Addr)^[Dispatch16], Value5);
                  SetuArea9 := WritReseGetWritRese2(3, Num4 + 3, 13, Dispatch15);
                  Dispatch15 := StriMessGetStriMess13(Dispatch15, [32], 95);
                  if Value5 = 0 then
                  begin
                    Dispatch15 := '_';
                  end;
                  if SetuArea9 <> 27 then
                  begin
                    LogCArea2Text := StriMessGetStriMess3(Num3 div 60, 2)+':'+StriMessGetStriMess3(Num3 mod 60, 2);
                    SetuArea9 := DosUti26GetDosUti2611(26, Num4 + 3, CostArea22, SetuArea17, 5, LogCArea2Text,
  ConfigCharsView+[58]);
                    LogCArea2Text := StriMessGetStriMess12(LogCArea2Text, [58]);
                    { Extract the required part of the string. }
                    Num3 := Word(StriMessGetStriMess5(Copy(LogCArea2Text, 1, 2)) * 60 + StriMessGetStriMess5(Copy(
  LogCArea2Text, 3, 2)));
                  end;
                  if SetuArea9 <> 27 then
                  begin
                    LogCArea2Text := StriMessGetStriMess3(Dispatch9 div 60, 2)+':'+StriMessGetStriMess3(Dispatch9 mod 60,
  2);
                    SetuArea9 := DosUti26GetDosUti2611(32, Num4 + 3, CostArea22, SetuArea17, 5, LogCArea2Text,
  ConfigCharsView+[58]);
                    LogCArea2Text := StriMessGetStriMess12(LogCArea2Text, [58]);
                    Dispatch9 := Word(StriMessGetStriMess5(Copy(LogCArea2Text, 1, 2)) * 60 + StriMessGetStriMess5(Copy(
  LogCArea2Text, 3, 2)));
                  end;
                  if PFields2(Addr)^.v[Dispatch16].v = 0 then
                  begin
                    if SetuArea9 <> 27 then
                    begin
                      SetuArea9 := DosUti26GetDosUti2617(50, Num4 + 3, CostArea22, SetuArea17, 10, 999999999, Value6);
                    end;
                  end
                  else
                  begin
                    SetuArea9 := DosUti26GetDosUti2616(50, Num4 + 3, CostArea22, SetuArea17, 10, 999999999, Value6);
                  end;
                  UpdateKeyTables3(PFields3(Addr)^[Dispatch16].v);
                end
                else if PFields5(Addr)^.v[Dispatch16].v = 64 then
                begin
                  LogCArea2Text := StriMessGetStriMess16(StriMessGetStriMess30(PFields(Addr)^[Dispatch16], 1));
                  DownArea23Text := StriMessGetStriMess29(PFields(Addr)^[Dispatch16], 1);
                  if (DownArea23Text=GetConnect(2)) or (DownArea23Text=GetConnect(3)) or (DownArea23Text=GetConnect(4))
  or (
DownArea23Text=GetConnect(5)) then
                  begin
                    WritArea41 := StriMessGetStriMess5(LogCArea2Text);
                    SetuArea9 := DosUti26GetDosUti2617(17, Num4 + 3, CostArea22, SetuArea17, 10, 999999999,
  WritArea41Value);
                    if SetuArea9 = 13 then
                    begin
                      PFields3(Addr)^[Dispatch16].v := StriMessClearStriMess(DownArea23Text, 13)+' '+StriMessGetStriMess2(
  WritArea41);
                    end;
                  end
                  else if DownArea23Text=GetConnect(8) then
                  begin
                    if LogCArea2Text='ON' then
                    begin
                      LogCArea2Text := 'OFF';
                    end
                    else
                    begin
                      LogCArea2Text := 'ON';
                    end;
                    PFields3(Addr)^[Dispatch16].v := StriMessClearStriMess(DownArea23Text, 13)+' '+LogCArea2Text;
                  end
                  else if (DownArea23Text=GetConnect(6)) or (DownArea23Text=GetConnect(10)) then
                  begin
                    ClosArea71 := Word(StriMessGetStriMess5(LogCArea2Text));
                    SetuArea9 := DosUti26GetDosUti2612(17, Num4 + 3, CostArea22, SetuArea17, 3, 255, ClosArea71);
                    if SetuArea9 = 13 then
                    begin
                      PFields3(Addr)^[Dispatch16].v := StriMessClearStriMess(DownArea23Text, 13)+' '+StriMessGetStriMess2(
  ClosArea71);
                    end;
                  end
                  else if (DownArea23Text=GetConnect(7)) or (DownArea23Text=GetConnect(9)) then
                  begin
                    WritArea39Word := Word(StriMessGetStriMess5(LogCArea2Text));
                    SetuArea9 := DosUti26GetDosUti2614(17, Num4 + 3, CostArea22, SetuArea17, 5, 65535, WritArea39);
                    if SetuArea9 = 13 then
                    begin
                      PFields3(Addr)^[Dispatch16].v := StriMessClearStriMess(DownArea23Text, 13)+' '+StriMessGetStriMess2(
  WritArea39Word);
                    end;
                  end
                  else
                  begin
                    SetuArea9 := WritReseGetWritRese2(17, Num4 + 3, 50, LogCArea2Text);
                    if SetuArea9 = 13 then
                    begin
                      PFields3(Addr)^[Dispatch16].v := StriMessClearStriMess(DownArea23Text, 13)+' '+LogCArea2Text;
                    end;
                  end;
                end
                else
                begin
                  SetuArea9 := WritReseGetWritRese2(2, Num4 + 3, 76, PFields3(Addr)^[Dispatch16].v);
                  if (PFields4(Addr)^[Dispatch16].v <> 0) and not (PFields5(Addr)^.v[Dispatch16].v in [37,
64]) then
                  begin
                    PFields3(Addr)^[Dispatch16].v := '%'+PFields(Addr)^[Dispatch16];
                  end;
                  if PFields4(Addr)^[Dispatch16].v = 0 then
                  begin
                    PFields3(Addr)^[Dispatch16].v := '%';
                  end;
                end;
                UpdateKeyTables4;
                UpdateKeyTables8;
                UpdateKeyTables7;
              end;
            76, 108:
              begin
                if GetKeyTables <> 0 then
                begin
                  UpdateKeyTables8;
                end
                else
                begin
                  TermKeysUpdateTermKeys8('Could not open file', 1);
                  LastKey := 65535;                                   { Check the keyboard input. }
                end;
              end;
            83, 115:
              begin
                UpdateKeyTables5;
                TermKeysUpdateTermKeys8('Cost file has been saved', 1);
              end;
          end;
          if LastKey <> 65535 then
          begin
            LastKey := 0;                                             { Check the keyboard input. }
          end;
        end;
      until (LastKey = 27) or (LastKey = 301);
      if (Value3 = 0) and (DialogsGetDialogs11('Save changes', 1, 1) <> 0) then
      begin
        UpdateKeyTables5;
      end;
    end
    else
    begin
      TermKeysUpdateTermKeys8('Could not open file', 1);
    end;
    FreeMem(Addr, 63200);                                             { Return the work area to the heap. }
    ColoSeleUpdateColoSele28;
    LastKey := 0;
  end;
end;

end.
