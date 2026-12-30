{ Sort options. }
{$G+,A+}
unit SortMenu;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, Dialogs, TermKeys, DosUti26, ColoSele, StriMess, StriHelp;
type
  TItems = array[0..16249] of Longint;
  TFields = record x: array[1..2] of Byte; v: Byte end;
  TItems2 = array[0..16249] of Pointer;
  PFields = ^TFields;
  TFields2 = record x: array[1..2] of Byte; v: TStr30 end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..33] of Byte; v: Byte end;
  PFields3 = ^TFields3;
  TFields4 = record x: array[1..33] of Byte; v: TStr24 end;
  PFields4 = ^TFields4;
  TFields5 = record x: array[1..108] of Byte; v: Byte end;
  PFields5 = ^TFields5;
  TFields6 = record x: array[1..108] of Byte; v: TStr40 end;
  PFields6 = ^TFields6;
  TFields7 = record x: array[1..149] of Byte; v: Byte end;
  PFields7 = ^TFields7;
  TFields8 = record x: array[1..149] of Byte; v: TStr40 end;
  PFields8 = ^TFields8;
  TFields9 = record x: array[1..78] of Byte; v: Byte end;
  PFields9 = ^TFields9;
  TFields10 = record x: array[1..78] of Byte; v: TStr24 end;
  PFields10 = ^TFields10;
  TFields11 = record x: array[1..2] of Byte; v: String end;
  PFields11 = ^TFields11;
  TFields12 = record x: array[1..33] of Byte; v: String end;
  PFields12 = ^TFields12;
  TFields13 = record x: array[1..227] of Byte; v: Word end;
  PFields13 = ^TFields13;
  TFields14 = record x: array[1..223] of Byte; v: Word end;
  PFields14 = ^TFields14;
  TFields15 = record x: array[1..108] of Byte; v: String end;
  PFields15 = ^TFields15;
  TFields16 = record x: array[1..149] of Byte; v: String end;
  PFields16 = ^TFields16;
  TFields17 = record x: array[1..78] of Byte; v: String end;
  PFields17 = ^TFields17;
  TFields18 = record x: array[1..222] of Byte; v: Byte end;
  PFields18 = ^TFields18;
  TFields19 = record x: array[1..107] of Byte; v: Byte end;
  PFields19 = ^TFields19;
  TFields20 = record x: array[1..59] of Byte; v: Longint end;
  PFields20 = ^TFields20;
var
  WritArea95Index: Integer absolute WritArea95;
  WritArea96Index: Integer absolute WritArea96;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  WritArea95Value: Byte absolute WritArea95;
  WritArea96Value: Byte absolute WritArea96;
  LogCArea3Index: Integer absolute LogCArea3;
  WritArea96Word: Word absolute WritArea96;
  PbFiArea8View2: TItems absolute PbFiArea8;
  PbFiArea8View: TItems2 absolute PbFiArea8;
procedure SortMenuUpdateSortMenu(Arg: Word; Arg2: Word);
procedure SortMenuUpdateSort;
implementation

{$F+}
procedure SortMenuUpdateSortMenu(Arg: Word; Arg2: Word);
var
  Num: Word;
  Idx: Integer;
  Num2: Word;
  Num3: Word;
  Total: Longint;
  Idx2: Integer absolute Num;
  Num4: Word absolute Idx;
  Idx3: Integer absolute Num2;
  Idx4: Integer absolute Arg2;
  Idx5: Integer absolute Arg;
  {$F+}
  procedure UpdateSortMenu;
  begin
    Total := PbFiArea8View2[Num2 + Arg - 1];
    PbFiArea8View2[Num2 + Arg - 1] := PbFiArea8View2[Num3 + Arg - 1];
    PbFiArea8View2[Num3 + Arg - 1] := Total;
    Num2 := Num2 - Num;
  end;

