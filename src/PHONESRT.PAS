{ Phonebook sort. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit PhoneSrt;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure ShowPhoneSrtMenu;
implementation
uses Dialer, TermHelp, Dialogs, TermUtil, WinPick, Windows, StrUtil;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (Filler: array[1..2] of byte; Temp: TStr30);
    1: (Filler2: array[1..2] of byte; Val: byte);
    2: (Filler3: array[1..2] of byte; Temp2: string);
    3: (Filler4: array[1..33] of byte; Temp3: TStr24);
    4: (Filler5: array[1..33] of byte; Val2: byte);
    5: (Filler6: array[1..33] of byte; Temp4: string);
    6: (Filler7: array[1..59] of byte; Total: longint);
    7: (Filler8: array[1..78] of byte; Temp5: TStr24);
    8: (Filler9: array[1..78] of byte; Val3: byte);
    9: (Filler10: array[1..78] of byte; Temp6: string);
    10: (Filler11: array[1..107] of byte; Val4: byte);
    11: (Filler12: array[1..108] of byte; Temp7: TStr40);
    12: (Filler13: array[1..108] of byte; Val5: byte);
    13: (Filler14: array[1..108] of byte; Temp8: string);
    14: (Filler15: array[1..149] of byte; Temp9: TStr40);
    15: (Filler16: array[1..149] of byte; Val6: byte);
    16: (Filler17: array[1..149] of byte; Temp10: string);
    17: (Filler18: array[1..222] of byte; Val7: byte);
    18: (Filler19: array[1..223] of byte; Num7: word);
    19: (Filler20: array[1..227] of byte; Num8: word) end;
  PDataView=^TDataView;
var
  PhonBuf9Buffer2: array[0..16379] of longint absolute PhonBuf9;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  PhonNum8Value: byte absolute PhonNum8;
  PhonBuf8Value: byte absolute PhonBuf8;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoFlag166Value: byte absolute InfoFlag166;
  MainFlag18Value: byte absolute MainFlag18;
  LastKeyIndex: integer absolute LastKey;
  PhonNum6Index: integer absolute PhonNum6;
  PhonNum8Index: integer absolute PhonNum8;
  PhonBuf8Index: integer absolute PhonBuf8;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  ConfNum7Word: word absolute ConfNum7;
  FidoNum7Word: word absolute FidoNum7;
{$F+}
procedure RunPhoneSrt(Arg: integer; Arg2: integer); forward;
{ Run phone srt. }
procedure RunPhoneSrt(Arg: integer; Arg2: integer);
var Idx: integer;
  Idx2: integer;
  Idx3: integer;
  Idx4: integer;
  Total2: longint;
  Num9: word absolute Arg2;
  Num10: word absolute Arg;
  { Fold the text to upper case. }
  procedure UpperPhoneSrt;
  begin
    Total2 := PhonBuf9Buffer2[((Idx3 + Arg) - 1)];
    PhonBuf9Buffer2[((Idx3 + Arg) - 1)] := PhonBuf9Buffer2[((Idx4 + Arg) - 1)];
    PhonBuf9Buffer2[((Idx4 + Arg) - 1)] := Total2;
    Idx3 := (Idx3 - Idx);
  end;
begin
  FidoNum7Word := 65535;
  for ConfNum7Word := Num10 to Num9 do
  begin
    case InfoFlag166Value of
      2:
      begin
        if (PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val=0) then
          PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp := #255;
      end;
      4:
      begin
        if (PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val2=0) then
          PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp3 := #255;
      end;
      8:
      begin
        if (PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val5=0) then
          PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp7 := #255;
      end;
      9:
      begin
        if (PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val6=0) then
          PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp9 := #255;
      end;
      10:
      begin
        if (PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val3=0) then
          PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp5 := #255;
      end;
    end;
  end;
  Idx := ((Arg2 - Arg) div 2);
  Arg2 := ((Arg2 - Arg) + 1);
  while (Idx>0) do
  begin
    for Idx2 := (Idx + 1) to Arg2 do
    begin
      Idx3 := (Idx2 - Idx);
      while (Idx3>0) do
      begin
        Idx4 := (Idx3 + Idx);
        case InfoFlag166Value of
          2:
          begin
            if (UpperString(PDataView(PhonBuf9Buffer[((Idx3 + Arg) - 1)])^.Temp2)<=UpperString(PDataView(PhonBuf9Buffer[((
  Idx4 + Arg) - 1)])^.Temp2)) then
              Idx3 := 0
            else
              UpperPhoneSrt;
          end;
          3:
          begin
            if (UpperString(PDataView(PhonBuf9Buffer[((Idx3 + Arg) - 1)])^.Temp2)>=UpperString(PDataView(PhonBuf9Buffer[((
  Idx4 + Arg) - 1)])^.Temp2)) then
              Idx3 := 0
            else
              UpperPhoneSrt;
          end;
          4:
          begin
            if (UpperString(PDataView(PhonBuf9Buffer[((Idx3 + Arg) - 1)])^.Temp4)<=UpperString(PDataView(PhonBuf9Buffer[((
  Idx4 + Arg) - 1)])^.Temp4)) then
              Idx3 := 0
            else
              UpperPhoneSrt;
          end;
          5:
          begin
            if (UpperString(PDataView(PhonBuf9Buffer[((Idx3 + Arg) - 1)])^.Temp4)>=UpperString(PDataView(PhonBuf9Buffer[((
  Idx4 + Arg) - 1)])^.Temp4)) then
              Idx3 := 0
            else
              UpperPhoneSrt;
          end;
          6:
          begin
            if (PDataView(PhonBuf9Buffer[((Idx3 + Arg) - 1)])^.Num8>=PDataView(PhonBuf9Buffer[((Idx4 + Arg) - 1)])^.Num8)
  then
              Idx3 := 0
            else
              UpperPhoneSrt;
          end;
          7:
          begin
            if (PDataView(PhonBuf9Buffer[((Idx3 + Arg) - 1)])^.Num7>=PDataView(PhonBuf9Buffer[((Idx4 + Arg) - 1)])^.Num7)
  then
              Idx3 := 0
            else
              UpperPhoneSrt;
          end;
          8:
          begin
            if (UpperString(PDataView(PhonBuf9Buffer[((Idx3 + Arg) - 1)])^.Temp8)<=UpperString(PDataView(PhonBuf9Buffer[((
  Idx4 + Arg) - 1)])^.Temp8)) then
              Idx3 := 0
            else
              UpperPhoneSrt;
          end;
          9:
          begin
            if (UpperString(PDataView(PhonBuf9Buffer[((Idx3 + Arg) - 1)])^.Temp10)<=UpperString(PDataView(PhonBuf9Buffer[(
  (Idx4 + Arg) - 1)])^.Temp10)) then
              Idx3 := 0
            else
              UpperPhoneSrt;
          end;
          10:
          begin
            if (UpperString(PDataView(PhonBuf9Buffer[((Idx3 + Arg) - 1)])^.Temp6)<=UpperString(PDataView(PhonBuf9Buffer[((
  Idx4 + Arg) - 1)])^.Temp6)) then
              Idx3 := 0
            else
              UpperPhoneSrt;
          end;
          11:
          begin
            if (PDataView(PhonBuf9Buffer[((Idx3 + Arg) - 1)])^.Val7<=PDataView(PhonBuf9Buffer[((Idx4 + Arg) - 1)])^.Val7)
  then
              Idx3 := 0
            else
              UpperPhoneSrt;
          end;
          12:
          begin
            if (PDataView(PhonBuf9Buffer[((Idx3 + Arg) - 1)])^.Val4<=PDataView(PhonBuf9Buffer[((Idx4 + Arg) - 1)])^.Val4)
  then
              Idx3 := 0
            else
              UpperPhoneSrt;
          end;
          13:
          begin
            if (PDataView(PhonBuf9Buffer[((Idx3 + Arg) - 1)])^.Total>=PDataView(PhonBuf9Buffer[((Idx4 + Arg) -
  1)])^.Total) then
              Idx3 := 0
            else
              UpperPhoneSrt;
          end;
        end;
      end;
    end;
    Idx := (Idx div 2);
  end;
  for ConfNum7Word := Num10 to Num9 do
  begin
    case InfoFlag166Value of
      2:
      begin
        if (PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp2=#255) then
          PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val := 0;
      end;
      4:
      begin
        if (PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp4=#255) then
          PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val2 := 0;
      end;
      8:
      begin
        if (PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp8=#255) then
          PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val5 := 0;
      end;
      9:
      begin
        if (PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp10=#255) then
          PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val6 := 0;
      end;
      10:
      begin
        if (PDataView(PhonBuf9Buffer[ConfNum7Index])^.Temp6=#255) then
          PDataView(PhonBuf9Buffer[ConfNum7Index])^.Val3 := 0;
      end;
    end;
  end;
end;
{ Window for Sort menu. }
procedure ShowPhoneSrtMenu;
begin
  OpenWindow(50, 2, 78, 16, ConfFlag33Value, ConfFlag35Value, 3, 2, ConfFlag34Value, ' Sort menu ');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Set Range (    -    )');
  WriteAt(2, 2, 'Names ascending');
  WriteAt(2, 3, 'Names descending');
  WriteAt(2, 4, 'Numbers ascending');
  WriteAt(2, 5, 'Numbers descending');
  WriteAt(2, 6, 'Most connects');
  WriteAt(2, 7, 'Last called');
  WriteAt(2, 8, 'Comment 1');
  WriteAt(2, 9, 'Comment 2');
  WriteAt(2, 10, 'Password');
  WriteAt(2, 11, 'Color');
  WriteAt(2, 12, 'Name to use');
  WriteAt(2, 13, 'Baudrate');
  MainFlag18Value := ConfFlag36Value;
  WriteAt(13, 1, NumberField(PhonNum8Index, 4));
  WriteAt(18, 1, LongStr(PhonBuf8Index));
  SetHelpTopic('PHONEBOO.HLP', '^bS^n');
  repeat
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(1, 13, InfoFlag166Value, ConfFlag39Value, 1, 0, 0);
    if (LastKeyIndex<>27) then
    begin
      if (InfoFlag166Value=1) then
      begin
        MainFlag18Value := ConfFlag36Value;
        ConfNum8Index := DrawWinPick5(13, 1, ConfFlag36Value, ConfFlag38Value, 4, 500, PhonNum8Value);
        if (ConfNum8Index<>27) then
          ConfNum8Index := DrawWinPick5(18, 1, ConfFlag36Value, ConfFlag38Value, 4, 500, PhonBuf8Value);
        if (PhonBuf8Index>PhonNum6Index) then
          PhonBuf8Index := PhonNum6Index;
        if (PhonNum8Index>PhonBuf8Index) then
          PhonNum8Index := PhonBuf8Index;
        MainFlag18Value := ConfFlag36Value;
        WriteAt(13, 1, NumberField(PhonNum8Index, 4));
        WriteAt(18, 1, PadRight(LongStr(PhonBuf8Index), 4));
        LastKeyIndex := 0;
      end
      else
      begin
        if (ConfirmChoice('Are you sure you want to sort ?', 0, 0)<>0) then
        begin
          ShowTermUtil('Sorting');
          RunPhoneSrt(PhonNum8Index, PhonBuf8Index);
          CloseWindow;
          LastKeyIndex := 27;
        end;
      end;
    end;
  until (LastKeyIndex=27);
  CloseWindow;
  LastKeyIndex := 0;
end;
end.
