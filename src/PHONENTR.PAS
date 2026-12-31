{ Phonebook entries. }
{$G+,A+}
unit PhonEntr;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, TermScr, PbFiles, LogCfg, TermKeys, EntrUser, DosUti26, ColoSele,
  DosUti28, DosUti27, TimeSlic, MousAsse, StriMess, OpCrt;
type
  TFields = record x: array[1..222] of Byte; v: Byte end;
  TItems = array[0..16249] of Pointer;
  PFields = ^TFields;
  TFields2 = record x: array[1..2] of Byte; v: String end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..33] of Byte; v: String end;
  PFields3 = ^TFields3;
  TFields4 = record x: array[1..2] of Byte; v: TStr30 end;
  PFields4 = ^TFields4;
  TFields5 = record x: array[1..33] of Byte; v: TStr24 end;
  PFields5 = ^TFields5;
  TFields6 = record x: array[1..58] of Byte; v: Byte end;
  PFields6 = ^TFields6;
  TFields7 = record x: array[1..2] of Byte; v: Byte end;
  PFields7 = ^TFields7;
  PWord = ^Word;
  TFields8 = record x: array[1..77] of Byte; v: Byte end;
  PFields8 = ^TFields8;
var
  EntrArea12Value: Byte absolute EntrArea12;
  EntrArea11Index: Integer absolute EntrArea11;
  LogCArea3Index: Integer absolute LogCArea3;
  EntrArea11Value: Byte absolute EntrArea11;
  LogCArea3Value: Byte absolute LogCArea3;
  PbFiArea8Ptr: Pointer absolute PbFiArea8;
  PbFiArea2Value: Byte absolute PbFiArea2;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  WritArea96Word: Word absolute WritArea96;
  PbFiArea8View: TItems absolute PbFiArea8;
function GetPhonEntr(Arg: TStr8; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: Byte): Byte;
implementation

{$F+}
function GetPhonEntr(Arg: TStr8; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: Byte): Byte;
var
  Temp: Shortint;
  vBb: Byte absolute Temp;
  {$F+}
  procedure UpdatePhonEntr(InnerArg: Word; InnerArg2: Word);
  begin
    if InnerArg2 > 0 then
    begin
      ColoSeleUpdateColoSele16(1, InnerArg + 4, PFields(PbFiArea8View[InnerArg2])^.v, StriMessGetStriMess(InnerArg2, 3)+
  '  '+StriMessClearStriMess(PFields2(
PbFiArea8View[InnerArg2])^.v, 30)+' '+StriMessClearStriMess(PFields3(PbFiArea8View[InnerArg2])^.v, 25));
    end;
  end;

  {$F+}
  procedure PhonEntrUpdatePhonEntr;
  begin
    ColoSeleUpdateColoSele10(1, EntrArea12 + 4, 61, EntrArea12 + 4, InfoArea13);
    MoveCursor(1, EntrArea12 + 4);                                    { Position the cursor in the window. }
  end;

  {$F+}
  procedure PhonEntrUpdatePhonEntr2;
  begin
    UpdatePhonEntr(EntrArea12, EntrArea11);
  end;

  {$F+}
  procedure PhonEntrUpdatePhonEntr3;
  begin
    if EntrArea12 > 1 then
    begin
      PhonEntrUpdatePhonEntr2;
      Dec(EntrArea12Value);
      Dec(EntrArea11);
      PhonEntrUpdatePhonEntr;
    end
    else if EntrArea11Index > 1 then
    begin
      PhonEntrUpdatePhonEntr2;
      ColoSeleUpdateColoSele33(2, 1, 5, 61, ScreenRows - 3, 1, InfoArea12);
      Dec(EntrArea11);
      UpdatePhonEntr(EntrArea12, EntrArea11);
      PhonEntrUpdatePhonEntr;
    end;
  end;

  {$F+}
  procedure PhonEntrUpdatePhonEntr4;
  begin
    if EntrArea11Index < LogCArea3Index then
    begin
      if EntrArea12 < Temp then
      begin
        PhonEntrUpdatePhonEntr2;
        Inc(EntrArea12Value);
        Inc(EntrArea11);
        PhonEntrUpdatePhonEntr;
      end
      else
      begin
        PhonEntrUpdatePhonEntr2;
        ColoSeleUpdateColoSele33(1, 1, 5, 61, ScreenRows - 3, 1, InfoArea12);
        Inc(EntrArea11);
        UpdatePhonEntr(EntrArea12, EntrArea11);
        PhonEntrUpdatePhonEntr;
      end;
    end;
  end;

  {$F+}
  procedure PhonEntrUpdatePhonEntr5;
  var
    Idx: Integer;
    Num: Word absolute Idx;
  begin
    if EntrArea11Index > LogCArea3Index then
    begin
      EntrArea11 := LogCArea3;
    end;
    if EntrArea11Index < 1 then
    begin
      EntrArea11 := 1;
    end;
    if EntrArea12 > EntrArea11Index then
    begin
      EntrArea12Value := EntrArea11Value;
    end
    else if EntrArea12 > Temp then
    begin
      EntrArea12Value := vBb;
    end;
    if EntrArea12 < 1 then
    begin
      EntrArea12Value := 1;
    end;
    if LogCArea3 = 0 then
    begin
      ColoSeleUpdateColoSele12(1, 4, 61, Temp + 4, InfoArea12, 32);
    end
    else
    begin
      for Idx := 1 to Temp do
      begin
        if EntrArea11Index - EntrArea12 + Idx <= LogCArea3Index then
        begin
          UpdatePhonEntr(Num, EntrArea11Index - EntrArea12 + Idx);
        end
        else
        begin
          ColoSeleUpdateColoSele12(1, Num + 4, 61, Num + 4, InfoArea12, 32);
        end;
      end;
    end;
    PhonEntrUpdatePhonEntr;
  end;

  {$F+}
  procedure PhonEntrUpdatePhone;
  begin
    if EntrArea11Index < LogCArea3Index then
    begin
      if Temp < LogCArea3Index then
      begin
        EntrArea12Value := vBb;
      end
      else
      begin
        EntrArea12Value := LogCArea3Value;
      end;
      EntrArea11 := LogCArea3;
      PhonEntrUpdatePhonEntr5;
    end;
  end;

