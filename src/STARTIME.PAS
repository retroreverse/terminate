{ Start time. }
{$G+,A+}
unit StarTime;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, TermKeys, DosUti22, DosUti26, ColoSele, DosUti28, StriMess, OpCrt;
var
  ScrArea15Value: Byte absolute ScrArea15;
  ScrArea18Value: Byte absolute ScrArea18;
  StarArea6Value: Byte absolute StarArea6;
  ScrArea16Word: Word absolute ScrArea16;
  ScrArea33Text: String absolute ScrArea33;
  DownArea21Word: Word absolute DownArea21;
  DownArea21Value: Byte absolute DownArea21;
  StarArea7Value: Byte absolute StarArea7;
  StarArea7Flag: Boolean absolute StarArea7;
  WritArea38Index: Integer absolute WritArea38;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  ConfigCharsView: TSet32 absolute ConfigChars;
  LogCArea2Text: String absolute LogCArea2;
  SetuArea9Value: Byte absolute SetuArea9;
procedure UpdateStarTime(Arg: Byte);
procedure StarTimeUpdateStarTime;
function GetStarTime(Arg2: Word; Arg3: Word; Arg4: Word; Arg: Word): Byte;
procedure StarTimeCloseStart;
implementation

{$F+}
procedure UpdateStarTime(Arg: Byte);
begin
  if DosUti22GetDosUti226 <> 0 then
  begin
    TermKeysUpdateTermKeys8('No CD in drive', 1);
  end
  else if DosUti22GetDosUti2216(Arg) <> 0 then
  begin
    DosUti22ClearDosUti229(DosUti22GetDosUti2214(Arg), DosUti22ClearDosUti223 - DosUti22GetDosUti22(DosUti22GetDosUti2214(
  Arg)));
  end
  else if DosUti22GetDosUti229 <> 0 then
  begin
    TermKeysUpdateTermKeys8('Not an audio CD', 1);
  end
  else
  begin
    TermKeysUpdateTermKeys8('Not an audio CD-ROM', 1);
  end;
end;

{$F+}
procedure StarTimeUpdateStarTime;
begin
  CostArea99 := CostArea22;
  if ScrArea15Value = 0 then
  begin
    if ScrArea18Value = 2 then
    begin
      TermKeysUpdateTermKeys9('A problem with Windows: MSCDEX only works in standard mode', 60, 1);
    end
    else
    begin
      TermKeysUpdateTermKeys9('MSCDEX.EXE must be installed', 30, 1);
    end;
  end
  else if DosUti22GetDosUti224(StarArea6Value + 1) = 0 then
  begin
    TermKeysUpdateTermKeys9('No CDROM drives detected', 30, 1);
  end
  else
  begin
    ColoSeleUpdateColoSele14(22, 10, StriMessGetStriMess28(Ord(DosUti22GetDosUti226 = 0)));
    ColoSeleUpdateColoSele14(22, 11, StriMessGetStriMess28(DosUti22GetDosUti227));
    if DosUti22GetDosUti228 <> 0 then
    begin
      ColoSeleUpdateColoSele14(22, 12, 'Yes');
    end
    else
    begin
      ColoSeleUpdateColoSele14(22, 12, 'Only cooked');
    end;
    ColoSeleUpdateColoSele14(22, 13, StriMessGetStriMess28(DosUti22GetDosUti229));
    if DosUti22GetDosUti2211 <> 0 then
    begin
      ColoSeleUpdateColoSele14(22, 14, 'Yes');
    end
    else
    begin
      ColoSeleUpdateColoSele14(22, 14, 'Only HSG');
    end;
    ColoSeleUpdateColoSele14(22, 15, StriMessGetStriMess28(DosUti22GetDosUti2210));
    if ScrArea16Word = 0 then
    begin
      ColoSeleUpdateColoSele14(22, 17, '<2.00');
    end
    else
    begin
      ColoSeleUpdateColoSele14(22, 17, StriMessGetStriMess2(ScrArea17)+ScrArea33Text+StriMessGetStriMess3(ScrArea16, 2)+
  ' ');
    end;
    if (DosUti22GetDosUti226 = 0) and (DosUti22GetDosUti229 <> 0) and (DosUti22GetDosUti2216(DosUti22GetDosUti2212) <> 0)
  then
    begin
      ColoSeleUpdateColoSele14(22, 16, DosUti22GetDosUti223(DosUti22ClearDosUti223));
      WritArea38 := DosUti22GetDosUti2213;
      SetuArea9 := WritArea38;
      if SetuArea9 > 20 then
      begin
        SetuArea9 := 20;
      end;
      ColoSeleUpdateColoSele11(46, 3, 57, 22, 32);
      ColoSeleUpdateColoSele11(66, 3, 77, 22, 32);
      for DownArea21Word := 1 to SetuArea9 do
      begin
        ColoSeleUpdateColoSele14(46, DownArea21Word + 2, Copy(DosUti22GetDosUti222(DosUti22GetDosUti2214(
  DownArea21Value)), 1, 5)+'  '+Copy(DosUti22GetDosUti223(DosUti22GetDosUti2219(DownArea21Value)), 1,
5));
      end;
      if WritArea38 > 40 then
      begin
        WritArea38 := 40;
      end;
      if WritArea38 > 20 then
      begin
        for DownArea21Word := SetuArea9 + 1 to WritArea38 do
        begin
          ColoSeleUpdateColoSele14(66, DownArea21Word - 18, Copy(DosUti22GetDosUti222(DosUti22GetDosUti2214(
  DownArea21Value)), 1, 5)+'  '+Copy(DosUti22GetDosUti223(DosUti22GetDosUti2219(DownArea21Value)),
1, 5));
        end;
      end;
    end;
  end;
