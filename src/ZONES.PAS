{ Time-zone selector. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit Zones;
interface
uses Imports;
function FormatZones(Arg: integer): string;
function ZonesReadTime(Arg: integer): string;
procedure ShowZonesTime;
implementation

{ Update Idx2, Idx. }
function FormatZones(Arg: integer): string;
var
  Idx: TStr3;
  Idx2: integer;
  Value: byte absolute Idx;

begin
  Value := 0;
  FormatZones := '         ';
  if Arg mod 60<>0 then begin
    Idx2 := Arg mod 60;
    if Idx2<0 then begin
      Idx2 := (-1)*Idx2;
    end;
    Idx := '.'+LongStr(Idx2);
  end;
  if (Arg>0) or (Arg mod 60>0) then begin
    FormatZones := '+'+LongStr(Arg div 60)+Idx+'      ';
  end else if Arg=(-30) then begin
    FormatZones := '-0.30      ';
  end else if Arg<0 then begin
    FormatZones := LongStr(Arg div 60)+Idx+'      ';
  end;
end;


{ Call GetTime and compute the return value. }
function ZonesReadTime(Arg: integer): string;
var
  Value2: integer;
  Idx: word;
  Idx2: word;
  Idx3: word;
  Temp: TByteArray2;  { argument to GetTime }
  Idx4: TStr1;
  Value3: byte absolute Idx4;

begin
  Idx4 := ProtArea20;
  if Value3=0 then begin
    Idx4 := '.';
  end;
  GetTime(Idx, Idx2, Idx3, Temp);                                     { Read the system clock. }
  Value2 := 60*Idx+Idx2+Arg;
  if Value2<0 then begin
    Value2 := Value2+1440;
  end else if Value2>=1440 then begin
    Value2 := Value2-1440;
  end;
  ZonesReadTime := ZeroPad(Value2 div 60, 2)+Idx4+ZeroPad(Value2 mod 60, 2)+Idx4+ZeroPad(Idx3, 2);
end;


{ Fill the buffer at Idx5. }
procedure ShowZonesTime;
var
  Value4: byte;
  Value2: byte;
  Idx: integer;
  Idx2: integer;
  Idx3: integer;
  Temp: TByteArray2;  { temp }
  Idx4: integer;
  Idx5: integer;
  Temp2: TItems absolute Idx5;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea26, UserArea28, 3, 0, UserArea27,
    ' Greenwich Mean Time (G.M.T.) & time zones ');
  RunWindows4;
  WriteAt(2, 2, 'Greenwich Mean Time');
  WriteAt(2, 4, 'Your country');
  WriteColourAt(2, 6, ModeArea37, 'Time zones');
  WriteColourAt(3, 7, UserArea28, 'Lowest      GMT');
  WriteAt(3, 8, 'Highest     GMT');
  WriteAt(3, 9, 'Your zone   GMT');
  WriteAt(2, 11, 'Other country');
  WriteColourAt(2, 13, ModeArea37, 'Time zones');                     { Display the text with its screen attribute. }
  WriteColourAt(3, 14, UserArea28, 'Lowest      GMT');
  WriteAt(3, 15, 'Highest     GMT');
  WriteAt(3, 16, 'Zone used   GMT');
  WriteColourAt(0, 18, UserArea26, 'Ã'+RepeatChar(196, 78)+'´');
  WriteAt(0, 22, 'Ã'+RepeatChar(196, 78)+'´');
  WriteColourAt(2, 19, UserArea28, 'TAB         Move between lines              C  Country list');
  WriteAt(2, 20, 'LEFT/RIGHT  Change GMT time or time zone');
  WriteAt(2, 21, 'UP/DOWN     Change country');
  PutCellAttr(46, 19, ModeArea37);
  ColourRect(2, 19, 11, 21, ord(ModeArea37));
  WriteAt(7, 23, 'This function does not handle daylight saving time (summer time)');
  fillchar(Idx5, 12, 0);                                              { Initialise the work area. }
  if ZoneArea2=0 then begin
    ZoneArea2 := GetCountry4(PbSeArea57);
  end;
  Idx := -1;
  Value4 := 1;
  Value2 := 3;
  if ZoneArea=(-1) then begin
    GetCountry11(ZoneArea2, Idx4, Idx5);
    ZoneArea := (Idx5+Idx4) div 2*(-1);
  end;
  repeat
    if Value2=1 then begin
      UpdateOpCrt5(2, 2);
      WriteColourAt(1, 2, ModeArea37, 'þ');                           { Display the text with its screen attribute. }
      WriteColourAt(1, 4, UserArea28, ' ');
      WriteColourAt(1, 11, UserArea28, ' ');
    end else if Value2=2 then begin
      UpdateOpCrt5(2, 4);
      WriteColourAt(1, 2, UserArea28, ' ');
      WriteColourAt(1, 4, ModeArea37, 'þ');
      WriteColourAt(1, 11, UserArea28, ' ');
    end else begin
      UpdateOpCrt5(2, 11);
      WriteColourAt(1, 2, UserArea28, ' ');                           { Display the text with its screen attribute. }
      WriteColourAt(1, 4, UserArea28, ' ');
      WriteColourAt(1, 11, ModeArea37, 'þ');
    end;
    WriteColourAt(16, 4, SetuArea17, NumberField(GetCountry10(ZoneArea2), 3)+'  '+PadRight(GetCountry9(ZoneArea2), 40));
    GetCountry11(ZoneArea2, Idx4, Idx5);
    if ZoneArea3=(-1) then begin
      ZoneArea3 := (Idx5+Idx4) div 2;
    end;
    WriteAt(18, 7, FormatZones(Idx5));
    WriteAt(18, 8, FormatZones(Idx4));
    WriteAt(18, 9, FormatZones(ZoneArea3));
    { Display the text with its screen attribute. }
    WriteColourAt(16, 11, SetuArea17, NumberField(GetCountry10(Value4), 3)+'  '+PadRight(GetCountry9(Value4), 40));
    GetCountry11(Value4, Idx2, Idx3);
    WriteAt(18, 14, FormatZones(Idx3));
    WriteAt(18, 15, FormatZones(Idx2));
    if Idx=(-1) then begin
      Idx := (Idx2+Idx3) div 2;
    end;
    WriteAt(18, 16, FormatZones(Idx));
    while not GetScreSave do begin
      WriteColourAt(30, 2, SetuArea17, ZonesReadTime(ZoneArea));
      for CallArea4 := 1 to 2 do begin
        WriteAt(30, CallArea4+6, ZonesReadTime(Temp2[CallArea4]+word(ZoneArea)));
      end;
      WriteAt(30, 9, ZonesReadTime(ZoneArea+ZoneArea3));
      for CallArea4 := 1 to 3 do begin
        WriteAt(30, CallArea4+13, ZonesReadTime(Temp2[CallArea4+3]+word(ZoneArea)));
      end;
      TaskEnvUpdateTaskEnv5;
    end;
    if StarArea12<>0 then begin
      ShowDialogsConfiguration;
      CloseWindow;
      exit;
    end;
    SetHelpTopic('TERMINAT.HLP', '^hGreenwich Mean Time^n');          { Select help for this screen. }
    LastKey := ScreSaveGetScreSave;
    case LastKey of
      315: begin
        SetupIntlUpdateSetupIntl15;
      end;
      67, 99: begin
        RunDialogs2;
      end;
      9: begin
        inc(Value2);
        if Value2>3 then begin
          Value2 := 1;
        end;
      end;
      328: begin
        if Value2=1 then begin
        end else if Value2=2 then begin
          dec(ZoneArea2);
          if ZoneArea2=0 then begin
            ZoneArea2 := 81;
          end;
          ZoneArea3 := -1;
        end else begin
          dec(Value4);
          if Value4=0 then begin
            Value4 := 81;
          end;
          Idx := -1;
        end;
      end;
      336: begin
        if Value2=1 then begin
        end else if Value2=2 then begin
          inc(ZoneArea2);
          if ZoneArea2>81 then begin
            ZoneArea2 := 1;
          end;
          ZoneArea3 := -1;
        end else begin
          inc(Value4);
          if Value4>81 then begin
            Value4 := 1;
          end;
          Idx := -1;
        end;
      end;
      331: begin
        if Value2=1 then begin
          dec(ZoneArea, 30);
          if ZoneArea<(-720) then begin
            ZoneArea := 720;
          end;
        end else if Value2=2 then begin
          dec(ZoneArea3, 30);
          if ZoneArea3<(-720) then begin
            ZoneArea3 := 720;
          end;
        end else if Value2=3 then begin
          dec(Idx, 30);
          if Idx<(-720) then begin
            Idx := 720;
          end;
        end;
      end;
      333: begin
        if Value2=1 then begin
          inc(ZoneArea, 30);
          if ZoneArea>720 then begin
            ZoneArea := -720;
          end;
        end else if Value2=2 then begin
          inc(ZoneArea3, 30);
          if ZoneArea3>720 then begin
            ZoneArea3 := -720;
          end;
        end else if Value2=3 then begin
          inc(Idx, 30);
          if Idx>720 then begin
            Idx := -720;
          end;
        end;
      end;
    end;
  until LastKey=27;                                                   { Check the keyboard input. }
  LastKey := 0;
  CloseWindow;
end;

end.