begin
  Word(Arg5) := 65535;
  GetPhonEntr := 0;
  if ClosArea65 = 0 then
  begin
    SetSize;
  end;
  if ClosArea65 = 0 then
  begin
    TermKeysUpdateTermKeys8('Could not open phonebook', 1);
  end
  else
  begin
    PFields4(PbFiArea8Ptr)^.v := String(Arg2);
    PFields5(PbFiArea8Ptr)^.v := String(Arg3);
    PFields6(PbFiArea8Ptr)^.v := Byte(Arg4);
    WriteMemory(CentreCol - 23, 1, CentreCol + 40, ScreenRows, CostArea20, CostArea21, 3, 1, HostArea15,
  ' Pick phone entry ');
    ColoSeleUpdateColoSele16(0, 2, CostArea20, Chr(CostArea6)+ClearStriMess(InfoArea, 61)+Chr(CostArea7));
    ColoSeleUpdateColoSele14(0, 4, Chr(CostArea6)+ClearStriMess(InfoArea, 61)+Chr(CostArea7));
    ColoSeleUpdateColoSele14(2, 0, Chr(ModeArea6)+' '+PbFiArea2+'.FON'+' '+Chr(ModeArea5));
    ColoSeleUpdateColoSele10(3, 0, PbFiArea2Value + 8, 0, HostArea15);
    ColoSeleUpdateColoSele16(2, 1, CostArea21, 'Enter to select  Edit  Add  Manual number');
    ColoSeleUpdateColoSele10(2, 1, 6, 1, ModeArea44);
    ColoSeleUpdateColoSele9(19, 1, ModeArea44);
    ColoSeleUpdateColoSele9(25, 1, ModeArea44);
    ColoSeleUpdateColoSele9(30, 1, ModeArea44);
    ColoSeleUpdateColoSele14(3, 3, '#  Name                           Number');
    vBb := ScreenRows - 7;                                            { Allow for the current screen height. }
    PhonEntrUpdatePhonEntr5;
    repeat
      DosUti26UpdateDosUti2611('FAXMANAG.HLP', '^hPick phone entry^n');
      if ConnArea <> 0 then
      begin
        UpdateMousAsse;
      end;
      while MousAsseGetMousAsse2 = 0 do
      begin
        if (WritArea98 > 0) and (WritArea98<DosUti28GetDosUti28(6)) then
        begin
          TermScrUpdateTermScr7(1, 1);
        end;
        TimeSlicUpdateTimeSlic;
      end;
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;                                       { Check the keyboard input. }
      end
      else
      begin
        LastKey := MousAsseGetMousAsse;
      end;
      if LastKey = 60928 then
      begin
        LastKey := 27;
      end;
      MousAsseUpdateMousAsse;
      case LastKey of                                                 { Check the keyboard input. }
        61184:
          begin
            if EntrArea10 > 5 then
            begin
              Dec(EntrArea10, 5);
              if (EntrArea10 <= LogCArea3Index) and (EntrArea10 <= Temp) then
              begin
                if EntrArea10 < EntrArea12 then
                begin
                  Dec(EntrArea11, EntrArea12 - EntrArea10);
                  Dec(EntrArea12Value, Lo(Word(EntrArea12 - EntrArea10)));
                end
                else if EntrArea10 > EntrArea12 then
                begin
                  Inc(EntrArea11, EntrArea10 - EntrArea12);
                  Inc(EntrArea12Value, Lo(Word(EntrArea10 - EntrArea12)));
                end;
                LastKey := 13;                                        { Check the keyboard input. }
              end;
            end;
          end;
        315:
          begin
            SetupIntlUpdateSetupIntl9;
          end;
        328:
          begin
            PhonEntrUpdatePhonEntr3;
          end;
        336:
          begin
            PhonEntrUpdatePhonEntr4;
          end;
        329:
          begin
            if EntrArea11Index > 1 then
            begin
              if Temp < EntrArea11Index then
              begin
                Dec(EntrArea11, Temp);
              end
              else
              begin
                EntrArea11 := 1;
              end;
              EntrArea12Value := 1;
              PhonEntrUpdatePhonEntr5;
            end;
          end;
        337:
          begin
            if EntrArea11Index < LogCArea3Index then
            begin
              Inc(EntrArea11, Temp);
              if EntrArea11Index > LogCArea3Index then
              begin
                EntrArea11 := LogCArea3;
              end;
              if Temp < LogCArea3Index then
              begin
                EntrArea12Value := vBb;
              end
              else
              begin
                EntrArea12Value := LogCArea3Value;
              end;
              PhonEntrUpdatePhonEntr5;
            end;
          end;
        327:
          begin
            if EntrArea11Index > 1 then
            begin
              EntrArea11 := 1;
              EntrArea12Value := 1;
              PhonEntrUpdatePhonEntr5;
            end;
          end;
        335:
          begin
            PhonEntrUpdatePhone;
          end;
        69, 101:
          begin
            if LogCArea3Index > 0 then
            begin
              EntrUserUpdateEntrUser3(EntrArea11, Arg6);
              PhonEntrUpdatePhonEntr5;
            end;
          end;
        65, 97:
          begin
            if (TermKeysGetTermKeys2(2) <> 0) and (LogCArea3Index < 500) then
            begin
              Inc(LogCArea3);
              GetMem(PbFiArea8View[LogCArea3], 249);                  { Allocate the work area. }
              ClearLogCfg(PFields7(PbFiArea8View[LogCArea3])^.v);
              PWord(PbFiArea8View[LogCArea3])^ := 0;
              if LogCArea3Index > 1 then
              begin
                PFields(PbFiArea8View[LogCArea3])^.v := PFields(PbFiArea8View[LogCArea3 -
1])^.v;
              end;
              WritArea96Word := LogCArea3;
              PhonEntrUpdatePhone;
              EntrUserUpdateEntrUser3(EntrArea11, Arg6);
              EntrArea11 := 1;
              PhonEntrUpdatePhone;
            end;
          end;
        77, 109:
          begin
            GetPhonEntr := 1;
            PFields8(PbFiArea8Ptr)^.v := 1;
            TStr30(Arg2) := PFields2(PbFiArea8Ptr)^.v;
            TStr24(Arg3) := PFields3(PbFiArea8Ptr)^.v;
            Byte(Arg4) := PFields6(PbFiArea8Ptr)^.v;
            Word(Arg5) := 0;
            ColoSeleUpdateColoSele28;
            Exit;
          end;
      end;
    until (LastKey = 27) or (LastKey = 13) or (LastKey = 65535);      { Check the keyboard input. }
    if LastKey = 65535 then
    begin
      GetPhonEntr := 1;
    end
    else if LastKey = 13 then
    begin
      GetPhonEntr := 1;
      TStr30(Arg2) := PFields2(PbFiArea8View[EntrArea11])^.v;
      TStr24(Arg3) := PFields3(PbFiArea8View[EntrArea11])^.v;
      Byte(Arg4) := PFields6(PbFiArea8View[EntrArea11])^.v;
      Word(Arg5) := EntrArea11;
    end;
    ColoSeleUpdateColoSele28;
  end;
end;

end.