end;

{$F+}
function GetStarTime(Arg2: Word; Arg3: Word; Arg4: Word; Arg: Word): Byte;
var
  Value: Byte;
  Temp: Shortint absolute Value;
begin
  GetStarTime := 0;
  if (DosUti28GetDosUti282(6) mod 10<>0) or (KeyReady <> 0) then
  begin
    Exit;
  end;
  if (ScrArea15Value <> 0) and (DosUti22GetDosUti226 = 0) and (DosUti22GetDosUti229 <> 0) then
  begin
    CostArea99 := CostArea22;
    if (DosUti22ClearDosUti224 = 255) or (DosUti22GetDosUti226 = 0) and (StarArea7Value = 0) then
    begin
      TermKeysUpdateTermKeys8('CD changed', 1);
      DosUti22UpdateDosUti225;
      UpdateStarTime(1);
      StarTimeUpdateStarTime;
      DosUti28ReadTimeDosUti28(6);
      while (DosUti28GetDosUti28(6)<3) and (DosUti22ClearDosUti224 = 255) do
      begin
      end;
      StarArea7Value := 1;
    end;
    if DosUti22GetDosUti226 <> 0 then
    begin
      Exit;
    end;
    if DosUti22GetDosUti2216(DosUti22GetDosUti2217) = 0 then
    begin
      Exit;
    end;
    Value := DosUti22GetDosUti2217;
    WritArea41 := DosUti22GetDosUti2218;
    WritArea42 := DosUti22GetDosUti2219(Value);
    if DosUti22GetDosUti226 <> 0 then
    begin
      Exit;
    end;
    if Value = 255 then
    begin
      CostArea99 := ModeArea44;
      ColoSeleUpdateColoSele14(32, 21, 'Index');
      UpdateDosUti28(10);
      Exit;
    end
    else
    begin
      ColoSeleUpdateColoSele14(32, 21, '     ');
    end;
    ColoSeleUpdateColoSele14(22, 18, StriMessGetStriMess2(Temp)+' ');
    ColoSeleUpdateColoSele14(22, 19, DosUti22GetDosUti222(DosUti22GetDosUti2214(Value)));
    ColoSeleUpdateColoSele14(22, 20, DosUti22GetDosUti223(WritArea42));
    if WritArea41>0 then
    begin
      ColoSeleUpdateColoSele14(22, 21, DosUti22GetDosUti223(WritArea41));
      if WritArea42 - WritArea41>0 then
      begin
        ColoSeleUpdateColoSele14(22, 22, DosUti22GetDosUti223(WritArea42 - WritArea41));
      end;
    end;
    ColoSeleUpdateColoSele14(22, 23, StriMessGetStriMess28(DosUti22GetDosUti2215(Value)));
  end
  else
  begin
    StarArea7Value := 0;
  end;
end;

