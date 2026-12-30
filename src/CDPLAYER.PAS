{ CD player. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit CdPlayer;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure ShowCdPlayerTime;
function DrawCdPlayer2(Arg: integer; Arg2: integer; Arg3: integer; Arg4: integer): boolean;
implementation
uses EmsiReq, TermHelp, TermUtil, NumFmt, WinPick, Windows, MenuFmt, StrUtil, OpCrt;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PDataView=^TDataView;
var
  UINumValue: byte absolute UINum;
  UIFlagValue: byte absolute UIFlag;
  UIFlag2Value: byte absolute UIFlag2;
  HostNumValue: byte absolute HostNum;
  CdPlNumValue: byte absolute CdPlNum;
  UINum14Value: byte absolute UINum14;
  CentreColValue: byte absolute CentreCol;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag39Value: byte absolute ConfFlag39;
  ConfNum7Value: byte absolute ConfNum7;
  ConfNum8Value: byte absolute ConfNum8;
  UILong4Value: byte absolute UILong4;
  ConfFlag48Value: byte absolute ConfFlag48;
  FileFlag15Value: byte absolute FileFlag15;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag3Ch: char absolute ConfFlag3;
  ConfFlag4Ch: char absolute ConfFlag4;
  ConfigCharsView: TSB absolute ConfigChars;
  UIFlagIndex: integer absolute UIFlag;
  LastKeyIndex: integer absolute LastKey;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  HostNum2Count: longint absolute HostNum2;
  PhonLong17Count: longint absolute PhonLong17;
  CdPlNumFlag: boolean absolute CdPlNum;
  HelpLongPtr: pointer absolute HelpLong;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  UIFlag31Text: string absolute UIFlag31;
  FileFlag15Text: string absolute FileFlag15;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  UILong4Word: word absolute UILong4;
{$F+}
procedure ReportCdPlayerDrive(Arg4: byte); forward;
procedure DrawCdPlayer; forward;
{ Report cd player drive. }
procedure ReportCdPlayerDrive(Arg4: byte);
begin
  if GetNumFmt5 then
    ShowErrorMessage('No CD in drive', 1)
  else
  begin
    if GetNumFmt15(Arg4) then
      NumFmtCallDos14(GetNumFmt13(Arg4), (NumFmtCallDos6 - GetNumFmt2(GetNumFmt13(Arg4))))
    else
    begin
      if GetNumFmt8 then
        ShowErrorMessage('Not an audio CD', 1)
      else
        ShowErrorMessage('Not an audio CD-ROM', 1);
    end;
  end;
end;
{ Write the text in the active window. }
procedure DrawCdPlayer;
begin
  MainFlag18Value := ConfFlag36Value;
  if (UINumValue=0) then
  begin
    if (UINum14Value=2) then
      TimeTermUtil('A problem with Windows: MSCDEX only works in standard mode', 60, 1)
    else
      TimeTermUtil('MSCDEX.EXE must be installed', 30, 1);
  end
  else
  begin
    if (not NumFmtCallDos2((HostNumValue + 1))) then
      TimeTermUtil('No CDROM drives detected', 30, 1)
    else
    begin
      if (UIFlagIndex=0) then
        WriteAt(22, 9, '<2.00')
      else
        WriteAt(22, 9, LongStr(UIFlag2Value)+UIFlag31Text+ZeroPad(UIFlagValue, 2)+' ');
      WriteAt(22, 10, YesNo(byte((not GetNumFmt5))));
      WriteAt(22, 11, YesNo(byte(GetNumFmt6)));
      if GetNumFmt7 then
        WriteAt(22, 12, 'Yes')
      else
        WriteAt(22, 12, 'Only cooked');
      WriteAt(22, 13, YesNo(byte(GetNumFmt8)));
      if GetNumFmt10 then
        WriteAt(22, 14, 'Yes')
      else
        WriteAt(22, 14, 'Only HSG');
      WriteAt(22, 15, YesNo(byte(GetNumFmt9)));
      if ((not GetNumFmt5) and (GetNumFmt8 and GetNumFmt15(GetNumFmt11))) then
      begin
        WriteAt(22, 16, GetNumFmt4(NumFmtCallDos6));
        ConfNum7Index := GetNumFmt12;
        ConfNum8Index := ConfNum7Index;
        if (ConfNum8Word>20) then
          ConfNum8Index := 20;
        ProcessWindows(46, 3, 57, 22, 32);
        ProcessWindows(66, 3, 77, 22, 32);
        for UILong4Word := 1 to ConfNum8Word do
          WriteAt(46, (UILong4Index + 2), copy(GetNumFmt3(GetNumFmt13(UILong4Value)), 1, 5)+'  '+copy(GetNumFmt4(
  GetNumFmt18(UILong4Value)), 1,
  5));
        if (ConfNum7Word>40) then
          ConfNum7Index := 40;
        if (ConfNum7Word>20) then
        begin
          for UILong4Word := (ConfNum8Word + 1) to ConfNum7Word do
            WriteAt(66, (UILong4Index - 18), copy(GetNumFmt3(GetNumFmt13(UILong4Value)), 1, 5)+'  '+copy(GetNumFmt4(
  GetNumFmt18(UILong4Value)),
  1, 5));
        end;
      end;
    end;
  end;
end;
{ Mark the start of the interval. }
function DrawCdPlayer2(Arg: integer; Arg2: integer; Arg3: integer; Arg4: integer): boolean;
var Val: byte;
  Temp: shortint absolute Val;
begin
  DrawCdPlayer2 := false;
  if (((ElapsedTicks(6) mod 10)<>0) or (KeyReady<>0)) then exit;
  if ((UINumValue<>0) and ((not GetNumFmt5) and GetNumFmt8)) then
  begin
    MainFlag18Value := ConfFlag36Value;
    if ((NumFmtCallDos7=255) or ((not GetNumFmt5) and (CdPlNumValue=0))) then
    begin
      ShowErrorMessage('CD changed', 1);
      NumFmtCallDos13;
      ReportCdPlayerDrive(1);
      DrawCdPlayer;
      StartClock(6);
      while ((ElapsedSecs(6)<3) and (NumFmtCallDos7=255)) do
      begin
      end;
      CdPlNumValue := 1;
    end;
    if GetNumFmt5 then exit;
    if (not GetNumFmt15(GetNumFmt16)) then exit;
    Val := GetNumFmt16;
    HostNum2Count := GetNumFmt17;
    PhonLong17Count := GetNumFmt18(Val);
    if GetNumFmt5 then exit;
    if (Val=255) then
    begin
      MainFlag18Value := ConfFlag37Value;
      WriteAt(32, 21, 'Index');
      WaitTicks(10);
      exit;
    end
    else
      WriteAt(32, 21, '     ');
    WriteAt(22, 18, LongStr(Temp)+' ');
    WriteAt(22, 19, GetNumFmt3(GetNumFmt13(Val)));
    WriteAt(22, 20, GetNumFmt4(PhonLong17Count));
    WriteAt(22, 21, GetNumFmt4(HostNum2Count));
    if ((PhonLong17Count - HostNum2Count)>0) then
      WriteAt(22, 22, GetNumFmt4((PhonLong17Count - HostNum2Count)));
    WriteAt(22, 23, YesNo(byte(GetNumFmt14(Val))));
  end
  else
    CdPlNumValue := 0;
end;
{ Save the screen for the dialogue. }
procedure ShowCdPlayerTime;
begin
  OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 25, ConfFlag33Value, ConfFlag35Value, 3, 0, 0, '');
  RunWindows4;
  CdPlNumFlag := (not GetNumFmt5);
  MainFlag18Value := ConfFlag33Value;
  WriteAt(20, 0, ConfFlag3Ch);
  for ConfNum7Index := 1 to 23 do
    WriteAt(20, ConfNum7Value, '³');
  WriteAt(20, 24, ConfFlag4Ch);
  DrawWindows(39, 2, 44, 23, ConfFlag33Value, 1, 0);
  DrawWindows(59, 2, 64, 23, ConfFlag33Value, 1, 0);
  WriteAt(44, 2, 'Â'+RepeatChar(196, 14)+'ÂÄÄÄÄÂ'+RepeatChar(196, 14)+'´');
  WriteAt(39, 0, ConfFlag3Ch);
  WriteAt(39, 1, '³');
  WriteAt(39, 2, 'Ã');
  WriteAt(0, 8, 'Ã'+RepeatChar(196, 19)+'´');
  WriteAt(0, 17, 'Ã'+RepeatChar(196, 19)+'´');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Play');
  WriteAt(2, 2, 'Stop');
  WriteAt(2, 3, 'Resume');
  WriteAt(2, 4, 'Next');
  WriteAt(2, 5, 'Previous');
  WriteAt(2, 6, 'Eject');
  if GetNumFmt6 then
    WriteAt(2, 7, 'Unlock CD door')
  else
    WriteAt(2, 7, 'Lock CD door');
  WriteAt(2, 9, 'MSCDEX Version');
  WriteAt(2, 10, 'CD in drive');
  WriteAt(2, 11, 'Door locked');
  WriteAt(2, 12, 'Raw and cooked');
  WriteAt(2, 13, 'Data and Audio');
  WriteAt(2, 14, 'HSG and Red book');
  WriteAt(2, 15, 'Audiomanipulation');
  WriteAt(2, 16, 'Volume size');
  WriteAt(2, 18, 'Track');
  WriteAt(2, 19, 'Track start');
  WriteAt(2, 20, 'Total track time');
  WriteAt(2, 21, 'Track time');
  WriteAt(2, 22, 'Track time left');
  WriteAt(2, 23, 'Copyrighted track');
  WriteAt(40, 1, 'Song  Start Length  Song  Start Length');
  for ConfNum7Index := 1 to 20 do
  begin
    WriteAt(41, (ConfNum7Index + 2), NumberField(ConfNum7Word, 2));
    WriteAt(61, (ConfNum7Index + 2), NumberField((ConfNum7Word + 20), 2));
  end;
  if (word(UIFlagIndex)<>65535) then
    HostNumValue := NumFmtCallDos3;
  DrawCdPlayer;
  ConfFlag48Value := 1;
  repeat
    SetHelpTopic('CDROMPLA.HLP', '');                                   { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    HelpLongPtr := @DrawCdPlayer2;
    LastKeyIndex := PickItem(1, 7, ConfFlag48Value, ConfFlag39Value, 1, 19, 0);
    HelpLongPtr := @GetWinPick;
    if (LastKeyIndex=13) then
    begin
      if (UINumValue=0) then
        TimeTermUtil('MSCDEX.EXE must be installed', 30, 1)
      else
      begin
        case ConfFlag48Value of
          1:
          begin
            FileFlag15Value := 0;
            ConfNum8Index := ShowTermUtil2(FileFlag15Value, 'Number', 8, ConfigCharsView);
            ConfNum8Index := StrUtilParseNumber(FileFlag15Text);
            if ((ConfNum8Word>0) and (GetNumFmt12>=ConfNum8Word)) then
            begin
              NumFmtCallDos15;
              ReportCdPlayerDrive(ConfNum8Value);
            end;
          end;
          2:
            NumFmtCallDos15;
          3:
            NumFmtCallDos16;
          4:
          begin
            NumFmtCallDos15;
            if (shortint(GetNumFmt16)=GetNumFmt12) then
              ConfNum8Index := 1
            else
              ConfNum8Index := (shortint(GetNumFmt16) + 1);
            ReportCdPlayerDrive(ConfNum8Value);
          end;
          5:
          begin
            NumFmtCallDos15;
            if (shortint(GetNumFmt16)=GetNumFmt11) then
              ConfNum8Index := GetNumFmt12
            else
              ConfNum8Index := (shortint(GetNumFmt16) - 1);
            ReportCdPlayerDrive(ConfNum8Value);
          end;
          6:
          begin
            NumFmtCallDos15;
            NumFmtCallDos11;
          end;
          7:
          begin
            NumFmtCallDos12(byte((not GetNumFmt6)));
            MainFlag18Value := ConfFlag35Value;
            if GetNumFmt6 then
              WriteAt(2, 7, 'Unlock CD door')
            else
              WriteAt(2, 7, 'Lock CD door  ');
            MainFlag18Value := ConfFlag36Value;
            WriteAt(22, 11, YesNo(byte(GetNumFmt6)));
          end;
        end;
      end;
      LastKeyIndex := 0;
    end;
  until (LastKeyIndex=27);
  LastKeyIndex := 0;
  CloseWindow;
end;
end.
