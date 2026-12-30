{ Keyboard and screen services. }
{$G+,A+}
unit KeybWrit;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, Dialogs, TermKeys, DosUti26, ColoSele, StriMess;
type
  TItems = array[0..3094] of TStr20;
  TItems2 = array[0..1584] of TStr40;
  TItems3 = array[0..64999] of Byte;
  TItem = record v: Byte; x: array[1..20] of Byte end;
  TItems4 = array[0..3094] of TItem;
  TItem2 = record v: Byte; x: array[1..40] of Byte end;
  TItems5 = array[0..1584] of TItem2;
var
  WritArea38Index: Integer absolute WritArea38;
  KeybArea4Text: String absolute KeybArea4;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  ModeArea40Count: Longint absolute ModeArea40;
  SetuArea15Word: Word absolute SetuArea15;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  AllCharsView: TSet32 absolute AllChars;
  KeybArea2Value: Byte absolute KeybArea2;
  SetuArea14Value: Byte absolute SetuArea14;
  KeybArea5View: TStr40 absolute KeybArea5;
  PbSeArea411View: TFile absolute PbSeArea411;
  PbSeArea411View2: TFileB absolute PbSeArea411;
  DialArea29Value: Byte absolute DialArea29;
  WritArea123View: TItems absolute WritArea123;
  WritArea126View: TItems2 absolute WritArea126;
  ModeArea16View: TItems3 absolute ModeArea16;
  WritArea123View2: TItems4 absolute WritArea123;
  WritArea126View2: TItems5 absolute WritArea126;
procedure UpdateKeybWrit(Arg: TStr80; Arg2: Byte; Arg3: Byte);
implementation

{$F+}
procedure UpdateKeybWrit(Arg: TStr80; Arg2: Byte; Arg3: Byte);
var
  Value: Byte;
  Dispatch20: Byte;
  {$F+}
  function KeybWritWriteKeyboard(InnerArg: TStr40): TStr80;
  var
    Value2: Byte absolute InnerArg;
  begin
    if Value2 <= 10 then
    begin
      KeybWritWriteKeyboard := StriMessClearStriMess(InnerArg, 10);
    end
    else
    begin
      KeybWritWriteKeyboard := Copy(InnerArg, 1, 9)+#16;              { Extract the required part of the string. }
    end;
  end;

begin
  if Arg3 <> 0 then
  begin
    ClearLoad(Arg);
  end;
  WriteMemory(1, 1, ScreenCols, ScreenRows, CostArea20, CostArea21, 0, 0, HostArea15, '');
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, CostArea20, CostArea21, 0, 0, HostArea15, '');
  ColoSeleUpdateColoSele16(1, 25, WritArea97, StriMessClearStriMess('Esc=Exit Enter=Edit'#179'Comment: '+Copy(KeybArea5,
  1, 35), ScreenCols - 15)+#179' '+
