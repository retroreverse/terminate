{ Version and error display. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit Version;
interface
uses TTypes;
procedure VersionAssignFileError;
procedure RunVersion;
function ShowVersionError: byte;
procedure VersionUpdate;
implementation
uses Dos, Overlay, TermCnst, TermVars, Dialogs, Startup, TermUtil, ErrTrap, WinPick, Windows, MenuFmt, StrUtil, HexTools;
var
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  Slot122: integer absolute ExitCode;
  Slot100: longint absolute ErrorAddr;
  Slot123: pointer absolute ErrorAddr;
  EmsiFlag6Word: word absolute EmsiFlag6;
  ImpoFlag8Text: string absolute ImpoFlag8;
  ProgFlagView: TStr80 absolute ProgFlag;
{ Check the file operation. }
procedure VersionUpdate;
begin
  assign(VersStream, ProgFlagView+'ERRORS.LOG');
  append(VersStream);
  FidoNum3 := ioresult;
  if FidoNum3<>0 then begin
    rewrite(VersStream);
    FidoNum3 := ioresult;
  end;
end;
{ Allow for the width of the current screen. }
procedure VersionAssignFileError;
begin
  VersionUpdate;
  if FidoNum3=0 then begin
    writeln(VersStream, RepeatChar(196, 80));
    for SetuNum4 := 0 to word(ScreenRows) - 1 do begin
      ImpoFlag8 := 0;
      for CallNum := 0 to word(ScreenCols) - 1 do begin
        ImpoFlag8Text := ImpoFlag8Text+chr(mem[VideoSeg: ((ScreenCols * SetuNum4) shl 1) + (CallNum shl 1)]);
      end;
      writeln(VersStream, ImpoFlag8Text);
    end;
    writeln(VersStream, #10+MenuFmtReadDate+' '+MenuFmtReadTime2+' Version '+UtilArea+#10);
    writeln(VersStream, 'Terminate has discovered a runtime error');
    writeln(VersStream, 'Please make a note of the following error and address and what');
    writeln(VersStream, 'you where doing when you got this error.');
    writeln(VersStream, 'Error '+LongStr(Slot122)+' ('+FormatDialogsError(Slot122)+') Address '+HexWord(seg(Slot123^))+
  ':'+
HexWord(ofs(Slot123^)));
    writeln(VersStream, RepeatChar(196, 80));
    SetCursorPos(StarFlag12, StarFlag13);
    FidoNum3 := ioresult;
    if FidoNum3=0 then begin
      close(VersStream);
    end;
    FidoNum3 := ioresult;
  end;
end;
{ Window for Runtime error. }
function ShowVersionError: byte;
var
  Buf194: array[1..3] of byte;
  Num6: word absolute Buf194;
  Buf195: array[1..4] of byte;
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Val5: byte;
  Val6: byte absolute Val5;
begin
  Num6 := ioresult;
  if CdPlFlag<>0 then begin
    Slot100 := 0;
    ShowVersionError := 1;
  end else begin
    if VersFlag<>0 then begin
      VersionUpdate;
      if FidoNum3=0 then begin
        writeln(VersStream, #10+MenuFmtReadDate+' '+MenuFmtReadTime2+' Version '+UtilArea+'  Division by zero '+HexWord(
  seg(
Slot123^))+':'+HexWord(ofs(Slot123^))+#10);
        FidoNum3 := ioresult;
        if FidoNum3=0 then begin
          close(VersStream);
        end;
        FidoNum3 := ioresult;
      end;
      Slot100 := 0;
      ShowVersionError := 1;
    end else begin
      VersionAssignFileError;
      Val6 := 112;
      Val4 := 112;
      if WindFlag22<>0 then begin
        Val4 := 71;
        Val6 := 78;
      end;
      OpenWindow(CentreCol - 38, 2, CentreCol + 38, 17, Val4, Val4, 3, 1, Val6 or 128, ' Runtime error ');
      WriteColourAt(2, 1, Val4, 'Error code : '+LongStr(Slot122));
      WriteAt(2, 2, 'Error text : '+FormatDialogsError(Slot122));
      WriteAt(2, 3, 'Address    : '+HexWord(seg(Slot123^))+':'+HexWord(ofs(Slot123^)));
      WriteAt(0, 4, 'Ã'+RepeatChar(196, 75)+'´');
      WriteAt(2, 5, 'A runtime error is serious and would normally stop a program.');
      WriteAt(2, 6, 'However, Terminates'' integrated errorhandler allows you to continue.');
      WriteAt(2, 7, 'Screen was saved in ERRORS.LOG');
      WriteAt(2, 8, 'Please report the error as soon as possible...');
      WriteAt(0, 9, 'Ã'+RepeatChar(196, 75)+'´');
      WriteAt(2, 10, 'Select action');
      WriteAt(0, 11, 'Ã'+RepeatChar(196, 75)+'´');
      WriteAt(2, 12, 'Save files and shutdown');
      WriteAt(2, 13, 'Continue');
      WriteAt(2, 14, 'Exit to DOS without saving');
      Val2 := 1;
      EmsiFlag6Word := PickItem(12, 3, Val2, ConfFlag31, 1, 0, 0);
      CloseWindow;
      Slot100 := 0;
      ShowVersionError := 1;
      LastKey := 0;
      case Val2 of
        2: begin
          exit;
        end;
        1, 3: begin
          CloseWindows2;
          if StarFlag27<>0 then begin
            DialogsCallDos3;
            if SetuFlag37<>0 then begin
              TermUtilAssignFile3(0);
            end;
            if StarFlag19<>0 then begin
              DialogsAssignFile4;
            end;
          end;
          if (Val2=3) or (StarFlag27<>0) then begin
            PositionWindows2;
            SetCursorPos(StarFlag12, StarFlag13);
            SetWinPick3(StarFlag25);
          end else begin
            RunStartup3;
          end;
          halt(255);
        end;
      end;
    end;
  end;
end;
{ Run version. }
procedure RunVersion;
begin
  ErrTrapSetVector(1, @ShowVersionError);
end;
end.