begin
  SendArea := 65535;
  for WritArea38 := Arg to Arg2 do
  begin
    case SortArea of
      2:
        begin
          if PFields(PbFiArea8View[WritArea38])^.v = 0 then
          begin
            PFields2(PbFiArea8View[WritArea38])^.v := #255;
          end;
        end;
      4:
        begin
          if PFields3(PbFiArea8View[WritArea38])^.v = 0 then
          begin
            PFields4(PbFiArea8View[WritArea38])^.v := #255;
          end;
        end;
      8:
        begin
          if PFields5(PbFiArea8View[WritArea38])^.v = 0 then
          begin
            PFields6(PbFiArea8View[WritArea38])^.v := #255;
          end;
        end;
      9:
        begin
          if PFields7(PbFiArea8View[WritArea38])^.v = 0 then
          begin
            PFields8(PbFiArea8View[WritArea38])^.v := #255;
          end;
        end;
      10:
        begin
          if PFields9(PbFiArea8View[WritArea38])^.v = 0 then
          begin
            PFields10(PbFiArea8View[WritArea38])^.v := #255;
          end;
        end;
    end;
  end;
  Num := (Idx4 - Idx5) div 2;
  Arg2 := Arg2 - Arg + 1;
  while Idx2 > 0 do
  begin
    for Idx := Idx2 + 1 to Idx4 do
    begin
      Num2 := Num4 - Num;
      while Idx3 > 0 do
      begin
        Num3 := Num2 + Num;
        case SortArea of
          2:
            begin
              if StriHelpGetStriHelp12(PFields11(PbFiArea8View[Num2 + Arg - 1])^.v)<=StriHelpGetStriHelp12(PFields11(
PbFiArea8View[Num3 + Arg - 1])^.v) then
              begin
                Num2 := 0;
              end
              else
              begin
                UpdateSortMenu;
              end;
            end;
          3:
            begin
              if StriHelpGetStriHelp12(PFields11(PbFiArea8View[Num2 + Arg - 1])^.v)>=StriHelpGetStriHelp12(PFields11(
PbFiArea8View[Num3 + Arg - 1])^.v) then
              begin
                Num2 := 0;
              end
              else
              begin
                UpdateSortMenu;
              end;
            end;
          4:
            begin
              if StriHelpGetStriHelp12(PFields12(PbFiArea8View[Num2 + Arg - 1])^.v)<=StriHelpGetStriHelp12(PFields12(
PbFiArea8View[Num3 + Arg - 1])^.v) then
              begin
                Num2 := 0;
              end
              else
              begin
                UpdateSortMenu;
              end;
            end;
          5:
            begin
              if StriHelpGetStriHelp12(PFields12(PbFiArea8View[Num2 + Arg - 1])^.v)>=StriHelpGetStriHelp12(PFields12(
PbFiArea8View[Num3 + Arg - 1])^.v) then
              begin
                Num2 := 0;
              end
              else
              begin
                UpdateSortMenu;
              end;
            end;
          6:
            begin
              if PFields13(PbFiArea8View[Num2 + Arg - 1])^.v >= PFields13(PbFiArea8View[Num3 +
Arg - 1])^.v then
              begin
                Num2 := 0;
              end
              else
              begin
                UpdateSortMenu;
              end;
            end;
          7:
            begin
              if PFields14(PbFiArea8View[Num2 + Arg - 1])^.v >= PFields14(PbFiArea8View[Num3 +
Arg - 1])^.v then
              begin
                Num2 := 0;
              end
              else
              begin
                UpdateSortMenu;
              end;
            end;
          8:
            begin
              if StriHelpGetStriHelp12(PFields15(PbFiArea8View[Num2 + Arg - 1])^.v)<=StriHelpGetStriHelp12(PFields15(
PbFiArea8View[Num3 + Arg - 1])^.v) then
              begin
                Num2 := 0;
              end
              else
              begin
                UpdateSortMenu;
              end;
            end;
          9:
            begin
              if StriHelpGetStriHelp12(PFields16(PbFiArea8View[Num2 + Arg - 1])^.v)<=StriHelpGetStriHelp12(PFields16(
PbFiArea8View[Num3 + Arg - 1])^.v) then
              begin
                Num2 := 0;
              end
              else
              begin
                UpdateSortMenu;
              end;
            end;
          10:
            begin
              if StriHelpGetStriHelp12(PFields17(PbFiArea8View[Num2 + Arg - 1])^.v)<=StriHelpGetStriHelp12(PFields17(
PbFiArea8View[Num3 + Arg - 1])^.v) then
              begin
                Num2 := 0;
              end
              else
              begin
                UpdateSortMenu;
              end;
            end;
          11:
            begin
              if PFields18(PbFiArea8View[Num2 + Arg - 1])^.v <= PFields18(PbFiArea8View[Num3 +
Arg - 1])^.v then
              begin
                Num2 := 0;
              end
              else
              begin
                UpdateSortMenu;
              end;
            end;
          12:
            begin
              if PFields19(PbFiArea8View[Num2 + Arg - 1])^.v <= PFields19(PbFiArea8View[Num3 +
Arg - 1])^.v then
              begin
                Num2 := 0;
              end
              else
              begin
                UpdateSortMenu;
              end;
            end;
          13:
            begin
              if PFields20(PbFiArea8View[Num2 + Arg - 1])^.v>=PFields20(PbFiArea8View[Num3
+ Arg - 1])^.v then
              begin
                Num2 := 0;
              end
              else
              begin
                UpdateSortMenu;
              end;
            end;
        end;
      end;
    end;
    Num := Idx2 div 2;
  end;
  for WritArea38 := Arg to Arg2 do
  begin
    case SortArea of
      2:
        begin
          if PFields11(PbFiArea8View[WritArea38])^.v=#255 then
          begin
            PFields(PbFiArea8View[WritArea38])^.v := 0;
          end;
        end;
      4:
        begin
          if PFields12(PbFiArea8View[WritArea38])^.v=#255 then
          begin
            PFields3(PbFiArea8View[WritArea38])^.v := 0;
          end;
        end;
      8:
        begin
          if PFields15(PbFiArea8View[WritArea38])^.v=#255 then
          begin
            PFields5(PbFiArea8View[WritArea38])^.v := 0;
          end;
        end;
      9:
        begin
          if PFields16(PbFiArea8View[WritArea38])^.v=#255 then
          begin
            PFields7(PbFiArea8View[WritArea38])^.v := 0;
          end;
        end;
      10:
        begin
          if PFields17(PbFiArea8View[WritArea38])^.v=#255 then
          begin
            PFields9(PbFiArea8View[WritArea38])^.v := 0;
          end;
        end;
    end;
  end;
