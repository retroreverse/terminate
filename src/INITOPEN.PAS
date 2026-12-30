{ Open files at startup. }
{$G+,A+}
unit InitOpen;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, TermKeys, DosUti26, ColoSele, DosUti27, StriMess, OpCrt;
type
  TItem = record v: Byte; x: array[1..75] of Byte end;
  TItems = array[1..854] of TItem;
  TFields = record x: array[1..71] of Byte; v: TItems end;
  PFields = ^TFields;
  TItem2 = record v: Pointer; x: array[1..72] of Byte end;
  TItems2 = array[1..854] of TItem2;
  TFields2 = record x: array[1..72] of Byte; v: TItems2 end;
  PFields2 = ^TFields2;
  PString = ^String;
  TItems3 = array[0..811] of TStr79;
  TItems4 = array[1..855] of TItem;
  PFields3 = ^TItems4;
  TItem3 = record v: TStr70; x: array[1..5] of Byte end;
  TItems5 = array[1..855] of TItem3;
  PFields4 = ^TItems5;
  PFields5 = ^TStr40;
  TItems6 = array[1..855] of TStr75;
  PFields6 = ^TItems6;
var
  WritArea38Index: Integer absolute WritArea38;
  LogCArea2Text: String absolute LogCArea2;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  InfoArea19View2: TItems3 absolute InfoArea19;
procedure UpdateInitOpen(var Arg: OpenString);
implementation

{$F+}
procedure UpdateInitOpen(var Arg: OpenString);
var
  Addr: Pointer;
  Num: Word;
  Num2: Word;
  Num3: Word;
  Idx: Integer;
  Temp: TByteArray1;
  vCb: Byte absolute Idx;
  Idx2: Integer absolute Num2;
  vAi: Integer absolute Num3;
  vCw: Word absolute Idx;
  vAb: Byte absolute Num3;
  Value: Byte absolute Arg;
  {$F+}
  function InitOpenReadInit(InnerArg: Word): String;
  begin
    if PFields(Addr)^.v[InnerArg].v = 0 then
    begin
      InitOpenReadInit := PString(PFields2(Addr)^.v[InnerArg].v)^;
    end
    else
    begin
      InitOpenReadInit := InfoArea19View2[PFields(Addr)^.v[InnerArg].v];
    end;
  end;

begin
  Value := 0;
  if MemAvail<20000 then                                              { Check available heap space. }
  begin
    Exit;
  end;
  if TermKeysSetReset3('FAX\TERMINAT.FAX') <> 0 then
  begin
    GetMem(Addr, 22800);
    for WritArea38Index := 1 to 300 do
    begin
      PFields3(Addr)^[WritArea38].v := 0;
      PFields(Addr)^.v[WritArea38].v := 0;
      PFields2(Addr)^.v[WritArea38].v := nil;
    end;
    Num := 0;
    for WritArea38Index := 1 to 7 do
    begin
      {$I+}ReadLn(LogCArea20);
    end;
    for WritArea38Index := 1 to 8 do
    begin
      ReadLn(LogCArea20, LogCArea2Text);                              { Read through the end of the line. }
      InfoArea19View2[WritArea38] := Copy(LogCArea2Text, 7, 80);
    end;
    ReadLn(LogCArea20);
    while (Byte(Eof(LogCArea20)) = 0) and (Num < 300) do
    begin
      Inc(Num);
      ReadLn(LogCArea20, LogCArea2Text);
      PFields4(Addr)^[Num].v := Copy(LogCArea2Text, 1, 70);
      ReadLn(LogCArea20, LogCArea2Text);
      { Extract the required part of the string. }
      if (LogCArea2 <> 0) and (Copy(LogCArea2Text, 1, 4)='@DEF') then
      begin
        PFields(Addr)^.v[Num].v := Word(StriMessGetStriMess5(Chr(InitArea)));
        if not (PFields(Addr)^.v[Num].v in [1..8]) then
        begin
          PFields(Addr)^.v[Num].v := 1;
        end;
      end
      else
      begin
        GetMem(PFields2(Addr)^.v[Num].v, 41);                         { Allocate the work area. }
        PFields5(PFields2(Addr)^.v[Num].v)^ := Copy(LogCArea2Text, 1, 40);
      end;
    end;
    {$I-}Close(LogCArea20);
    KeysArea22 := IOResult;
    WriteMemory(ScreenCols - 70, 1, ScreenCols - 1, 22, CostArea20, CostArea21, 3, 0, HostArea15, ' Fax init strings ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele14(1, 0, Chr(ModeArea6)+' Total faxmodems : '+StriMessGetStriMess(Num, 3)+' '+Chr(ModeArea5));
    Num2 := 1;
    Num3 := 1;
    repeat
      DosUti26UpdateDosUti2611('FAXMANAG.HLP', '^hInitstring^n');
      CostArea99 := CostArea21;
      for Idx := 1 to 20 do
      begin
        ColoSeleUpdateColoSele14(1, vCb, StriMessClearStriMess(Copy(' '+PFields6(Addr)^[Word(Longint(Idx2 - vAi) + vCw)],
  1, 68), 68));
      end;
      ColoArea12 := 0;
      ColoSeleUpdateColoSele16(1, ScreenRows, 7, StriMessClearStriMess('Init: '+InitOpenReadInit(Num2), ScreenCols));
      ColoArea12 := 1;
      ColoSeleUpdateColoSele10(1, vAb, 68, vAb, CostArea23);
      MoveCursor(2, vAb);                                             { Position the cursor in the window. }
      LastKey := GetDosUti27;
      if LastKey <> 27 then
      begin
        case LastKey of
          315:
            begin
              SetupIntlUpdateSetupIntl9;
            end;
          328:
            begin
              if Idx2 > 1 then
              begin
                Dec(Num2);
              end;
              if vAi > 1 then
              begin
                Dec(Num3);
              end;
            end;
          336:
            begin
              if Longint(Idx2)<Num then
              begin
                Inc(Num2);
                if vAi < 20 then
                begin
                  Inc(Num3);
                end;
              end;
            end;
          327:
            begin
              Num2 := 1;
              Num3 := 1;
            end;
          335:
            begin
              Num2 := Num;
              if Num < 20 then
              begin
                Num3 := Num;
              end
              else
              begin
                Num3 := 20;
              end;
            end;
          329:
            begin
              Dec(Num2, 10);
              Dec(Num3, 10);
              if Idx2 < 1 then
              begin
                Num2 := 1;
              end;
              if vAi < 1 then
              begin
                Num3 := 1;
              end;
            end;
          337:
            begin
              Inc(Num2, 20);
              if Longint(Idx2)>Num then
              begin
                Num2 := Num;
              end;
              if Num < 20 then
              begin
                Num3 := Num;
              end
              else
              begin
                Num3 := 20;
              end;
            end;
          13, 32:
            begin
              Arg := InitOpenReadInit(Num2);
              LastKey := 27;                                          { Check the keyboard input. }
            end;
        end;
      end;
    until (LastKey = 27) or (LastKey = 255);
    LastKey := 0;
    ColoSeleUpdateColoSele28;
    for WritArea38 := 1 to Num do
    begin
      if PFields(Addr)^.v[WritArea38].v = 0 then
      begin
        FreeMem(PFields2(Addr)^.v[WritArea38].v, 41);                 { Return the work area to the heap. }
      end;
    end;
    FreeMem(Addr, 22800);
    KeysArea22 := IOResult;
  end
  else
  begin
    TermKeysUpdateTermKeys8('Could not open FAX\TERMINAT.FAX', 1);
  end;
end;

end.