{$F+}
procedure StarTimeCloseStart;
begin
  KeysArea := 1;
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, CostArea20, CostArea21, 3, 0, 0, '');
  ColoSeleUpdateColoSele22;
  StarArea7Flag := DosUti22GetDosUti226 = 0;
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele14(20, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele11(20, 1, 20, 23, CostArea5);
  ColoSeleUpdateColoSele14(20, 24, Chr(CostArea4));
  ColoSeleUpdateColoSele26(39, 2, 44, 23, CostArea20, 1, 0);
  ColoSeleUpdateColoSele26(59, 2, 64, 23, CostArea20, 1, 0);
  ColoSeleUpdateColoSele14(44, 2, #194+ClearStriMess(InfoArea, 14)+#194+Chr(InfoArea)+Chr(InfoArea)+Chr(InfoArea)+Chr(
  InfoArea)+#194+ClearStriMess(InfoArea,
14)+Chr(CostArea7));
  ColoSeleUpdateColoSele14(39, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(39, 1, Chr(CostArea5));
  ColoSeleUpdateColoSele14(39, 2, Chr(CostArea6));
  ColoSeleUpdateColoSele14(0, 9, Chr(CostArea6)+ClearStriMess(InfoArea, 19)+Chr(CostArea7));
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Play');
  ColoSeleUpdateColoSele14(2, 2, 'Stop');
  ColoSeleUpdateColoSele14(2, 3, 'Resume');
  ColoSeleUpdateColoSele14(2, 4, 'Next');
  ColoSeleUpdateColoSele14(2, 5, 'Previous');
  ColoSeleUpdateColoSele14(2, 6, 'Eject');
  ColoSeleUpdateColoSele14(2, 7, 'Close tray');
  if DosUti22GetDosUti227 <> 0 then
  begin
    ColoSeleUpdateColoSele14(2, 8, 'Unlock CD door');
  end
  else
  begin
    ColoSeleUpdateColoSele14(2, 8, 'Lock CD door');
  end;
  ColoSeleUpdateColoSele14(2, 10, 'CD in drive');
  ColoSeleUpdateColoSele14(2, 11, 'Door locked');
  ColoSeleUpdateColoSele14(2, 12, 'Raw and cooked');
  ColoSeleUpdateColoSele14(2, 13, 'Data and Audio');
  ColoSeleUpdateColoSele14(2, 14, 'HSG and Red book');
  ColoSeleUpdateColoSele14(2, 15, 'Audiomanipulation');
  ColoSeleUpdateColoSele14(2, 16, 'Volume size');
  ColoSeleUpdateColoSele14(2, 17, 'MSCDEX Version');
  ColoSeleUpdateColoSele14(2, 18, 'Track');
  ColoSeleUpdateColoSele14(2, 19, 'Track start');
  ColoSeleUpdateColoSele14(2, 20, 'Total track time');
  ColoSeleUpdateColoSele14(2, 21, 'Track time');
  ColoSeleUpdateColoSele14(2, 22, 'Track time left');
  ColoSeleUpdateColoSele14(2, 23, 'Copyrighted track');
  ColoSeleUpdateColoSele14(40, 1, 'Song  Start Length  Song  Start Length');
  for WritArea38Index := 1 to 20 do
  begin
    ColoSeleUpdateColoSele14(41, WritArea38 + 2, StriMessGetStriMess(WritArea38, 2));
    ColoSeleUpdateColoSele14(61, WritArea38 + 2, StriMessGetStriMess(WritArea38 + 20, 2));
  end;
  if ScrArea16Word <> 65535 then
  begin
    StarArea6Value := DosUti22GetDosUti225;
  end;
  StarTimeUpdateStarTime;
  ClosArea71 := 1;
  repeat
    DosUti26UpdateDosUti2611('CDROMPLA.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    SetuArea12 := @GetStarTime;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 8, ClosArea71, CostArea23, 1, 19, 0);
    SetuArea12 := @GetDosUti26;
    if LastKey = 13 then
    begin
      if ScrArea15Value = 0 then
      begin
        TermKeysUpdateTermKeys9('MSCDEX.EXE must be installed', 30, 1);
      end
      else
      begin
        case ClosArea71 of
          1:
            begin
              LogCArea2 := 0;
              SetuArea9 := TermKeysGetTermKeys17(LogCArea2, 'Number', 8, ConfigCharsView);
              SetuArea9 := Word(StriMessGetStriMess5(LogCArea2Text));
              if (SetuArea9 > 0) and (DosUti22GetDosUti2213 >= SetuArea9) then
              begin
                if DosUti22GetDosUti226 <> 0 then
                begin
                  DosUti22UpdateDosUti226;
                end;
                DosUti22ClearDosUti2210;
                UpdateStarTime(SetuArea9Value);
              end;
            end;
          2:
            begin
              DosUti22ClearDosUti2210;
            end;
          3:
            begin
              DosUti22ClearDosUti2211;
            end;
          4:
            begin
              DosUti22ClearDosUti2210;
              if Shortint(DosUti22GetDosUti2217) = DosUti22GetDosUti2213 then
              begin
                SetuArea9 := 1;
              end
              else
              begin
                SetuArea9 := Shortint(DosUti22GetDosUti2217) + 1;
              end;
              UpdateStarTime(SetuArea9Value);
            end;
          5:
            begin
              DosUti22ClearDosUti2210;
              if Shortint(DosUti22GetDosUti2217) = DosUti22GetDosUti2212 then
              begin
                SetuArea9 := DosUti22GetDosUti2213;
              end
              else
              begin
                SetuArea9 := Shortint(DosUti22GetDosUti2217) - 1;
              end;
              UpdateStarTime(SetuArea9Value);
            end;
          6:
            begin
              DosUti22ClearDosUti2210;
              DosUti22UpdateDosUti223;
            end;
          7:
            begin
              DosUti22ClearDosUti2210;
              DosUti22UpdateDosUti226;
            end;
          8:
            begin
              DosUti22UpdateDosUti224(Ord(DosUti22GetDosUti227 = 0));
              CostArea99 := CostArea21;
              if DosUti22GetDosUti227 <> 0 then
              begin
                ColoSeleUpdateColoSele14(2, 8, 'Unlock CD door');
              end
              else
              begin
                ColoSeleUpdateColoSele14(2, 8, 'Lock CD door  ');
              end;
              CostArea99 := CostArea22;
              ColoSeleUpdateColoSele14(22, 11, StriMessGetStriMess28(DosUti22GetDosUti227));
            end;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  LastKey := 0;
  ColoSeleUpdateColoSele28;
  KeysArea := 0;
end;

end.
