{ Version and error display. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit Version;
interface
uses TTypes;
procedure VersionAssignFileError;
procedure RunVersion;
function ShowVersionError: byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, Dialogs, Startup, ErrTrap, TermUtil, WinPick, Windows, MenuFmt, StrUtil, HexTools;
var
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  Slot101: integer absolute ExitCode;
  Slot100: longint absolute ErrorAddr;
  Slot102: pointer absolute ErrorAddr;
  EmsiFlag5Word: word absolute EmsiFlag5;
  ImpoFlag7Text: string absolute ImpoFlag7;
  ProgFlagView: TStr80 absolute ProgFlag;
{ Allow for the width of the current screen. }
procedure VersionAssignFileError;
begin
  assign(FidoStream, ProgFlagView+'ERRORS.LOG');
  append(FidoStream);
  FidoNum3 := ioresult;
  if FidoNum3<>0 then begin
    rewrite(FidoStream);
    FidoNum3 := ioresult;
  end;
  if FidoNum3=0 then begin
    writeln(FidoStream, RepeatChar(196, 80));
    for SetuNum5 := 0 to word(ScreenRows) - 1 do begin
      ImpoFlag7 := 0;
      for FileNum19 := 0 to word(ScreenCols) - 1 do begin
        ImpoFlag7Text := ImpoFlag7Text+chr(mem[VideoSeg: ((ScreenCols * SetuNum5) shl 1) + (FileNum19 shl 1)]);
      end;
      writeln(FidoStream, ImpoFlag7Text);
    end;
    writeln(FidoStream, #10+MenuFmtReadDate+' '+MenuFmtReadTime2+' Version '+UtilArea+#10);
    writeln(FidoStream, 'Terminate has discovered a runtime error');
    writeln(FidoStream, 'Please make a note of the following error and address and what');
    writeln(FidoStream, 'you where doing when you got this error.');
    writeln(FidoStream, 'Error '+LongStr(Slot101)+' ('+FormatDialogsError(Slot101)+') Address '+HexWord(seg(Slot102^))+
  ':'+
HexWord(ofs(Slot102^)));
    writeln(FidoStream, RepeatChar(196, 80));
    SetCursorPos(StarFlag11, StarFlag12);
    FidoNum3 := ioresult;
    if FidoNum3=0 then begin
      close(FidoStream);
    end;
    FidoNum3 := ioresult;
  end;
end;
{ Window for Runtime error. }
function ShowVersionError: byte;
var
  Buf190: array[1..3] of byte;
  Num6: word absolute Buf190;
  Buf191: array[1..4] of byte;
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Val5: byte;
  Val6: byte absolute Val5;
begin
  Num6 := ioresult;
  VersionAssignFileError;
  Val6 := 112;
  Val4 := 112;
  if WindFlag22<>0 then begin
    Val4 := 71;
    Val6 := 78;
  end;
  OpenWindow(CentreCol - 38, 2, CentreCol + 38, 17, Val4, Val4, 3, 1, Val6 or 128, ' Runtime error ');
  WriteColourAt(2, 1, Val4, 'Error code : '+LongStr(Slot101));
  WriteAt(2, 2, 'Error text : '+FormatDialogsError(Slot101));
  WriteAt(2, 3, 'Address    : '+HexWord(seg(Slot102^))+':'+HexWord(ofs(Slot102^)));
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
  EmsiFlag5Word := PickItem(12, 3, Val2, SetuFlag36, 1, 0, 0);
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
      if StarFlag23<>0 then begin
        DialogsCallDos3;
        if SetuFlag62<>0 then begin
          TermUtilAssignFile3(0);
        end;
        if StarFlag18<>0 then begin
          DialogsAssignFile4;
        end;
      end;
      if (Val2=3) or (StarFlag23<>0) then begin
        PositionWindows2;
        SetCursorPos(StarFlag11, StarFlag12);
        SetWinPick3(StarFlag21);
      end else begin
        RunStartup3;
      end;
      halt(255);
    end;
  end;
end;
{ Run version. }
procedure RunVersion;
begin
  ErrTrapSetVector(1, @ShowVersionError);
end;
end.