StriMessClearStriMess(Arg+'.KBD', 12)+' ');
  ColoSeleUpdateColoSele9(21, 25, InfoArea9);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(1, 1, (#218#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#194#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196));
  ColoSeleUpdateColoSele14(1, 2, (#179'                    '#179' F1         '+'         Sh-F1                C-F1'));
  ColoSeleUpdateColoSele14(1, 3, (#179'  Keyboard mapping  '#179' F2         '+'         Sh-F2                C-F2'));
  ColoSeleUpdateColoSele14(1, 4, (#179'                    '#179' F3         '+'         Sh-F3                C-F3'));
  ColoSeleUpdateColoSele14(1, 5, (#192#196#196#196#196#196#196#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#180' F4         '+'         Sh-F4                C-F4'));
  ColoSeleUpdateColoSele14(1, 6, ('                     '#179' F5         '+'         Sh-F5                C-F5'));
  ColoSeleUpdateColoSele14(1, 7, ('Keypad *             '#179' F6         '+'         Sh-F6                C-F6'));
  ColoSeleUpdateColoSele14(1, 8, ('Keypad -             '#179' F7         '+'         Sh-F7                C-F7'));
  ColoSeleUpdateColoSele14(1, 9, ('Keypad +             '#179' F8         '+'         Sh-F8                C-F8'));
  ColoSeleUpdateColoSele14(1, 10, ('Keypad .             '#179' F9         '+'         Sh-F9                C-F9'));
  ColoSeleUpdateColoSele14(1, 11, ('Keypad /             '#179' F10        '+'         Sh-F10               C-F10'));
  ColoSeleUpdateColoSele14(1, 12, ('Keypad<'#217'             '#179' F11        '+'         Sh-F11               C-F11'));
  ColoSeleUpdateColoSele14(1, 13, ('                     '#179' F12        '+'         Sh-F12               C-F12'));
  ColoSeleUpdateColoSele14(1, 14, (#196#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#197#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#196#196+#196#196#196#196#196#196#196#196#196#196));
  ColoSeleUpdateColoSele14(1, 15, ('Tab                  '#179' Keypad 0   '+'         Grey CUp             CurUp'));
  ColoSeleUpdateColoSele14(1, 16, ('Sh-Tab               '#179' Keypad 1   '+'         Grey CDn             CurDn'));
  ColoSeleUpdateColoSele14(1, 17, ('Insert               '#179' Keypad 2   '+'         Grey CLf             CurLf'));
  ColoSeleUpdateColoSele14(1, 18, ('Delete               '#179' Keypad 3   '+'         Grey CRt             CurRt'));
  ColoSeleUpdateColoSele14(1, 19, 'Bckspace             '#179' Keypad 4            Grey Ins');
  ColoSeleUpdateColoSele14(1, 20, ('C-Home               '#179' Keypad 5   '+'         Grey Del             Home'));
  ColoSeleUpdateColoSele14(1, 21, ('C-End                '#179' Keypad 6  '+'          Grey Home            End'));
  ColoSeleUpdateColoSele14(1, 22, 'C-PgUp               '#179' Keypad 7            Grey End');
  ColoSeleUpdateColoSele14(1, 23, ('C-PgDn               '#179' Keypad 8   '+'         Grey PgUp            Enter'));
  ColoSeleUpdateColoSele14(1, 24, 'C-Bckspc             '#179' Keypad 9            Grey PgDn');
  ColoSeleUpdateColoSele10(1, 1, 80, 1, CostArea20);
  ColoSeleUpdateColoSele10(1, 2, 1, 4, CostArea20);
  ColoSeleUpdateColoSele10(1, 14, 80, 14, CostArea20);
  ColoSeleUpdateColoSele10(1, 5, 21, 5, CostArea20);
  ColoSeleUpdateColoSele10(22, 2, 22, 24, CostArea20);
  CostArea99 := CostArea22;
  for WritArea38Index := 1 to 6 do
  begin
    ColoSeleUpdateColoSele14(11, WritArea38 + 6, KeybWritWriteKeyboard(WritArea123View[WritArea38]));
  end;
  for WritArea38Index := 7 to 16 do
  begin
    ColoSeleUpdateColoSele14(11, WritArea38 + 8, KeybWritWriteKeyboard(WritArea123View[WritArea38]));
  end;
  for WritArea38Index := 17 to 28 do
  begin
    ColoSeleUpdateColoSele14(33, WritArea38 - 15, KeybWritWriteKeyboard(WritArea123View[WritArea38]));
  end;
  for WritArea38Index := 29 to 38 do
  begin
    ColoSeleUpdateColoSele14(33, WritArea38 - 14, KeybWritWriteKeyboard(WritArea123View[WritArea38]));
  end;
  for WritArea38Index := 39 to 50 do
  begin
    ColoSeleUpdateColoSele14(54, WritArea38 - 37, KeybWritWriteKeyboard(WritArea123View[WritArea38]));
  end;
  for WritArea38Index := 51 to 60 do
  begin
    ColoSeleUpdateColoSele14(54, WritArea38 - 36, KeybWritWriteKeyboard(WritArea123View[WritArea38]));
  end;
  for WritArea38Index := 61 to 64 do
  begin
    ColoSeleUpdateColoSele14(71, WritArea38 - 46, KeybWritWriteKeyboard(WritArea123View[WritArea38]));
  end;
  ColoSeleUpdateColoSele14(71, 20, KeybWritWriteKeyboard(KeybArea3));
  ColoSeleUpdateColoSele14(71, 21, KeybWritWriteKeyboard(KeybArea4Text));
  ColoSeleUpdateColoSele14(71, 23, KeybWritWriteKeyboard(DialArea57));
  for WritArea38Index := 1 to 12 do
  begin
    ColoSeleUpdateColoSele14(71, WritArea38 + 1, KeybWritWriteKeyboard(WritArea126View[WritArea38]));
  end;
  Value := 1;
  Dispatch20 := 1;
  repeat
    DosUti26UpdateDosUti2611('EMULATIO.HLP', '^hEdit keyboard^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    ModeArea4 := 1;
    ModeArea40Count := 21823819;
    SetuArea15Word := 67;
    ModeArea3 := 0;
    case Value of
      1:
        begin
          ModeArea3 := 0;
          for WritArea38Index := 1 to 5 do
          begin
            ModeArea16View[WritArea38] := 0;
          end;
          ModeArea24 := 0;
          KeybArea := 0;
          { Check the keyboard input. }
          LastKey := DosUti26ClearDosUti26(2, 23, Dispatch20, CostArea23, 1, 8, 0);
          if LastKey = 13 then
          begin
            Arg2 := 1;
            case Dispatch20 of
              6..11:
                begin
                  SetuArea9 := TermKeysGetTermKeys17(WritArea123View2[Dispatch20 - 5].v, ' Alt-A = ASCII ', 20,
  AllCharsView);
                  ColoSeleUpdateColoSele14(11, Dispatch20 + 1, KeybWritWriteKeyboard(WritArea123View[Dispatch20 - 5]));
                end;
              14..23:
                begin
                  SetuArea9 := TermKeysGetTermKeys17(WritArea123View2[Dispatch20 - 7].v, ' Alt-A = ASCII ', 20,
  AllCharsView);
                  ColoSeleUpdateColoSele14(11, Dispatch20 + 1, KeybWritWriteKeyboard(WritArea123View[Dispatch20 - 7]));
                end;
            end;
          end;
        end;
      2:
        begin
          KeybArea := 0;
          { Check the keyboard input. }
          LastKey := DosUti26ClearDosUti26(2, 23, Dispatch20, CostArea23, 24, 31, 0);
          if LastKey = 13 then
          begin
            Arg2 := 1;
            case Dispatch20 of
              1..12:
                begin
                  SetuArea9 := TermKeysGetTermKeys17(WritArea123View2[Dispatch20 + 16].v, ' Alt-A = ASCII ', 20,
  AllCharsView);
                  ColoSeleUpdateColoSele14(33, Dispatch20 + 1, KeybWritWriteKeyboard(WritArea123View[Dispatch20 + 16]));
                end;
              14..23:
                begin
                  SetuArea9 := TermKeysGetTermKeys17(WritArea123View2[Dispatch20 + 15].v, ' Alt-A = ASCII ', 20,
  AllCharsView);
                  ColoSeleUpdateColoSele14(33, Dispatch20 + 1, KeybWritWriteKeyboard(WritArea123View[Dispatch20 + 15]));
                end;
            end;
          end;
        end;
      3:
        begin
          KeybArea := 0;
          { Check the keyboard input. }
          LastKey := DosUti26ClearDosUti26(2, 23, Dispatch20, CostArea23, 44, 52, 0);
          if LastKey = 13 then
          begin
            Arg2 := 1;
            case Dispatch20 of
              1..12:
                begin
                  SetuArea9 := TermKeysGetTermKeys17(WritArea123View2[Dispatch20 + 38].v, ' Alt-A = ASCII ', 20,
  AllCharsView);
                  ColoSeleUpdateColoSele14(54, Dispatch20 + 1, KeybWritWriteKeyboard(WritArea123View[Dispatch20 + 38]));
                end;
              14..23:
                begin
                  SetuArea9 := TermKeysGetTermKeys17(WritArea123View2[Dispatch20 + 37].v, ' Alt-A = ASCII ', 20,
  AllCharsView);
                  ColoSeleUpdateColoSele14(54, Dispatch20 + 1, KeybWritWriteKeyboard(WritArea123View[Dispatch20 + 37]));
                end;
            end;
          end;
        end;
      4:
        begin
          KeybArea := 0;
          KeybArea2Value := 0;
          SetuArea14Value := 0;
          { Check the keyboard input. }
          LastKey := DosUti26ClearDosUti26(2, 22, Dispatch20, CostArea23, 65, 69, 0);
          if LastKey = 13 then
          begin
            Arg2 := 1;
            case Dispatch20 of
              1..12:
                begin
                  SetuArea9 := TermKeysGetTermKeys17(WritArea126View2[Dispatch20].v, ' Alt-A = ASCII ', 40,
  AllCharsView);
                  ColoSeleUpdateColoSele14(71, Dispatch20 + 1, KeybWritWriteKeyboard(WritArea126View[Dispatch20]));
                end;
              14..17:
                begin
                  SetuArea9 := TermKeysGetTermKeys17(WritArea123View2[Dispatch20 + 47].v, ' Alt-A = ASCII ', 20,
  AllCharsView);
                  ColoSeleUpdateColoSele14(71, Dispatch20 + 1, KeybWritWriteKeyboard(WritArea123View[Dispatch20 + 47]));
                end;
              19..20:
                begin
                  SetuArea9 := TermKeysGetTermKeys17(WritArea123View2[Dispatch20 + 46].v, ' Alt-A = ASCII ', 20,
  AllCharsView);
                  ColoSeleUpdateColoSele14(71, Dispatch20 + 1, KeybWritWriteKeyboard(WritArea123View[Dispatch20 + 46]));
                end;
              22:
                begin
                  SetuArea9 := TermKeysGetTermKeys17(WritArea123View2[Dispatch20 + 45].v, ' Alt-A = ASCII ', 20,
  AllCharsView);
                  ColoSeleUpdateColoSele14(71, Dispatch20 + 1, KeybWritWriteKeyboard(WritArea123View[Dispatch20 + 45]));
                end;
            end;
          end;
        end;
    end;
    if DosUti26GetDosUti2619(LastKey) = 67 then                       { Check the keyboard input. }
    begin
      Arg2 := 1;
      DosUti26GetDosUti2611(30, 25, WritArea97, InfoArea9, 35, KeybArea5View, AllCharsView);
    end
    else if LastKey = 331 then
    begin
      Dec(Value);
      if Value = 0 then
      begin
        Value := 4;
      end;
    end
    else if LastKey = 333 then
    begin
      Inc(Value);
      if Value = 5 then
      begin
        Value := 1;
      end;
    end;
  until LastKey = 27;                                                 { Check the keyboard input. }
  if (Arg2 <> 0) and (DialogsGetDialogs11('Save changes ?', 0, 1) <> 0) then
  begin
    Assign(PbSeArea411View, PbFiArea19+Arg+'.KBD');
    Rewrite(PbSeArea411View, 2000);
    Write(PbSeArea411View2, DialArea29Value);
    Close(PbSeArea411View);
    if IOResult <> 0 then
    begin
      TermKeysUpdateTermKeys8('Could not write file', 1);
    end;
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele28;
end;

end.
