{ Time-zone selector. }
{$G+,A+}
unit Zones;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, Dialogs, CounCode, DosUti26, ColoSele, DosUti27, TimeSlic, StriMess,
  OpCrt;
type
  TItems = array[1..32500] of Word;
var
  WritArea103Text: String absolute WritArea103;
  WritArea38Index: Integer absolute WritArea38;
  DownArea6Value: Byte absolute DownArea6;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  ZoneAreaIndex: Integer absolute ZoneArea;
  ZoneArea3Index: Integer absolute ZoneArea3;
function FormatZones(Arg: Word): String;
function ZonesReadTime(Arg: Word): String;
procedure ZonesClearTime2;
implementation

{$F+}
function FormatZones(Arg: Word): String;
var
  Num: TStr3;
  Num2: Word;
  Value: Byte absolute Num;
  Idx: Integer absolute Num2;
  Idx2: Integer absolute Arg;
begin
  Value := 0;
  FormatZones := '         ';
  if Idx2 mod 60 <> 0 then
  begin
    Num2 := Idx2 mod 60;
    if Idx < 0 then
    begin
      Num2 := Num2 * 65535;
    end;
    Num := '.'+StriMessGetStriMess2(Idx);
  end;
  if (Idx2 > 0) or (Idx2 mod 60 > 0) then
  begin
    FormatZones := '+'+StriMessGetStriMess2(Idx2 div 60)+Num+'      ';
  end
  else if Arg = 65506 then
  begin
    FormatZones := '-0.30      ';
  end
  else if Idx2 < 0 then
  begin
    FormatZones := StriMessGetStriMess2(Idx2 div 60)+Num+'      ';
  end;
end;

{$F+}
function ZonesReadTime(Arg: Word): String;
var
  Value2: Word;
  Num: Word;
  Num2: Word;
  Num3: Word;
  Num4: Word;
  Temp: TStr1;
  vCb: Byte absolute Temp;
  Idx3: Integer absolute Value2;
  Idx2: Integer absolute Arg;
begin
  Temp := WritArea103Text;
  if vCb = 0 then
  begin
    Temp := '.';
  end;
  GetTime(Num, Num2, Num3, Num4);                                     { Read the system clock. }
  Value2 := Word(Longint(Num * 60 + Num2) + Idx2);
  if Idx3 < 0 then
  begin
    Value2 := Value2 + 1440;
  end
  else if Idx3 >= 1440 then
  begin
    Value2 := Value2 - 1440;
  end;
  ZonesReadTime := StriMessGetStriMess3(Idx3 div 60, 2)+Temp+StriMessGetStriMess3(Idx3 mod 60, 2)+Temp+
  StriMessGetStriMess3(Num3, 2);
end;

{$F+}
procedure ZonesClearTime2;
var
  Value3: Byte;
  Value2: Byte;
  Num: Word;
  Num2: Word;
  Num3: Word;
  Temp: TByteArray4;
  Idx4: Integer;
  vEb: Byte absolute Idx4;
  vCb: Byte absolute Temp;
  vCi: Integer absolute Temp;
  vEw: Word absolute Idx4;
  vCw: Word absolute Temp;
  Value4: Byte absolute Num2;
  Value5: Byte absolute Num3;
  Idx: Integer absolute Num2;
  Idx5: Integer absolute Num3;
  Temp2: TItems absolute Idx4;
  Idx6: Integer absolute Num;
