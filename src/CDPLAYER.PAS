{ CD player. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit CdPlayer;
interface
uses Imports;
procedure ReportCdPlayerDrive(Arg2: byte);
procedure DrawCdPlayer;
function DrawCdPlayer2(Arg4: word; Arg3: word; Arg: word; Arg2: word): byte;
procedure ShowCdPlayerTime;
implementation

{ Call TermKeysUpdateTermKeys19 and NumFmtCallDos14. }
procedure ReportCdPlayerDrive(Arg2: byte);

begin
  if GetNumFmt5 then begin
    TermKeysUpdateTermKeys19('No CD in drive', 1);
  end else if GetNumFmt15(Arg2) then begin
    NumFmtCallDos14(GetNumFmt13(Arg2), NumFmtCallDos6-GetNumFmt2(GetNumFmt13(Arg2)));
  end else if GetNumFmt8 then begin
    TermKeysUpdateTermKeys19('Not an audio CD', 1);
  end else begin
    TermKeysUpdateTermKeys19('Not an audio CD-ROM', 1);
  end;
end;


{ Update UserArea76, CallArea4, UserArea12 and call TermKeysUpdateTermKeys20. }
procedure DrawCdPlayer;

begin
  UserArea76 := SetuArea17;
  if CdPlArea=0 then begin
    if TaskArea=2 then begin
      TermKeysUpdateTermKeys20('A problem with Windows: MSCDEX only works in standard mode', 60, 1);
    end else begin
      TermKeysUpdateTermKeys20('MSCDEX.EXE must be installed', 30, 1);
    end;
  end else if not NumFmtGetNumFmt20(NumFArea+1) then begin
    TermKeysUpdateTermKeys20('No CDROM drives detected', 30, 1);
  end else begin
    WriteAt(22, 10, YesNo(not GetNumFmt5));
    WriteAt(22, 11, YesNo(GetNumFmt6));
    if GetNumFmt7 then begin
      WriteAt(22, 12, 'Yes        ');
    end else begin
      WriteAt(22, 12, 'Only cooked');
    end;
    WriteAt(22, 13, YesNo(GetNumFmt8));
    if GetNumFmt10 then begin
      WriteAt(22, 14, 'Yes');
    end else begin
      WriteAt(22, 14, 'Only HSG');
    end;
    WriteAt(22, 15, YesNo(GetNumFmt9));
    if CdPlArea2=0 then begin
      WriteAt(22, 17, '<2.00');
    end else begin
      WriteAt(22, 17, LongStr(word(DgroArea99))+ScrArea19+ZeroPad(word(CdPlArea2Value), 2)+' ');
    end;
    if not GetNumFmt5 and (GetNumFmt8 and GetNumFmt15(GetNumFmt11)) then begin
      WriteAt(22, 16, GetNumFmt4(NumFmtCallDos6));
      CallArea4 := GetNumFmt12;
      UserArea12 := CallArea4;
      if UserArea12>20 then begin
        UserArea12 := 20;
      end;
      ProcessWindows(46, 3, 57, 22, 32);
      ProcessWindows(66, 3, 77, 22, 32);
      for PbFiArea := 1 to UserArea12 do begin
        WriteAt(46, PbFiArea+1+1, copy(GetNumFmt3(GetNumFmt13(PbFiAreaValue)), 1, 5)+'  '+copy(GetNumFmt4(GetNumFmt18(
    PbFiAreaValue)), 1, 5));
      end;
      if CallArea4>40 then begin
        CallArea4 := 40;
      end;
      if CallArea4>20 then begin
        for PbFiArea := UserArea12+1 to CallArea4 do begin
          WriteAt(66, PbFiArea-18, copy(GetNumFmt3(GetNumFmt13(PbFiAreaValue)), 1, 5)+'  '+copy(GetNumFmt4(GetNumFmt18(
    PbFiAreaValue)), 1, 5));
        end;
      end;
    end;
  end;
end;


{ Update UserArea76, CdPlArea3, Temp and call NumFmtCallDos13. }
function DrawCdPlayer2(Arg4: word; Arg3: word; Arg: word; Arg2: word): byte;
var
  Temp: shortint;  { argument to GetNumFmt18 }

begin
  DrawCdPlayer2 := 0;
  if (ElapsedTicks(6) mod 10<>0) or GetScreSave then begin
    exit;
  end;
  if (CdPlArea<>0) and (not GetNumFmt5 and GetNumFmt8) then begin
    UserArea76 := SetuArea17;
    if (NumFmtCallDos7=255) or not GetNumFmt5 and not CdPlArea3 then begin
      NumFmtCallDos13;
      ReportCdPlayerDrive(1);
      DrawCdPlayer;
      TermKeysUpdateTermKeys19('CD changed', 1);
      StartClock(6);                                                  { Mark the start of the interval. }
      while (ElapsedSecs(6)<3) and (NumFmtCallDos7=255) do begin
      end;
      CdPlArea3 := true;
    end;
    if GetNumFmt5 then begin
      exit;
    end;
    if not GetNumFmt15(GetNumFmt16) then begin
      exit;
    end;
    Temp := GetNumFmt16;
    CallArea5 := GetNumFmt17;
    CallArea6 := GetNumFmt18(Temp);
    if GetNumFmt5 then begin
      exit;
    end;
    if Temp=(-1) then begin
      UserArea76 := ModeArea37;
      WriteAt(32, 21, 'Index');
      WaitTicks(10);
      exit;
    end else begin
      WriteAt(32, 21, '     ');
    end;
    WriteAt(22, 18, LongStr(Temp)+' ');
    WriteAt(22, 19, GetNumFmt3(GetNumFmt13(Temp)));
    WriteAt(22, 20, GetNumFmt4(CallArea6));
    if CallArea5>0 then begin
      WriteAt(22, 21, GetNumFmt4(CallArea5));
      if CallArea6-CallArea5>0 then begin
        WriteAt(22, 22, GetNumFmt4(CallArea6-CallArea5));
      end;
    end;
    WriteAt(22, 23, YesNo(GetNumFmt14(Temp)));
  end else begin
    CdPlArea3 := false;
  end;
end;


{ Dispatch on FileArea19 and call OpenWindow, RunWindows4. }
procedure ShowCdPlayerTime;
var
  Value: byte;

  { Dispatch on Value and call NumFmtCallDos17, NumFmtCallDos15. }
  procedure CloseStart;

  begin
    if GetNumFmt12<>0 then begin
      if (Value<1) or (Value>40) then begin
        Value := 1;
      end;
      repeat
        ModeArea := 1;
        ModeArea35 := 17760265;
        SetuArea15 := 21823819;
        case Value of
          1..20: begin
            UserArea12 := GetNumFmt12;
            if UserArea12>20 then begin
              UserArea12 := 20;
            end;
            { Check the keyboard input. }
            LastKey := PickItem(3, ord(UserArea12Ch), Value, ord(ModeArea38), 40, 43, 0);
          end;
          21..40: begin
            UserArea12 := GetNumFmt12-20;
            if UserArea12>20 then begin
              UserArea12 := 20;
            end;
            dec(Value, 20);
            LastKey := PickItem(3, 20, Value, ord(ModeArea38), 60, 63, 0);
            inc(Value, 20);
          end;
        end;
        if WinPArea10<>0 then begin
          inc(FileArea27, CentreCol-40);
          if (FileArea27>='(') and ((FileArea27<='<') and (Value<=20)) then begin
            LastKey := 13;                                            { Check the keyboard input. }
          end else if (FileArea27>='<') and (Value>=20) then begin
            LastKey := 13;
          end else begin
            LastKey := 9;
          end;
        end;
        if ((LastKey=9) or ((LastKey=271) or ((LastKey=331) or (LastKey=333)))) and (GetNumFmt12>20) then begin
          inc(Value, 20);
          if Value>40 then begin
            Value := 1;
          end;
        end;
        { Check the keyboard input. }
        if (LastKey=13) and ((Value>0) and (GetNumFmt12>=Value)) then begin
          if GetNumFmt5 then begin
            NumFmtCallDos17;
          end;
          NumFmtCallDos15;
          ReportCdPlayerDrive(Value);
        end;
      until (LastKey=27) or (LastKey=13);
    end;
  end;


begin
  ScrArea3 := 1;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea26, UserArea28, 3, 0, char(0), '');
  RunWindows4;
  CdPlArea3 := not GetNumFmt5;
  UserArea76 := UserArea26;
  WriteAt(20, 0, ModeArea2);
  ProcessWindows(20, 1, 20, 23, ord(DialArea4));
  WriteAt(20, 24, ModeArea3);
  DrawWindows(39, 2, 44, 23, UserArea26, 1, 0);
  DrawWindows(59, 2, 64, 23, UserArea26, 1, 0);
  WriteAt(44, 2, 'Â'+RepeatChar(ord(UserArea10), 14)+'Â'+UserArea10+UserArea10+UserArea10+UserArea10+'Â'+RepeatChar(ord(
  UserArea10), 14)+SmarArea3);
  WriteAt(39, 0, ModeArea2);
  WriteAt(39, 1, DialArea4);
  WriteAt(39, 2, UserArea11);
  WriteAt(0, 9, UserArea11+RepeatChar(ord(UserArea10), 19)+SmarArea3);
  UserArea76 := UserArea26;
  WriteAt(51, 0, '´ TERMINATE CDROM PLAYER Ã');
  ColourRect(52, 0, 75, 0, ord(UserArea27));
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'Play');
  WriteAt(2, 2, 'Stop');
  WriteAt(2, 3, 'Resume');
  WriteAt(2, 4, 'Next');
  WriteAt(2, 5, 'Previous');
  WriteAt(2, 6, 'Eject');
  WriteAt(2, 7, 'Close tray');
  if GetNumFmt6 then begin
    WriteAt(2, 8, 'Unlock CD door');
  end else begin
    WriteAt(2, 8, 'Lock CD door');
  end;
  WriteAt(2, 10, 'CD in drive');
  WriteAt(2, 11, 'Door locked');
  WriteAt(2, 12, 'Raw and cooked');
  WriteAt(2, 13, 'Data and Audio');
  WriteAt(2, 14, 'HSG and Red book');
  WriteAt(2, 15, 'Audiomanipulation');
  WriteAt(2, 16, 'Volume size');
  WriteAt(2, 17, 'MSCDEX Version');
  WriteAt(2, 18, 'Track');
  WriteAt(2, 19, 'Track start');
  WriteAt(2, 20, 'Total track time');
  WriteAt(2, 21, 'Track time');
  WriteAt(2, 22, 'Track time left');
  WriteAt(2, 23, 'Copyrighted track');
  WriteAt(40, 1, 'Song  Start Length  Song  Start Length');
  for CallArea4 := 1 to 20 do begin
    WriteAt(41, CallArea4+1+1, NumberField(CallArea4, 2));
    WriteAt(61, CallArea4+1+1, NumberField(CallArea4+20, 2));
  end;
  if CdPlArea2<>65535 then begin
    NumFArea := NumFmtGetNumFmt21;
  end;
  DrawCdPlayer;
  Value := 1;
  FileArea19 := chr(1);
  repeat
    SetHelpTopic('CDROMPLA.HLP', '');                                 { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    SetuArea13 := longint(@DrawCdPlayer2);
    if WinPArea8<>0 then begin
      MouseDrvUpdateMouseDrv16;
    end;
    LastKey := PickItem(1, 8, FileArea19, ord(ModeArea38), 1, 19, 0);
    if WinPArea10<>0 then begin
      inc(FileArea27, CentreCol-40);
      if FileArea27>='(' then begin
        CloseStart;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    end;
    if WinPArea8<>0 then begin
      MouseDrvUpdateMouseDrv17;
    end;
    SetuArea13 := longint(@WinPickGetWinPick18);
    if LastKey=13 then begin
      if CdPlArea=0 then begin
        TermKeysUpdateTermKeys20('MSCDEX.EXE must be installed', 30, 1);
      end else begin
        case FileArea19 of
          #1: begin
            CloseStart;
          end;
          #2: begin
            NumFmtCallDos15;
          end;
          #3: begin
            NumFmtClearNumFmt12;
          end;
          #4: begin
            NumFmtCallDos15;
            if GetNumFmt16=GetNumFmt12 then begin
              UserArea12 := 1;
            end else begin
              UserArea12 := GetNumFmt16+1;
            end;
            ReportCdPlayerDrive(ord(UserArea12Ch));
          end;
          #5: begin
            NumFmtCallDos15;
            if GetNumFmt16=GetNumFmt11 then begin
              UserArea12 := GetNumFmt12;
            end else begin
              UserArea12 := GetNumFmt16-1;
            end;
            ReportCdPlayerDrive(ord(UserArea12Ch));
          end;
          #6: begin
            NumFmtCallDos15;
            NumFmtCallDos11;
          end;
          #7: begin
            NumFmtCallDos15;
            NumFmtCallDos17;
          end;
          #8: begin
            NumFmtCallDos12(not GetNumFmt6);
            UserArea76 := UserArea28;
            if GetNumFmt6 then begin
              WriteAt(2, 8, 'Unlock CD door');
            end else begin
              WriteAt(2, 8, 'Lock CD door  ');
            end;
            UserArea76 := SetuArea17;
            WriteAt(22, 11, YesNo(GetNumFmt6));
          end;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
  ScrArea3 := 0;
end;

end.