end;

{$F+}
procedure SortMenuUpdateSort;
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(50, 2, 78, 16, CostArea20, CostArea21, 3, 2, HostArea15, ' Sort menu ');
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Set Range (    -    )');
  ColoSeleUpdateColoSele14(2, 2, 'Names ascending');
  ColoSeleUpdateColoSele14(2, 3, 'Names descending');
  ColoSeleUpdateColoSele14(2, 4, 'Numbers ascending');
  ColoSeleUpdateColoSele14(2, 5, 'Numbers descending');
  ColoSeleUpdateColoSele14(2, 6, 'Most connects');
  ColoSeleUpdateColoSele14(2, 7, 'Last called');
  ColoSeleUpdateColoSele14(2, 8, 'Comment 1');
  ColoSeleUpdateColoSele14(2, 9, 'Comment 2');
  ColoSeleUpdateColoSele14(2, 10, 'Password');
  ColoSeleUpdateColoSele14(2, 11, 'Color');
  ColoSeleUpdateColoSele14(2, 12, 'Name to use');
  ColoSeleUpdateColoSele14(2, 13, 'Baudrate');
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(13, 1, StriMessGetStriMess(WritArea95Index, 4));
  ColoSeleUpdateColoSele14(18, 1, StriMessGetStriMess2(WritArea96Index));
  DosUti26UpdateDosUti2611('PHONEBOO.HLP', '^hS^n');
  repeat
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 13, SortArea, CostArea23, 1, 0, 0);
    if LastKey <> 27 then
    begin
      if SortArea = 1 then
      begin
        CostArea99 := CostArea22;
        SetuArea9 := DosUti26GetDosUti2615(13, 1, CostArea22, SetuArea17, 4, 500, WritArea95Value);
        if SetuArea9 <> 27 then
        begin
          SetuArea9 := DosUti26GetDosUti2615(18, 1, CostArea22, SetuArea17, 4, 500, WritArea96Value);
        end;
        if WritArea96Index > LogCArea3Index then
        begin
          WritArea96Word := LogCArea3;
        end;
        if WritArea95Index > WritArea96Index then
        begin
          WritArea95 := WritArea96Word;
        end;
        CostArea99 := CostArea22;
        ColoSeleUpdateColoSele14(13, 1, StriMessGetStriMess(WritArea95Index, 4));
        ColoSeleUpdateColoSele14(18, 1, StriMessClearStriMess(StriMessGetStriMess2(WritArea96Index), 4));
        LastKey := 0;                                                 { Check the keyboard input. }
      end
      else if DialogsGetDialogs11('Are you sure you want to sort ?', 0, 0) <> 0 then
      begin
        TermKeysUpdateTermKeys7('Sorting');
        SortMenuUpdateSortMenu(WritArea95, WritArea96Word);
        ColoSeleUpdateColoSele28;
        LastKey := 27;
      end;
    end;
  until LastKey = 27;                                                 { Check the keyboard input. }
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  LastKey := 0;
end;

end.