begin
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, CostArea20, CostArea21, 3, 0, HostArea15,
  ' Greenwich Mean Time (G.M.T.) & time zones ');
  ColoSeleUpdateColoSele22;
  ColoSeleUpdateColoSele14(2, 2, 'Greenwich Mean Time');
  ColoSeleUpdateColoSele14(2, 4, 'Your country');
  ColoSeleUpdateColoSele16(2, 6, ModeArea44, 'Time zones');
  ColoSeleUpdateColoSele16(3, 7, CostArea21, 'Lowest      GMT');
  ColoSeleUpdateColoSele14(3, 8, 'Highest     GMT');
  ColoSeleUpdateColoSele14(3, 9, 'Your zone   GMT');
  ColoSeleUpdateColoSele14(2, 11, 'Other country');
  ColoSeleUpdateColoSele16(2, 13, ModeArea44, 'Time zones');
  ColoSeleUpdateColoSele16(3, 14, CostArea21, 'Lowest      GMT');
  ColoSeleUpdateColoSele14(3, 15, 'Highest     GMT');
  ColoSeleUpdateColoSele14(3, 16, 'Zone used   GMT');
  ColoSeleUpdateColoSele16(0, 18, CostArea20, #195+ClearStriMess(196, 78)+#180);
  ColoSeleUpdateColoSele14(0, 22, #195+ClearStriMess(196, 78)+#180);
  ColoSeleUpdateColoSele16(2, 19, CostArea21, 'TAB         Move between lines              C  Country list');
  ColoSeleUpdateColoSele14(2, 20, 'LEFT/RIGHT  Change GMT time or time zone');
  ColoSeleUpdateColoSele14(2, 21, 'UP/DOWN     Change country');
  ColoSeleUpdateColoSele9(46, 19, ModeArea44);
  ColoSeleUpdateColoSele10(2, 19, 11, 21, ModeArea44);
  ColoSeleUpdateColoSele14(7, 23, 'This function does not handle daylight saving time (summer time)');
  FillChar(vEb, 12, 0);                                               { Initialise the work area. }
  if ZoneArea2 = 0 then
  begin
    ZoneArea2 := CounCodeGetCounCode3(PbSeArea53);
  end;
  Num := 65535;
  Value3 := 1;
  Value2 := 3;
  if ZoneArea = 65535 then
  begin
    CounCodeGetCounCode6(ZoneArea2, vCb, vEb);
    ZoneArea := (Idx4 + vCi) div 2 * (-1);
  end;
  repeat
    if Value2 = 1 then
    begin
      MoveCursor(2, 2);                                               { Position the cursor in the window. }
      ColoSeleUpdateColoSele16(1, 2, ModeArea44, #254);
      ColoSeleUpdateColoSele16(1, 4, CostArea21, ' ');
      ColoSeleUpdateColoSele16(1, 11, CostArea21, ' ');
    end
    else if Value2 = 2 then
    begin
      MoveCursor(2, 4);
      ColoSeleUpdateColoSele16(1, 2, CostArea21, ' ');
      ColoSeleUpdateColoSele16(1, 4, ModeArea44, #254);
      ColoSeleUpdateColoSele16(1, 11, CostArea21, ' ');
    end
    else
    begin
      MoveCursor(2, 11);                                              { Position the cursor in the window. }
      ColoSeleUpdateColoSele16(1, 2, CostArea21, ' ');
      ColoSeleUpdateColoSele16(1, 4, CostArea21, ' ');
      ColoSeleUpdateColoSele16(1, 11, ModeArea44, #254);
    end;
    ColoSeleUpdateColoSele16(16, 4, CostArea22, StriMessGetStriMess(CounCodeGetCounCode2(ZoneArea2), 3)+'  '+
  StriMessClearStriMess(GetCountry(ZoneArea2), 40));
    CounCodeGetCounCode6(ZoneArea2, vCb, vEb);
    if ZoneArea3 = 65535 then
    begin
      ZoneArea3 := (Idx4 + vCi) div 2;
    end;
    ColoSeleUpdateColoSele14(18, 7, FormatZones(vEw));
    ColoSeleUpdateColoSele14(18, 8, FormatZones(vCw));
    ColoSeleUpdateColoSele14(18, 9, FormatZones(ZoneArea3));
    ColoSeleUpdateColoSele16(16, 11, CostArea22, StriMessGetStriMess(CounCodeGetCounCode2(Value3), 3)+'  '+
  StriMessClearStriMess(GetCountry(Value3), 40));
    CounCodeGetCounCode6(Value3, Value4, Value5);
    ColoSeleUpdateColoSele14(18, 14, FormatZones(Num3));
    ColoSeleUpdateColoSele14(18, 15, FormatZones(Num2));
    if Num = 65535 then
    begin
      Num := (Idx + Idx5) div 2;
    end;
    ColoSeleUpdateColoSele14(18, 16, FormatZones(Num));
    while KeyReady = 0 do
    begin
      ColoSeleUpdateColoSele16(30, 2, CostArea22, ZonesReadTime(ZoneArea));
      for WritArea38Index := 1 to 2 do
      begin
        ColoSeleUpdateColoSele14(30, WritArea38 + 6, ZonesReadTime(Temp2[WritArea38] + ZoneArea));
      end;
      ColoSeleUpdateColoSele14(30, 9, ZonesReadTime(ZoneArea + ZoneArea3));
      for WritArea38Index := 1 to 3 do
      begin
        ColoSeleUpdateColoSele14(30, WritArea38 + 13, ZonesReadTime(Temp2[WritArea38 + 3] + ZoneArea));
      end;
      TimeSlicUpdateTimeSlic;
    end;
    if DownArea6Value <> 0 then
    begin
      DialogsUpdateMenu;
      ColoSeleUpdateColoSele28;
      Exit;
    end;
    DosUti26UpdateDosUti2611('TERMINAT.HLP', '^hGreenwich Mean Time^n');
    LastKey := GetDosUti27;                                           { Check the keyboard input. }
    case LastKey of
      315:
        begin
          SetupIntlUpdateSetupIntl9;
        end;
      67, 99:
        begin
          DialogsUpdateDialogs14;
        end;
      9:
        begin
          Inc(Value2);
          if Value2 > 3 then
          begin
            Value2 := 1;
          end;
        end;
      328:
        begin
          if Value2 = 1 then
          begin
          end
          else if Value2 = 2 then
          begin
            Dec(ZoneArea2);
            if ZoneArea2 = 0 then
            begin
              ZoneArea2 := 80;
            end;
            ZoneArea3 := 65535;
          end
          else
          begin
            Dec(Value3);
            if Value3 = 0 then
            begin
              Value3 := 80;
            end;
            Num := 65535;
          end;
        end;
      336:
        begin
          if Value2 = 1 then
          begin
          end
          else if Value2 = 2 then
          begin
            Inc(ZoneArea2);
            if ZoneArea2 > 80 then
            begin
              ZoneArea2 := 1;
            end;
            ZoneArea3 := 65535;
          end
          else
          begin
            Inc(Value3);
            if Value3 > 80 then
            begin
              Value3 := 1;
            end;
            Num := 65535;
          end;
        end;
      331:
        begin
          if Value2 = 1 then
          begin
            Dec(ZoneArea, 30);
            if ZoneAreaIndex < -720 then
            begin
              ZoneArea := 720;
            end;
          end
          else if Value2 = 2 then
          begin
            Dec(ZoneArea3, 30);
            if ZoneArea3Index < -720 then
            begin
              ZoneArea3 := 720;
            end;
          end
          else if Value2 = 3 then
          begin
            Dec(Num, 30);
            if Idx6 < -720 then
            begin
              Num := 720;
            end;
          end;
        end;
      333:
        begin
          if Value2 = 1 then
          begin
            Inc(ZoneArea, 30);
            if ZoneAreaIndex > 720 then
            begin
              ZoneArea := 64816;
            end;
          end
          else if Value2 = 2 then
          begin
            Inc(ZoneArea3, 30);
            if ZoneArea3Index > 720 then
            begin
              ZoneArea3 := 64816;
            end;
          end
          else if Value2 = 3 then
          begin
            Inc(Num, 30);
            if Idx6 > 720 then
            begin
              Num := 64816;
            end;
          end;
        end;
    end;
  until LastKey = 27;                                                 { Check the keyboard input. }
  LastKey := 0;
  ColoSeleUpdateColoSele28;
end;

end.
