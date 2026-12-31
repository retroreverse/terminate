{ Time-zone selector. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit Zones;
interface
uses TTypes;
function FormatZones(Arg: integer): string;
function ZonesReadTime(Arg: integer): string;
procedure ShowZonesTime;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, Dialogs, WinPick, KeyInput, TaskEnv, Windows, StrUtil, Country, OpCrt;
var
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  ZoneFlagView: TStr1 absolute ZoneFlag;
{ Format zones. }
function FormatZones(Arg: integer): string;
var
  Buf194: array[1..4] of byte;
  Val: byte absolute Buf194;
  Temp: TStr3 absolute Buf194;
  Buf195: array[1..2] of byte;
  Idx: integer absolute Buf195;
begin
  Val := 0;
  FormatZones := '         ';
  if (Arg mod 60)<>0 then begin
    Idx := Arg mod 60;
    if Idx<0 then begin
      Idx := (-1) * Idx;
    end;
    Temp := '.'+LongStr(Idx);
  end;
  if (Arg>0) or ((Arg mod 60)>0) then begin
    FormatZones := '+'+LongStr(Arg div 60)+Temp+'      ';
  end else begin
    if Arg=(-30) then begin
      FormatZones := '-0.30      ';
    end else begin
      if Arg<0 then begin
        FormatZones := LongStr(Arg div 60)+Temp+'      ';
      end;
    end;
  end;
end;
{ Read the system clock. }
function ZonesReadTime(Arg: integer): string;
var
  Buf196: array[1..2] of byte;
  Idx2: integer absolute Buf196;
  Buf194: array[1..2] of byte;
  Num6: word absolute Buf194;
  Buf195: array[1..2] of byte;
  Num7: word absolute Buf195;
  Buf197: array[1..2] of byte;
  Num8: word absolute Buf197;
  Buf198: array[1..2] of byte;
  Num9: word absolute Buf198;
  Buf199: array[1..2] of byte;
  Val2: byte absolute Buf199;
  Temp2: TStr1 absolute Buf199;
begin
  Temp2 := ZoneFlagView;
  if Val2=0 then begin
    Temp2 := '.';
  end;
  gettime(Num6, Num7, Num8, Num9);
  Idx2 := ((60 * Num6) + Num7) + Arg;
  if Idx2<0 then begin
    Idx2 := Idx2 + 1440;
  end else begin
    if Idx2>=1440 then begin
      Idx2 := Idx2 - 1440;
    end;
  end;
  ZonesReadTime := ZeroPad(Idx2 div 60, 2)+Temp2+ZeroPad(Idx2 mod 60, 2)+Temp2+ZeroPad(Num8, 2);
end;
{ Greenwich Mean Time settings and help. }
procedure ShowZonesTime;
var
  Val3: byte;
  Val4: byte absolute Val3;
  Buf194: array[1..3] of byte;
  Num6: word absolute Buf194;
  Val5: byte;
  Val6: byte absolute Val5;
  Buf197: array[1..3] of byte;
  Idx3: integer absolute Buf197;
  Buf198: array[1..2] of byte;
  Val7: byte absolute Buf198;
  Idx4: integer absolute Buf198;
  Buf199: array[1..2] of byte;
  Val2: byte absolute Buf199;
  Idx5: integer absolute Buf199;
  Buf200: array[1..2] of byte;
  Idx6: integer absolute Buf200;
  Buf201: array[1..2] of byte;
  Val8: byte absolute Buf201;
  Idx7: integer absolute Buf201;
  Buf202: array[1..2] of byte;
  Buf203: array[1..2] of integer absolute Buf202;
  Val9: byte absolute Buf202;
  Idx8: integer absolute Buf202; label Branch, Branch2;
begin
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, ConfFlag30, UserFlag9, 3, 0, HostFlag27,
' Greenwich Mean Time (G.M.T.) & time zones ');
  RunWindows4;
  WriteAt(2, 2, 'Greenwich Mean Time');
  WriteAt(2, 4, 'Your country');
  WriteColourAt(2, 6, FileFlag14, 'Time zones');
  WriteColourAt(3, 7, UserFlag9, 'Lowest      GMT');
  WriteAt(3, 8, 'Highest     GMT');
  WriteAt(3, 9, 'Your zone   GMT');
  WriteAt(2, 11, 'Other country');
  WriteColourAt(2, 13, FileFlag14, 'Time zones');
  WriteColourAt(3, 14, UserFlag9, 'Lowest      GMT');
  WriteAt(3, 15, 'Highest     GMT');
  WriteAt(3, 16, 'Zone used   GMT');
  WriteColourAt(0, 18, ConfFlag30, 'Ã'+RepeatChar(196, 78)+'´');
  WriteAt(0, 22, 'Ã'+RepeatChar(196, 78)+'´');
  WriteColourAt(2, 19, UserFlag9, 'TAB         Move between lines              C  Country list');
  WriteAt(2, 20, 'LEFT/RIGHT  Change GMT time or time zone');
  WriteAt(2, 21, 'UP/DOWN     Change country');
  PutCellAttr(46, 19, FileFlag14);
  ColourRect(2, 19, 11, 21, FileFlag14);
  WriteAt(7, 23, 'This function does not handle daylight saving time (summer time)');
  fillchar(Val9, 12, 0);
  Num6 := GetCountry4(InfoNum7);
  Idx6 := -1;
  Idx3 := -1;
  Val4 := 1;
  Val6 := 3;
  if ZonePosn=(-1) then begin
    GetCountry11(Num6, Val8, Val9);
    ZonePosn := ((Idx8 + Idx7) div 2) * (-1);
  end;
  repeat
    if Val6=1 then begin
      WriteColourAt(1, 2, FileFlag14, 'þ');
      WriteColourAt(1, 4, UserFlag9, ' ');
      WriteColourAt(1, 11, UserFlag9, ' ');
    end else begin
      if Val6=2 then begin
        WriteColourAt(1, 2, UserFlag9, ' ');
        WriteColourAt(1, 4, FileFlag14, 'þ');
        WriteColourAt(1, 11, UserFlag9, ' ');
      end else begin
        WriteColourAt(1, 2, UserFlag9, ' ');
        WriteColourAt(1, 4, UserFlag9, ' ');
        WriteColourAt(1, 11, FileFlag14, 'þ');
      end;
    end;
    WriteColourAt(16, 4, SetuFlag10, NumberField(GetCountry10(Num6), 3)+'  '+PadRight(GetCountry9(Num6), 40));
    GetCountry11(Num6, Val8, Val9);
    if Idx6=(-1) then begin
      Idx6 := (Idx8 + Idx7) div 2;
    end;
    WriteAt(18, 7, FormatZones(Idx8));
    WriteAt(18, 8, FormatZones(Idx7));
    WriteAt(18, 9, FormatZones(Idx6));
    WriteColourAt(16, 11, SetuFlag10, NumberField(GetCountry10(Val4), 3)+'  '+PadRight(GetCountry9(Val4), 40));
    GetCountry11(Val4, Val7, Val2);
    WriteAt(18, 14, FormatZones(Idx5));
    WriteAt(18, 15, FormatZones(Idx4));
    if Idx3=(-1) then begin
      Idx3 := (Idx4 + Idx5) div 2;
    end;
    WriteAt(18, 16, FormatZones(Idx3));
    while KeyReady=0 do begin
      WriteColourAt(30, 2, SetuFlag10, ZonesReadTime(ZonePosn));
      for CallNum := 1 to 3 do begin
        WriteAt(30, CallNum + 6, ZonesReadTime(Buf203[CallNum] + ZonePosn));
        WriteAt(30, CallNum + 13, ZonesReadTime((Buf203[CallNum + 3]) + ZonePosn));
      end;
      RunTaskEnv2;
    end;
    if StarFlag5<>0 then begin
      ShowDialogsConfiguration;
      CloseWindow;
      exit;
    end;
    SetHelpTopic('TERMINAT.HLP', '^hGreenwich Mean Time^n');            { Select help for this screen. }
    LastKey := ReadKeyCode;
    case LastKey of
      315: begin
        ShowContextHelp;
      end;
      67, 99: begin
        DialogsUpdate;
      end;
      9: begin
        inc(Val6);
        if Val6>3 then begin
          Val6 := 1;
        end;
      end;
      328: begin
        if Val6=1 then begin
          goto Branch;
        end;
        if Val6=2 then begin
          dec(Num6);
          if Num6=0 then begin
            Num6 := 81;
          end;
          Idx6 := -1;
        end else begin
          dec(Val4);
          if Val4=0 then begin
            Val4 := 81;
          end;
          Idx3 := -1;
        end;
        Branch: ;
      end;
      336: begin
        if Val6=1 then begin
          goto Branch2;
        end;
        if Val6=2 then begin
          inc(Num6);
          if Num6>81 then begin
            Num6 := 1;
          end;
          Idx6 := -1;
        end else begin
          inc(Val4);
          if Val4>81 then begin
            Val4 := 1;
          end;
          Idx3 := -1;
        end;
        Branch2: ;
      end;
      331: begin
        if Val6=1 then begin
          dec(ZonePosn, 30);
          if ZonePosn<(-720) then begin
            ZonePosn := 720;
          end;
        end else begin
          if Val6=2 then begin
            dec(Idx6, 30);
            if Idx6<(-720) then begin
              Idx6 := 720;
            end;
          end else begin
            if Val6=3 then begin
              dec(Idx3, 30);
              if Idx3<(-720) then begin
                Idx3 := 720;
              end;
            end;
          end;
        end;
      end;
      333: begin
        if Val6=1 then begin
          inc(ZonePosn, 30);
          if ZonePosn>720 then begin
            ZonePosn := -720;
          end;
        end else begin
          if Val6=2 then begin
            inc(Idx6, 30);
            if Idx6>720 then begin
              Idx6 := -720;
            end;
          end else begin
            if Val6=3 then begin
              inc(Idx3, 30);
              if Idx3>720 then begin
                Idx3 := -720;
              end;
            end;
          end;
        end;
      end;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;
end.
