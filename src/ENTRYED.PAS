{ Phonebook entry editor. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit EntryEd;
interface
uses TTypes;
procedure RunEntryEd(Arg: TStr80; Arg2: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, Dialogs, TermUtil, WinPick, Windows, StrUtil;
var
  AllCharsView: ZSet absolute AllChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  HelpBufPtr: pointer absolute HelpBuf;
  ConfFlag4Buffer: array[0..1] of byte absolute ConfFlag4;
  ConfNumCount: longint absolute ConfNum;
  SetuTotalWord: word absolute SetuTotal;
  EntrBufBuffer: array[0..1] of TStr20 absolute EntrBuf;
  EntrBufBuffer2: array[0..1] of TByteArray21 absolute EntrBuf;
  EntrBuf2Text: string absolute EntrBuf2;
  EntrFlag3Text: string absolute EntrFlag3;
  EntrBuf3Buffer: array[0..1] of TStr40 absolute EntrBuf3;
  EntrBuf3Buffer2: array[0..1] of TByteArray41 absolute EntrBuf3;
  EntrAreaText: string absolute EntrArea;
  InfoArea8View: FByte absolute InfoArea8;
{ Run entry ed. }
procedure RunEntryEd(Arg: TStr80; Arg2: byte);
var
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  { Edit keyboard settings and help. }
  function EntryEdCreateFileKeyboard(Temp: TStr40): TStr80;
  begin
    if (TOctetView10(Temp).v)<=10 then begin
      EntryEdCreateFileKeyboard := PadRight(Temp, 10);
    end else begin
      EntryEdCreateFileKeyboard := copy(Temp, 1, 9)+#16;
    end;
  end;
begin
  TermUtilAssignFile4(Arg);
  OpenWindow(1, 1, ScreenCols, ScreenRows, SetuFlag31, SetuFlag33, 0, 0, SetuFlag32, '');
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, SetuFlag31, SetuFlag33, 0, 0, SetuFlag32, '');
  WriteColourAt(1, 25, InfoFlag16, PadRight('Esc=Exit Enter=Edit³Comment: '+copy(EntrAreaText, 1, 35), ScreenCols - 15)+
  '³ '+
PadRight(Arg+'.KBD', 12)+' ');
  PutCellAttr(21, 25, InfoFlag17);
  UserFlag51 := SetuFlag33;
  WriteAt(1, 1, 'ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ');
  WriteAt(1, 2, '³                    ³ F1                  Sh-F1                C-F1');
  WriteAt(1, 3, '³  Keyboard mapping  ³ F2                  Sh-F2                C-F2');
  WriteAt(1, 4, '³                    ³ F3                  Sh-F3                C-F3');
  WriteAt(1, 5, 'ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ F4                  Sh-F4                C-F4');
  WriteAt(1, 6, '                     ³ F5                  Sh-F5                C-F5');
  WriteAt(1, 7, 'Keypad *             ³ F6                  Sh-F6                C-F6');
  WriteAt(1, 8, 'Keypad -             ³ F7                  Sh-F7                C-F7');
  WriteAt(1, 9, 'Keypad +             ³ F8                  Sh-F8                C-F8');
  WriteAt(1, 10, 'Keypad .             ³ F9                  Sh-F9                C-F9');
  WriteAt(1, 11, 'Keypad /             ³ F10                 Sh-F10               C-F10');
  WriteAt(1, 12, 'Keypad<Ù             ³ F11                 Sh-F11               C-F11');
  WriteAt(1, 13, '                     ³ F12                 Sh-F12               C-F12');
  WriteAt(1, 14, 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ');
  WriteAt(1, 15, 'Tab                  ³ Keypad 0            Grey CUp             CurUp');
  WriteAt(1, 16, 'Sh-Tab               ³ Keypad 1            Grey CDn             CurDn');
  WriteAt(1, 17, 'Insert               ³ Keypad 2            Grey CLf             CurLf');
  WriteAt(1, 18, 'Delete               ³ Keypad 3            Grey CRt             CurRt');
  WriteAt(1, 19, 'Bckspace             ³ Keypad 4            Grey Ins');
  WriteAt(1, 20, 'C-Home               ³ Keypad 5            Grey Del             Home');
  WriteAt(1, 21, 'C-End                ³ Keypad 6            Grey Home            End');
  WriteAt(1, 22, 'C-PgUp               ³ Keypad 7            Grey End');
  WriteAt(1, 23, 'C-PgDn               ³ Keypad 8            Grey PgUp            Enter');
  WriteAt(1, 24, 'C-Bckspc             ³ Keypad 9            Grey PgDn');
  ColourRect(1, 1, 80, 1, SetuFlag31);
  ColourRect(1, 2, 1, 4, SetuFlag31);
  ColourRect(1, 14, 80, 14, SetuFlag31);
  ColourRect(1, 5, 21, 5, SetuFlag31);
  ColourRect(22, 2, 22, 24, SetuFlag31);
  UserFlag51 := SetuFlag34;
  for FileNum19 := 1 to 6 do begin
    WriteAt(11, FileNum19 + 6, EntryEdCreateFileKeyboard(EntrBufBuffer[FileNum19]));
  end;
  for FileNum19 := 7 to 16 do begin
    WriteAt(11, FileNum19 + 8, EntryEdCreateFileKeyboard(EntrBufBuffer[FileNum19]));
  end;
  for FileNum19 := 17 to 28 do begin
    WriteAt(33, FileNum19 - 15, EntryEdCreateFileKeyboard(EntrBufBuffer[FileNum19]));
  end;
  for FileNum19 := 29 to 38 do begin
    WriteAt(33, FileNum19 - 14, EntryEdCreateFileKeyboard(EntrBufBuffer[FileNum19]));
  end;
  for FileNum19 := 39 to 50 do begin
    WriteAt(54, FileNum19 - 37, EntryEdCreateFileKeyboard(EntrBufBuffer[FileNum19]));
  end;
  for FileNum19 := 51 to 60 do begin
    WriteAt(54, FileNum19 - 36, EntryEdCreateFileKeyboard(EntrBufBuffer[FileNum19]));
  end;
  for FileNum19 := 61 to 64 do begin
    WriteAt(71, FileNum19 - 46, EntryEdCreateFileKeyboard(EntrBufBuffer[FileNum19]));
  end;
  WriteAt(71, 20, EntryEdCreateFileKeyboard(EntrBuf2Text));
  WriteAt(71, 21, EntryEdCreateFileKeyboard(EntrFlag3Text));
  WriteAt(71, 23, EntryEdCreateFileKeyboard(DialArea28));
  for FileNum19 := 1 to 12 do begin
    WriteAt(71, FileNum19 + 1, EntryEdCreateFileKeyboard(EntrBuf3Buffer[FileNum19]));
  end;
  Val2 := 1;
  Val4 := 1;
  SetHelpTopic('EMULATIO.HLP', '^hEdit keyboard^n');                    { Select help for this screen. }
  repeat
    HelpBufPtr := @ShowContextHelp;
    ConfFlag3 := 1;
    ConfNumCount := 21823819;
    SetuTotalWord := 67;
    ConfFlag2 := 0;
    case Val2 of
      1: begin
        ConfFlag2 := 0;
        for FileNum19 := 1 to 5 do begin
          ConfFlag4Buffer[FileNum19] := 0;
        end;
        ConfFlag12 := 0;
        EntrFlag := 0;
        LastKey := PickItem(2, 23, Val4, SetuFlag36, 1, 8, 0);
        if LastKey=13 then begin
          Arg2 := 1;
          case Val4 of
            6..11: begin
              SetuNum5 := ShowTermUtil2(EntrBufBuffer2[Val4 - 5], ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(11, Val4 + 1, EntryEdCreateFileKeyboard(EntrBufBuffer[Val4 - 5]));
            end;
            14..23: begin
              SetuNum5 := ShowTermUtil2(EntrBufBuffer2[Val4 - 7], ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(11, Val4 + 1, EntryEdCreateFileKeyboard(EntrBufBuffer[Val4 - 7]));
            end;
          end;
        end;
      end;
      2: begin
        EntrFlag := 0;
        LastKey := PickItem(2, 23, Val4, SetuFlag36, 24, 31, 0);
        if LastKey=13 then begin
          Arg2 := 1;
          case Val4 of
            1..12: begin
              SetuNum5 := ShowTermUtil2(EntrBufBuffer2[Val4 + 16], ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(33, Val4 + 1, EntryEdCreateFileKeyboard(EntrBufBuffer[Val4 + 16]));
            end;
            14..23: begin
              SetuNum5 := ShowTermUtil2(EntrBufBuffer2[Val4 + 15], ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(33, Val4 + 1, EntryEdCreateFileKeyboard(EntrBufBuffer[Val4 + 15]));
            end;
          end;
        end;
      end;
      3: begin
        EntrFlag := 0;
        LastKey := PickItem(2, 23, Val4, SetuFlag36, 44, 52, 0);
        if LastKey=13 then begin
          Arg2 := 1;
          case Val4 of
            1..12: begin
              SetuNum5 := ShowTermUtil2(EntrBufBuffer2[Val4 + 38], ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(54, Val4 + 1, EntryEdCreateFileKeyboard(EntrBufBuffer[Val4 + 38]));
            end;
            14..23: begin
              SetuNum5 := ShowTermUtil2(EntrBufBuffer2[Val4 + 37], ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(54, Val4 + 1, EntryEdCreateFileKeyboard(EntrBufBuffer[Val4 + 37]));
            end;
          end;
        end;
      end;
      4: begin
        EntrFlag := 0;
        EntrFlag2 := 0;
        SetuFlag9 := 0;
        LastKey := PickItem(2, 22, Val4, SetuFlag36, 65, 69, 0);
        if LastKey=13 then begin
          Arg2 := 1;
          case Val4 of
            1..12: begin
              SetuNum5 := ShowTermUtil2(EntrBuf3Buffer2[Val4], ' Alt-A = ASCII ', 40, AllCharsView);
              WriteAt(71, Val4 + 1, EntryEdCreateFileKeyboard(EntrBuf3Buffer[Val4]));
            end;
            14..17: begin
              SetuNum5 := ShowTermUtil2(EntrBufBuffer2[Val4 + 47], ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(71, Val4 + 1, EntryEdCreateFileKeyboard(EntrBufBuffer[Val4 + 47]));
            end;
            19..20: begin
              SetuNum5 := ShowTermUtil2(EntrBufBuffer2[Val4 + 46], ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(71, Val4 + 1, EntryEdCreateFileKeyboard(EntrBufBuffer[Val4 + 46]));
            end;
            22: begin
              SetuNum5 := ShowTermUtil2(EntrBufBuffer2[Val4 + 45], ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(71, Val4 + 1, EntryEdCreateFileKeyboard(EntrBufBuffer[Val4 + 45]));
            end;
          end;
        end;
      end;
    end;
    if GetWinPick10(LastKey)=67 then begin
      Arg2 := 1;
      RunWinPick4(30, 25, InfoFlag16, InfoFlag17, 35, EntrArea, AllCharsView);
    end else begin
      if LastKey=331 then begin
        dec(Val2);
        if Val2=0 then begin
          Val2 := 4;
        end;
      end else begin
        if LastKey=333 then begin
          inc(Val2);
          if Val2=5 then begin
            Val2 := 1;
          end;
        end;
      end;
    end;
  until LastKey=27;
  if (Arg2<>0) and (ConfirmChoice('Save changes ?', 0, 1)<>0) then begin
    rewrite(InfoArea8, 2000);
    write(InfoArea8View, InfoFlag13);
    close(InfoArea8);
    if ioresult<>0 then begin
      ShowErrorMessage('Could not write file', 1);
    end;
  end;
  CloseWindow;
  CloseWindow;
end;
end.
