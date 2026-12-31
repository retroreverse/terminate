{ Phonebook entry editor. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit EntryEd;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunEntryEd(Arg: TStr80; Arg2: byte);
implementation
uses Startup, TermHelp, Dialogs, TermUtil, WinPick, Windows, StrUtil;
type
  TBlock21=record case byte of 0: (f: byte); 1: (x: array[1..21] of byte) end;
  TBlock41=record case byte of 0: (f: byte); 1: (x: array[1..41] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte) end;
  PString=^string;
  PDataView=^TDataView;
var
  ConfFlag8Buffer: array[0..65519] of byte absolute ConfFlag8;
  DialBuf4Buffer: array[0..3119] of TBlock21 absolute DialBuf4;
  InfoBuf4Buffer: array[0..1597] of TBlock41 absolute InfoBuf4;
  ConfFlagValue: byte absolute ConfFlag;
  ConfFlag2Value: byte absolute ConfFlag2;
  ConfFlag18Value: byte absolute ConfFlag18;
  EntrFlagValue: byte absolute EntrFlag;
  EntrFlag2Value: byte absolute EntrFlag2;
  EntrBufValue: byte absolute EntrBuf;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  DialBuf5Value: byte absolute DialBuf5;
  MainFlag9Value: byte absolute MainFlag9;
  InfoFlag9Value: byte absolute InfoFlag9;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag39Value: byte absolute ConfFlag39;
  MainFlag18Value: byte absolute MainFlag18;
  AllCharsView: TSB absolute AllChars;
  InfoBuf7View: file absolute InfoBuf7;
  InfoBuf7View2: TDataFile absolute InfoBuf7;
  LastKeyIndex: integer absolute LastKey;
  ConfNum2Index: integer absolute ConfNum2;
  ConfNum3Index: integer absolute ConfNum3;
  UINum10Index: integer absolute UINum10;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  EntrBuf3View: TStr40 absolute EntrBuf3;
  EntrBuf2Text: string absolute EntrBuf2;
  EntrFlag3Text: string absolute EntrFlag3;
  DialBuf33Text: string absolute DialBuf33;
  EntrBuf3Text: string absolute EntrBuf3;
{$F+}
{ Run entry ed. }
procedure RunEntryEd(Arg: TStr80; Arg2: byte);
var Val2: byte;
  Val3: byte;
  { Edit keyboard settings and help. }
  function EntryEdCreateFileKeyboard(Temp: TStr40): TStr80;
  var Temp2: TDataView absolute Temp;
  begin
    if (Temp2.Val<=10) then
      EntryEdCreateFileKeyboard := PadRight(Temp, 10)
    else
      EntryEdCreateFileKeyboard := copy(Temp, 1, 9)+#16;
  end;
begin
  TermUtilAssignFile4(Arg);
  OpenWindow(1, 1, ScreenColsValue, ScreenRowsValue, ConfFlag33Value, ConfFlag35Value, 0, 0, ConfFlag34Value, '');
  OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 25, ConfFlag33Value, ConfFlag35Value, 0, 0, ConfFlag34Value,
  '');
  WriteColourAt(1, 25, MainFlag9Value, PadRight('Esc=Exit Enter=Edit³Comment: '+copy(EntrBuf3Text, 1, 35), (
  ScreenColsValue - 15))+'³ '+PadRight(Arg+
  '.KBD', 12)+' ');
  PutCellAttr(21, 25, InfoFlag9Value);
  MainFlag18Value := ConfFlag35Value;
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
  ColourRect(1, 1, 80, 1, ConfFlag33Value);
  ColourRect(1, 2, 1, 4, ConfFlag33Value);
  ColourRect(1, 14, 80, 14, ConfFlag33Value);
  ColourRect(1, 5, 21, 5, ConfFlag33Value);
  ColourRect(22, 2, 22, 24, ConfFlag33Value);
  MainFlag18Value := ConfFlag36Value;
  for ConfNum7Index := 1 to 6 do
    WriteAt(11, (ConfNum7Index + 6), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[ConfNum7Index].f)^));
  for ConfNum7Index := 7 to 16 do
    WriteAt(11, (ConfNum7Index + 8), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[ConfNum7Index].f)^));
  for ConfNum7Index := 17 to 28 do
    WriteAt(33, (ConfNum7Index - 15), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[ConfNum7Index].f)^));
  for ConfNum7Index := 29 to 38 do
    WriteAt(33, (ConfNum7Index - 14), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[ConfNum7Index].f)^));
  for ConfNum7Index := 39 to 50 do
    WriteAt(54, (ConfNum7Index - 37), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[ConfNum7Index].f)^));
  for ConfNum7Index := 51 to 60 do
    WriteAt(54, (ConfNum7Index - 36), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[ConfNum7Index].f)^));
  for ConfNum7Index := 61 to 64 do
    WriteAt(71, (ConfNum7Index - 46), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[ConfNum7Index].f)^));
  WriteAt(71, 20, EntryEdCreateFileKeyboard(EntrBuf2Text));
  WriteAt(71, 21, EntryEdCreateFileKeyboard(EntrFlag3Text));
  WriteAt(71, 23, EntryEdCreateFileKeyboard(DialBuf33Text));
  for ConfNum7Index := 1 to 12 do
    WriteAt(71, (ConfNum7Index + 1), EntryEdCreateFileKeyboard(PString(@InfoBuf4Buffer[ConfNum7Index].f)^));
  Val2 := 1;
  Val3 := 1;
  SetHelpTopic('EMULATIO.HLP', '^hEdit keyboard^n');                    { Select help for this screen. }
  repeat
    HelpBuf4Ptr := @ShowContextHelp;
    ConfFlag2Value := 1;
    ConfNum2Index := 331;
    ConfNum3Index := 333;
    UINum10Index := 67;
    ConfFlagValue := 0;
    case Val2 of
      1:
      begin
        ConfFlagValue := 0;
        for ConfNum7Index := 1 to 5 do
          ConfFlag8Buffer[ConfNum7Index] := 0;
        ConfFlag18Value := 0;
        EntrFlagValue := 0;
        LastKeyIndex := PickItem(2, 23, Val3, ConfFlag39Value, 1, 8, 0);
        if (LastKeyIndex=13) then
        begin
          Arg2 := 1;
          case Val3 of
            6..11:
            begin
              ConfNum8Index := ShowTermUtil2(DialBuf4Buffer[(Val3 - 5)].f, ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(11, (Val3 + 1), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[(Val3 - 5)].f)^));
            end;
            14..23:
            begin
              ConfNum8Index := ShowTermUtil2(DialBuf4Buffer[(Val3 - 7)].f, ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(11, (Val3 + 1), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[(Val3 - 7)].f)^));
            end;
          end;
        end;
      end;
      2:
      begin
        EntrFlagValue := 0;
        LastKeyIndex := PickItem(2, 23, Val3, ConfFlag39Value, 24, 31, 0);
        if (LastKeyIndex=13) then
        begin
          Arg2 := 1;
          case Val3 of
            1..12:
            begin
              ConfNum8Index := ShowTermUtil2(DialBuf4Buffer[(Val3 + 16)].f, ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(33, (Val3 + 1), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[(Val3 + 16)].f)^));
            end;
            14..23:
            begin
              ConfNum8Index := ShowTermUtil2(DialBuf4Buffer[(Val3 + 15)].f, ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(33, (Val3 + 1), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[(Val3 + 15)].f)^));
            end;
          end;
        end;
      end;
      3:
      begin
        EntrFlagValue := 0;
        LastKeyIndex := PickItem(2, 23, Val3, ConfFlag39Value, 44, 52, 0);
        if (LastKeyIndex=13) then
        begin
          Arg2 := 1;
          case Val3 of
            1..12:
            begin
              ConfNum8Index := ShowTermUtil2(DialBuf4Buffer[(Val3 + 38)].f, ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(54, (Val3 + 1), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[(Val3 + 38)].f)^));
            end;
            14..23:
            begin
              ConfNum8Index := ShowTermUtil2(DialBuf4Buffer[(Val3 + 37)].f, ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(54, (Val3 + 1), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[(Val3 + 37)].f)^));
            end;
          end;
        end;
      end;
      4:
      begin
        EntrFlagValue := 0;
        EntrFlag2Value := 0;
        EntrBufValue := 0;
        LastKeyIndex := PickItem(2, 22, Val3, ConfFlag39Value, 65, 69, 0);
        if (LastKeyIndex=13) then
        begin
          Arg2 := 1;
          case Val3 of
            1..12:
            begin
              ConfNum8Index := ShowTermUtil2(InfoBuf4Buffer[Val3].f, ' Alt-A = ASCII ', 40, AllCharsView);
              WriteAt(71, (Val3 + 1), EntryEdCreateFileKeyboard(PString(@InfoBuf4Buffer[Val3].f)^));
            end;
            14..17:
            begin
              ConfNum8Index := ShowTermUtil2(DialBuf4Buffer[(Val3 + 47)].f, ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(71, (Val3 + 1), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[(Val3 + 47)].f)^));
            end;
            19..20:
            begin
              ConfNum8Index := ShowTermUtil2(DialBuf4Buffer[(Val3 + 46)].f, ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(71, (Val3 + 1), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[(Val3 + 46)].f)^));
            end;
            22:
            begin
              ConfNum8Index := ShowTermUtil2(DialBuf4Buffer[(Val3 + 45)].f, ' Alt-A = ASCII ', 20, AllCharsView);
              WriteAt(71, (Val3 + 1), EntryEdCreateFileKeyboard(PString(@DialBuf4Buffer[(Val3 + 45)].f)^));
            end;
          end;
        end;
      end;
    end;
    if (GetWinPick10(LastKeyIndex)=67) then
    begin
      Arg2 := 1;
      RunWinPick4(30, 25, MainFlag9Value, InfoFlag9Value, 35, EntrBuf3View, AllCharsView);
    end
    else
    begin
      if (LastKeyIndex=331) then
      begin
        dec(Val2);
        if (Val2=0) then
          Val2 := 4;
      end
      else
      begin
        if (LastKeyIndex=333) then
        begin
          inc(Val2);
          if (Val2=5) then
            Val2 := 1;
        end;
      end;
    end;
  until (LastKeyIndex=27);
  if ((Arg2<>0) and (ConfirmChoice('Save changes ?', 0, 1)<>0)) then
  begin
    rewrite(InfoBuf7View, 2000);
    write(InfoBuf7View2, DialBuf5Value);
    close(InfoBuf7View);
    if (ioresult<>0) then
      ShowErrorMessage('Could not write file', 1);
  end;
  CloseWindow;
  CloseWindow;
end;
end.
