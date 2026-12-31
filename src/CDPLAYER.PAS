{ CD player. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit CdPlayer;
interface
uses Imports;
procedure ReportCdPlayerDrive(Arg2: byte);
procedure DrawCdPlayer;
function GetCdPlayer(Arg4: word; Arg3: word; Arg: word; Arg2: word): byte;
procedure ShowCdPlayerTime;
implementation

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


procedure DrawCdPlayer;

begin
  UserArea95 := UserArea33;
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
      WriteAt(22, 17, LongStr(word(DgroArea67))+ScrArea15+ZeroPad(word(CdPlArea2Value), 2)+' ');
    end;
    if not GetNumFmt5 and (GetNumFmt8 and GetNumFmt15(GetNumFmt11)) then begin
      WriteAt(22, 16, GetNumFmt4(NumFmtCallDos6));
      CallArea4 := GetNumFmt12;
      SetuArea12 := CallArea4;
      if SetuArea12>20 then begin
        SetuArea12 := 20;
      end;
      ProcessWindows(46, 3, 57, 22, 32);
      ProcessWindows(66, 3, 77, 22, 32);
      for PbFiArea := 1 to SetuArea12 do begin
        WriteAt(46, PbFiArea+1+1, copy(GetNumFmt3(GetNumFmt13(PbFiAreaValue)), 1, 5)+'  '+copy(GetNumFmt4(GetNumFmt18(
    PbFiAreaValue)), 1, 5));
      end;
      if CallArea4>40 then begin
        CallArea4 := 40;
      end;
      if CallArea4>20 then begin
        for PbFiArea := SetuArea12+1 to CallArea4 do begin
          WriteAt(66, PbFiArea-18, copy(GetNumFmt3(GetNumFmt13(PbFiAreaValue)), 1, 5)+'  '+copy(GetNumFmt4(GetNumFmt18(
    PbFiAreaValue)), 1, 5));
        end;
      end;
    end;
  end;
end;


function GetCdPlayer(Arg4: word; Arg3: word; Arg: word; Arg2: word): byte;
var
  Temp: shortint;

begin
  GetCdPlayer := 0;
  if (ElapsedTicks(6) mod 10<>0) or GetScreSave then begin
    exit;
  end;
  if (CdPlArea<>0) and (not GetNumFmt5 and GetNumFmt8) then begin
    UserArea95 := UserArea33;
    if (NumFmtCallDos7=255) or not GetNumFmt5 and not CdPlArea3 then begin
      TermKeysUpdateTermKeys19('CD changed', 1);
      NumFmtCallDos13;
      ReportCdPlayerDrive(1);
      DrawCdPlayer;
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
      UserArea95 := ModeArea39;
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


procedure ShowCdPlayerTime;

begin
  KeysArea3 := 1;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea31, UserArea32, 3, 0, char(0), '');
  RunWindows4;
  CdPlArea3 := not GetNumFmt5;
  UserArea95 := UserArea31;
  WriteAt(20, 0, UserArea8);
  ProcessWindows(20, 1, 20, 23, ord(UserArea12));
  WriteAt(20, 24, UserArea9);
  DrawWindows(39, 2, 44, 23, UserArea31, 1, 0);
  DrawWindows(59, 2, 64, 23, UserArea31, 1, 0);
  WriteAt(44, 2, 'Â'+RepeatChar(ord(ProtArea), 14)+'Â'+ProtArea+ProtArea+ProtArea+ProtArea+'Â'+RepeatChar(ord(ProtArea),
  14)+UserArea14);
  WriteAt(39, 0, UserArea8);
  WriteAt(39, 1, UserArea12);
  WriteAt(39, 2, UserArea13);
  WriteAt(0, 9, UserArea13+RepeatChar(ord(ProtArea), 19)+UserArea14);
  UserArea95 := UserArea31;
  WriteAt(51, 0, '´ TERMINATE CDROM PLAYER Ã');
  ColourRect(52, 0, 75, 0, ord(HostArea11));
  UserArea95 := UserArea32;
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
  FileArea14 := chr(1);
  repeat
    SetHelpTopic('CDROMPLA.HLP', '');                                 { Select help for this screen. }
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    SetuArea14 := longint(@GetCdPlayer);
    LastKey := PickItem(1, 8, FileArea14, ord(UserArea34), 1, 19, 0);
    SetuArea14 := longint(@GetWinPick);
    if LastKey=13 then begin
      if CdPlArea=0 then begin
        TermKeysUpdateTermKeys20('MSCDEX.EXE must be installed', 30, 1);
      end else begin
        case FileArea14 of
          #1: begin
            PbFiArea2 := chr(0);
            SetuArea12 := TermKeysGetTermKeys30(PbFiArea2Text, 'Number', 8, WinPArea);
            SetuArea12 := LeadingNumber(PbFiArea2Text);
            if (SetuArea12>0) and (GetNumFmt12>=SetuArea12) then begin
              if GetNumFmt5 then begin
                NumFmtCallDos17;
              end;
              NumFmtCallDos15;
              ReportCdPlayerDrive(SetuArea12Value);
            end;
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
              SetuArea12 := 1;
            end else begin
              SetuArea12 := GetNumFmt16+1;
            end;
            ReportCdPlayerDrive(SetuArea12Value);
          end;
          #5: begin
            NumFmtCallDos15;
            if GetNumFmt16=GetNumFmt11 then begin
              SetuArea12 := GetNumFmt12;
            end else begin
              SetuArea12 := GetNumFmt16-1;
            end;
            ReportCdPlayerDrive(SetuArea12Value);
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
            UserArea95 := UserArea32;
            if GetNumFmt6 then begin
              WriteAt(2, 8, 'Unlock CD door');
            end else begin
              WriteAt(2, 8, 'Lock CD door  ');
            end;
            UserArea95 := UserArea33;
            WriteAt(22, 11, YesNo(GetNumFmt6));
          end;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
  KeysArea3 := 0;
end;

end.
