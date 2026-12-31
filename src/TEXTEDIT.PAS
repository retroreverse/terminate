{ Text editor shell. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit TextEdit;
interface
uses Imports;
procedure UpdateTextEdit(Arg11: TStr80; Arg: byte; Arg2: byte);
implementation

{ Associate a path with PbSeArea416. }
procedure UpdateTextEdit(Arg11: TStr80; Arg: byte; Arg2: byte);
var
  Value: byte;
  Value2: byte;

  { Associate a path with PbSeArea416. }
  function TextEditWriteKeyboard(Arg12: TStr40): TStr80;
  var
    ArgView: byte absolute Arg12;

  begin
    if ArgView<=10 then begin
      TextEditWriteKeyboard := PadRight(Arg12, 10);
    end else begin
      TextEditWriteKeyboard := copy(Arg12, 1, 9)+#16;                 { Extract the required part of the string. }
    end;
  end;


begin
  if Arg2<>0 then begin
    ClearLoad(Arg11);
  end;
  OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea26, UserArea28, 0, 0, UserArea27, '');
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea26, UserArea28, 0, 0, UserArea27, '');
  WriteColourAt(1, 25, EngArea50, PadRight('Esc=Exit Enter=Edit³Comment: '+copy(TextArea4, 1, 35), ord(ScreenCols)-15)+
  '³ '+PadRight(
    Arg11+'.KBD', 12)+' ');
  PutCellAttr(21, 25, char(ProtArea11));
  UserArea76 := UserArea28;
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
  ColourRect(1, 1, 80, 1, ord(UserArea26));
  ColourRect(1, 2, 1, 4, ord(UserArea26));
  ColourRect(1, 14, 80, 14, ord(UserArea26));
  ColourRect(1, 5, 21, 5, ord(UserArea26));
  ColourRect(22, 2, 22, 24, ord(UserArea26));
  UserArea76 := SetuArea17;
  for CallArea4 := 1 to 6 do begin
    WriteAt(11, CallArea4+6, TextEditWriteKeyboard(CnstArea35View[CallArea4]));
  end;
  for CallArea4 := 7 to 16 do begin
    WriteAt(11, CallArea4+8, TextEditWriteKeyboard(CnstArea35View[CallArea4]));
  end;
  for CallArea4 := 17 to 28 do begin
    WriteAt(33, CallArea4-15, TextEditWriteKeyboard(CnstArea35View[CallArea4]));
  end;
  for CallArea4 := 29 to 38 do begin
    WriteAt(33, CallArea4-14, TextEditWriteKeyboard(CnstArea35View[CallArea4]));
  end;
  for CallArea4 := 39 to 50 do begin
    WriteAt(54, CallArea4-37, TextEditWriteKeyboard(CnstArea35View[CallArea4]));
  end;
  for CallArea4 := 51 to 60 do begin
    WriteAt(54, CallArea4-36, TextEditWriteKeyboard(CnstArea35View[CallArea4]));
  end;
  for CallArea4 := 61 to 64 do begin
    WriteAt(71, CallArea4-46, TextEditWriteKeyboard(CnstArea35View[CallArea4]));
  end;
  WriteAt(71, 20, TextEditWriteKeyboard(TextArea2));
  WriteAt(71, 21, TextEditWriteKeyboard(TextArea3));
  WriteAt(71, 23, TextEditWriteKeyboard(DialArea74));
  for CallArea4 := 1 to 12 do begin
    WriteAt(71, CallArea4+1, TextEditWriteKeyboard(CnstArea34View[CallArea4]));
  end;
  Value := 1;
  Value2 := 1;
  repeat
    SetHelpTopic('EMULATIO.HLP', '^hEdit keyboard^n');                { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    ModeArea := 1;
    ModeArea35 := 21823819;
    SetuArea15 := 67;
    SetuArea9 := 0;
    case Value of
      1: begin
        SetuArea9 := 0;
        for CallArea4 := 1 to 5 do begin
          CnstArea2View[CallArea4] := false;
        end;
        ModeArea17 := 0;
        TextArea := 0;
        { Check the keyboard input. }
        LastKey := PickItem(2, 23, Value2, ord(ModeArea38), 1, 8, 0);
        if LastKey=13 then begin
          Arg := 1;
          case Value2 of
            6..11: begin
              UserArea12 := TermKeysGetTermKeys30(CnstArea35View3[Value2-5].a, ' Alt-A = ASCII ', 20, SetuArea);
              WriteAt(11, Value2+1, TextEditWriteKeyboard(CnstArea35View[Value2-5]));
            end;
            14..23: begin
              UserArea12 := TermKeysGetTermKeys30(CnstArea35View3[Value2-7].a, ' Alt-A = ASCII ', 20, SetuArea);
              WriteAt(11, Value2+1, TextEditWriteKeyboard(CnstArea35View[Value2-7]));
            end;
          end;
        end;
      end;
      2: begin
        TextArea := 0;
        { Check the keyboard input. }
        LastKey := PickItem(2, 23, Value2, ord(ModeArea38), 24, 31, 0);
        if LastKey=13 then begin
          Arg := 1;
          case Value2 of
            1..12: begin
              UserArea12 := TermKeysGetTermKeys30(CnstArea35View3[Value2+16].a, ' Alt-A = ASCII ', 20, SetuArea);
              WriteAt(33, Value2+1, TextEditWriteKeyboard(CnstArea35View[Value2+16]));
            end;
            14..23: begin
              UserArea12 := TermKeysGetTermKeys30(CnstArea35View3[Value2+15].a, ' Alt-A = ASCII ', 20, SetuArea);
              WriteAt(33, Value2+1, TextEditWriteKeyboard(CnstArea35View[Value2+15]));
            end;
          end;
        end;
      end;
      3: begin
        TextArea := 0;
        { Check the keyboard input. }
        LastKey := PickItem(2, 23, Value2, ord(ModeArea38), 44, 52, 0);
        if LastKey=13 then begin
          Arg := 1;
          case Value2 of
            1..12: begin
              UserArea12 := TermKeysGetTermKeys30(CnstArea35View3[Value2+38].a, ' Alt-A = ASCII ', 20, SetuArea);
              WriteAt(54, Value2+1, TextEditWriteKeyboard(CnstArea35View[Value2+38]));
            end;
            14..23: begin
              UserArea12 := TermKeysGetTermKeys30(CnstArea35View3[Value2+37].a, ' Alt-A = ASCII ', 20, SetuArea);
              WriteAt(54, Value2+1, TextEditWriteKeyboard(CnstArea35View[Value2+37]));
            end;
          end;
        end;
      end;
      4: begin
        TextArea := 0;
        ModeArea21 := 0;
        SetuArea14 := 0;
        { Check the keyboard input. }
        LastKey := PickItem(2, 22, Value2, ord(ModeArea38), 65, 69, 0);
        if LastKey=13 then begin
          Arg := 1;
          case Value2 of
            1..12: begin
              UserArea12 := TermKeysGetTermKeys30(CnstArea34View[Value2], ' Alt-A = ASCII ', 40, SetuArea);
              WriteAt(71, Value2+1, TextEditWriteKeyboard(CnstArea34View[Value2]));
            end;
            14..17: begin
              UserArea12 := TermKeysGetTermKeys30(CnstArea35View3[Value2+47].a, ' Alt-A = ASCII ', 20, SetuArea);
              WriteAt(71, Value2+1, TextEditWriteKeyboard(CnstArea35View[Value2+47]));
            end;
            19..20: begin
              UserArea12 := TermKeysGetTermKeys30(CnstArea35View3[Value2+46].a, ' Alt-A = ASCII ', 20, SetuArea);
              WriteAt(71, Value2+1, TextEditWriteKeyboard(CnstArea35View[Value2+46]));
            end;
            22: begin
              UserArea12 := TermKeysGetTermKeys30(CnstArea35View3[Value2+45].a, ' Alt-A = ASCII ', 20, SetuArea);
              WriteAt(71, Value2+1, TextEditWriteKeyboard(CnstArea35View[Value2+45]));
            end;
          end;
        end;
      end;
    end;
    if GetWinPick10(LastKey)=67 then begin                            { Check the keyboard input. }
      Arg := 1;
      WinPickGetWinPick22(30, 25, EngArea50, char(ProtArea11), 35, TextArea4View, SetuArea);
    end else if LastKey=331 then begin
      dec(Value);
      if Value=0 then begin
        Value := 4;
      end;
    end else if LastKey=333 then begin
      inc(Value);
      if Value=5 then begin
        Value := 1;
      end;
    end;
  until LastKey=27;                                                   { Check the keyboard input. }
  if (Arg<>0) and ConfirmChoice('Save changes ?', 0, 1) then begin
    assign(PbSeArea416, PhonArea16+Arg11+'.KBD');
    rewrite(PbSeArea416, 2000);
    write(PbSeArea416View3, PbSeArea409);
    close(PbSeArea416);
    if ioresult<>0 then begin
      TermKeysUpdateTermKeys19('Could not write file', 1);
    end;
  end;
  CloseWindow;
  CloseWindow;
end;

end.
