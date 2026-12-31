{ CD player. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit CdPlayer;
interface
uses TTypes;
procedure ShowCdPlayerTime;
function DrawCdPlayer2(Arg: word; Arg2: word; Arg3: word; Arg4: word): byte;
procedure ReportCdPlayerDrive(Arg: byte);
procedure DrawCdPlayer;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, TermUtil, NumFmt, WinPick, Windows, MenuFmt, StrUtil, OpCrt;
var
  UIFlag10Word: word absolute UIFlag10;
  ConfigCharsView: ZSet absolute ConfigChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  HelpBufPtr: pointer absolute HelpBuf;
  UIFlag34View: TStr1 absolute UIFlag34;
  FileNum19Value: byte absolute FileNum19;
  SetuNum5Value: byte absolute SetuNum5;
  PhonNum3Value: byte absolute PhonNum3;
  ImpoFlag7Text: string absolute ImpoFlag7;
{ Report cd player drive. }
procedure ReportCdPlayerDrive(Arg: byte);
begin
  if GetNumFmt5<>0 then begin
    ShowErrorMessage('No CD in drive', 1);
  end else begin
    if GetNumFmt15(Arg)<>0 then begin
      NumFmtCallDos14(GetNumFmt13(Arg), NumFmtCallDos6 - (GetNumFmt2(GetNumFmt13(Arg))));
    end else begin
      if GetNumFmt8<>0 then begin
        ShowErrorMessage('Not an audio CD', 1);
      end else begin
        ShowErrorMessage('Not an audio CD-ROM', 1);
      end;
    end;
  end;
end;
{ Write the text in the active window. }
procedure DrawCdPlayer;
begin
  UserFlag51 := SetuFlag34;
  if CdPlFlag=0 then begin
    if TaskFlag=2 then begin
      TimeTermUtil4('A problem with Windows: MSCDEX only works in standard mode', 60, 1);
    end else begin
      TimeTermUtil4('MSCDEX.EXE must be installed', 30, 1);
    end;
  end else begin
    if NumFmtCallDos2(NumFFlag + 1)=0 then begin
      TimeTermUtil4('No CDROM drives detected', 30, 1);
    end else begin
      if UIFlag10Word=0 then begin
        WriteAt(22, 9, '<2.00');
      end else begin
        WriteAt(22, 9, LongStr(UIFlag11)+UIFlag34View+ZeroPad(UIFlag10, 2)+' ');
      end;
      WriteAt(22, 10, YesNo(byte(GetNumFmt5=0)));
      WriteAt(22, 11, YesNo(GetNumFmt6));
      if GetNumFmt7<>0 then begin
        WriteAt(22, 12, 'Yes');
      end else begin
        WriteAt(22, 12, 'Only cooked');
      end;
      WriteAt(22, 13, YesNo(GetNumFmt8));
      if GetNumFmt10<>0 then begin
        WriteAt(22, 14, 'Yes');
      end else begin
        WriteAt(22, 14, 'Only HSG');
      end;
      WriteAt(22, 15, YesNo(GetNumFmt9));
      if (GetNumFmt5=0) and (GetNumFmt8<>0) and (GetNumFmt15(GetNumFmt11)<>0) then begin
        WriteAt(22, 16, GetNumFmt4(NumFmtCallDos6));
        FileNum19 := GetNumFmt12;
        SetuNum5 := FileNum19;
        if SetuNum5>20 then begin
          SetuNum5 := 20;
        end;
        ProcessWindows(46, 3, 57, 22, 32);
        ProcessWindows(66, 3, 77, 22, 32);
        for PhonNum3 := 1 to SetuNum5 do begin
          WriteAt(46, PhonNum3 + 2, copy(GetNumFmt3(GetNumFmt13(PhonNum3Value)), 1, 5)+'  '+copy(GetNumFmt4(GetNumFmt18(
PhonNum3Value)), 1, 5));
        end;
        if FileNum19>40 then begin
          FileNum19 := 40;
        end;
        if FileNum19>20 then begin
          for PhonNum3 := SetuNum5 + 1 to FileNum19 do begin
            WriteAt(66, PhonNum3 - 18, copy(GetNumFmt3(GetNumFmt13(PhonNum3Value)), 1, 5)+'  '+copy(GetNumFmt4(
  GetNumFmt18(
PhonNum3Value)), 1, 5));
          end;
        end;
      end;
    end;
  end;
end;
{ Mark the start of the interval. }
function DrawCdPlayer2(Arg: word; Arg2: word; Arg3: word; Arg4: word): byte;
var
  Val: byte;
  Val2: byte absolute Val;
  Temp: shortint absolute Val;
begin
  DrawCdPlayer2 := 0;
  if ((ElapsedTicks(6) mod 10)<>0) or (KeyReady<>0) then begin
  end else begin
    if (CdPlFlag<>0) and (GetNumFmt5=0) and (GetNumFmt8<>0) then begin
      UserFlag51 := SetuFlag34;
      if (NumFmtCallDos7=255) or ((GetNumFmt5=0) and (CdPlFlag2=0)) then begin
        ShowErrorMessage('CD changed', 1);
        NumFmtCallDos13;
        ReportCdPlayerDrive(1);
        DrawCdPlayer;
        StartClock(6);
        while (ElapsedSecs(6)<3) and (NumFmtCallDos7=255) do begin
        end;
        CdPlFlag2 := 1;
      end;
      if GetNumFmt5<>0 then begin
        exit;
      end;
      if GetNumFmt15(GetNumFmt16)=0 then begin
        exit;
      end;
      Val2 := GetNumFmt16;
      CallTotal3 := GetNumFmt17;
      CallTotal4 := GetNumFmt18(Val2);
      if GetNumFmt5<>0 then begin
        exit;
      end;
      if Val2=255 then begin
        UserFlag51 := FileFlag16;
        WriteAt(32, 21, 'Index');
        WaitTicks(10);
        exit;
      end else begin
        WriteAt(32, 21, '     ');
      end;
      WriteAt(22, 18, LongStr(integer(Temp))+' ');
      WriteAt(22, 19, GetNumFmt3(GetNumFmt13(Val2)));
      WriteAt(22, 20, GetNumFmt4(CallTotal4));
      WriteAt(22, 21, GetNumFmt4(CallTotal3));
      if (CallTotal4 - CallTotal3)>0 then begin
        WriteAt(22, 22, GetNumFmt4(CallTotal4 - CallTotal3));
      end;
      WriteAt(22, 23, YesNo(GetNumFmt14(Val2)));
    end else begin
      CdPlFlag2 := 0;
    end;
  end;
end;
{ Save the screen for the dialogue. }
procedure ShowCdPlayerTime;
begin
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, SetuFlag31, SetuFlag33, 3, 0, 0, '');
  RunWindows4;
  CdPlFlag2 := byte(GetNumFmt5=0);
  UserFlag51 := SetuFlag31;
  WriteAt(20, 0, chr(UserFlag3));
  for FileNum19 := 1 to 23 do begin
    WriteAt(20, FileNum19Value, '³');
  end;
  WriteAt(20, 24, chr(UserFlag4));
  DrawWindows(39, 2, 44, 23, SetuFlag31, 1, 0);
  DrawWindows(59, 2, 64, 23, SetuFlag31, 1, 0);
  WriteAt(44, 2, 'Â'+RepeatChar(196, 14)+'ÂÄÄÄÄÂ'+RepeatChar(196, 14)+'´');
  WriteAt(39, 0, chr(UserFlag3));
  WriteAt(39, 1, '³');
  WriteAt(39, 2, 'Ã');
  WriteAt(0, 8, 'Ã'+RepeatChar(196, 19)+'´');
  WriteAt(0, 17, 'Ã'+RepeatChar(196, 19)+'´');
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Play');
  WriteAt(2, 2, 'Stop');
  WriteAt(2, 3, 'Resume');
  WriteAt(2, 4, 'Next');
  WriteAt(2, 5, 'Previous');
  WriteAt(2, 6, 'Eject');
  if GetNumFmt6<>0 then begin
    WriteAt(2, 7, 'Unlock CD door');
  end else begin
    WriteAt(2, 7, 'Lock CD door');
  end;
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
  for FileNum19 := 1 to 20 do begin
    WriteAt(41, FileNum19 + 2, NumberField(FileNum19, 2));
    WriteAt(61, FileNum19 + 2, NumberField(FileNum19 + 20, 2));
  end;
  if UIFlag10Word<>65535 then begin
    NumFFlag := NumFmtCallDos3;
  end;
  DrawCdPlayer;
  PhonFlag40 := 1;
  repeat
    SetHelpTopic('CDROMPLA.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    HelpAddr := @DrawCdPlayer2;
    LastKey := PickItem(1, 7, PhonFlag40, SetuFlag36, 1, 19, 0);
    HelpAddr := @GetWinPick11;
    if LastKey=13 then begin
      if CdPlFlag=0 then begin
        TimeTermUtil4('MSCDEX.EXE must be installed', 30, 1);
      end else begin
        case PhonFlag40 of
          1: begin
            ImpoFlag7 := 0;
            SetuNum5 := ShowTermUtil2(ImpoFlag7Text, 'Number', 8, ConfigCharsView);
            SetuNum5 := LeadingNumber(ImpoFlag7Text);
            if (SetuNum5>0) and (GetNumFmt12>=SetuNum5) then begin
              if GetNumFmt5<>0 then begin
                NumFmtCallDos17;
              end;
              NumFmtCallDos15;
              ReportCdPlayerDrive(SetuNum5Value);
            end;
          end;
          2: begin
            NumFmtCallDos15;
          end;
          3: begin
            NumFmtCallDos16;
          end;
          4: begin
            NumFmtCallDos15;
            if shortint(GetNumFmt16)=GetNumFmt12 then begin
              SetuNum5 := 1;
            end else begin
              SetuNum5 := shortint(GetNumFmt16) + 1;
            end;
            ReportCdPlayerDrive(SetuNum5Value);
          end;
          5: begin
            NumFmtCallDos15;
            if shortint(GetNumFmt16)=GetNumFmt11 then begin
              SetuNum5 := GetNumFmt12;
            end else begin
              SetuNum5 := shortint(GetNumFmt16) - 1;
            end;
            ReportCdPlayerDrive(SetuNum5Value);
          end;
          6: begin
            NumFmtCallDos15;
            NumFmtCallDos11;
          end;
          7: begin
            NumFmtCallDos12(byte(GetNumFmt6=0));
            UserFlag51 := SetuFlag33;
            if GetNumFmt6<>0 then begin
              WriteAt(2, 7, 'Unlock CD door');
            end else begin
              WriteAt(2, 7, 'Lock CD door  ');
            end;
            UserFlag51 := SetuFlag34;
            WriteAt(22, 11, YesNo(GetNumFmt6));
          end;
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;
end.
