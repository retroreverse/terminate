{ Phonebook sort. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit PhoneSrt;
interface
uses TTypes;
procedure ShowPhoneSrtMenu;
procedure RunPhoneSrt(Arg: integer; Arg2: integer);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, Dialogs, TermUtil, WinPick, Windows, StrUtil;
type
  TBlock95=record case byte of 0: (p: array[0..148] of byte; v: byte) end; PField=^TBlock95;
var
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  HelpBufPtr: pointer absolute HelpBuf;
  PhonPosn3Value: byte absolute PhonPosn3;
  PhonPosn4Value: byte absolute PhonPosn4;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
{ Run phone srt. }
procedure RunPhoneSrt(Arg: integer; Arg2: integer);
var
  Buf190: array[1..2] of byte;
  Idx: integer absolute Buf190;
  Buf191: array[1..2] of byte;
  Idx2: integer absolute Buf191;
  Buf192: array[1..2] of byte;
  Idx3: integer absolute Buf192;
  Buf193: array[1..2] of byte;
  Num6: word absolute Buf193;
  Buf194: array[1..4] of byte;
  Total8: longint absolute Buf194;
  { Fold the text to upper case. }
  procedure UpperPhoneSrt;
  begin
    Total8 := DialTotalBuffer[(Idx3 + Arg) - 1];
    DialTotalBuffer[(Idx3 + Arg) - 1] := DialTotalBuffer[(Num6 + word(Arg)) - 1];
    DialTotalBuffer[(Num6 + word(Arg)) - 1] := Total8;
    Idx3 := Idx3 - Idx;
  end;
begin
  KeysPosn := -1;
  for FileNum19 := Arg to Arg2 do begin
    case PhonFlag39 of
      2: begin
        if (POctetAt2(DialTotalBuffer[FileNum19])^.v)=0 then begin
          PText30At2(DialTotalBuffer[FileNum19])^.v := #255;
        end;
      end;
      4: begin
        if (POctetAt33(DialTotalBuffer[FileNum19])^.v)=0 then begin
          PText24At33(DialTotalBuffer[FileNum19])^.v := #255;
        end;
      end;
      8: begin
        if (POctetAt108(DialTotalBuffer[FileNum19])^.v)=0 then begin
          PText40At108(DialTotalBuffer[FileNum19])^.v := #255;
        end;
      end;
      9: begin
        if (PField(DialTotalBuffer[FileNum19])^.v)=0 then begin
          PText40At149(DialTotalBuffer[FileNum19])^.v := #255;
        end;
      end;
      10: begin
        if (POctetAt78(DialTotalBuffer[FileNum19])^.v)=0 then begin
          PText24At78(DialTotalBuffer[FileNum19])^.v := #255;
        end;
      end;
    end;
  end;
  Idx := (Arg2 - Arg) div 2;
  Arg2 := (Arg2 - Arg) + 1;
  while Idx>0 do begin
    for Idx2 := Idx + 1 to Arg2 do begin
      Idx3 := Idx2 - Idx;
      while Idx3>0 do begin
        Num6 := Idx3 + Idx;
        case PhonFlag39 of
          2: begin
            if UpperString(PText255At2(DialTotalBuffer[(Idx3 + Arg) - 1])^.v)<=UpperString(PText255At2(DialTotalBuffer[(
  Num6 + word(
Arg)) - 1])^.v) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          3: begin
            if UpperString(PText255At2(DialTotalBuffer[(Idx3 + Arg) - 1])^.v)>=UpperString(PText255At2(DialTotalBuffer[(
  Num6 + word(
Arg)) - 1])^.v) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          4: begin
            if UpperString(PText255At33(DialTotalBuffer[(Idx3 + Arg) - 1])^.v)<=UpperString(PText255At33(DialTotalBuffer[(
  Num6 + word(
Arg)) - 1])^.v) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          5: begin
            if UpperString(PText255At33(DialTotalBuffer[(Idx3 + Arg) - 1])^.v)>=UpperString(PText255At33(DialTotalBuffer[(
  Num6 + word(
Arg)) - 1])^.v) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          6: begin
            if (PWordAt227(DialTotalBuffer[(Idx3 + Arg) - 1])^.v)>=(PWordAt227(DialTotalBuffer[(Num6 + word(Arg)) -
  1])^.v) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          7: begin
            if (PWordAt223(DialTotalBuffer[(Idx3 + Arg) - 1])^.v)>=(PWordAt223(DialTotalBuffer[(Num6 + word(Arg)) -
  1])^.v) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          8: begin
            if UpperString(PText255At108(DialTotalBuffer[(Idx3 + Arg) - 1])^.v)<=UpperString(PText255At108(
  DialTotalBuffer[(Num6 + word(
Arg)) - 1])^.v) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          9: begin
            if UpperString(PText255At149(DialTotalBuffer[(Idx3 + Arg) - 1])^.v)<=UpperString(PText255At149(
  DialTotalBuffer[(Num6 + word(
Arg)) - 1])^.v) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          10: begin
            if UpperString(PText255At78(DialTotalBuffer[(Idx3 + Arg) - 1])^.v)<=UpperString(PText255At78(DialTotalBuffer[(
  Num6 + word(
Arg)) - 1])^.v) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          11: begin
            if (POctetAt222(DialTotalBuffer[(Idx3 + Arg) - 1])^.v)<=(POctetAt222(DialTotalBuffer[(Num6 + word(Arg)) -
  1])^.v) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          12: begin
            if (POctetAt107(DialTotalBuffer[(Idx3 + Arg) - 1])^.v)<=(POctetAt107(DialTotalBuffer[(Num6 + word(Arg)) -
  1])^.v) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          13: begin
            if (PLongAt59(DialTotalBuffer[(Idx3 + Arg) - 1])^.v)>=(PLongAt59(DialTotalBuffer[(Num6 + word(Arg)) - 1])^.v)
  then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
        end;
      end;
    end;
    Idx := Idx div 2;
  end;
  for FileNum19 := Arg to Arg2 do begin
    case PhonFlag39 of
      2: begin
        if PText255At2(DialTotalBuffer[FileNum19])^.v=#255 then begin
          POctetAt2(DialTotalBuffer[FileNum19])^.v := 0;
        end;
      end;
      4: begin
        if PText255At33(DialTotalBuffer[FileNum19])^.v=#255 then begin
          POctetAt33(DialTotalBuffer[FileNum19])^.v := 0;
        end;
      end;
      8: begin
        if PText255At108(DialTotalBuffer[FileNum19])^.v=#255 then begin
          POctetAt108(DialTotalBuffer[FileNum19])^.v := 0;
        end;
      end;
      9: begin
        if PText255At149(DialTotalBuffer[FileNum19])^.v=#255 then begin
          PField(DialTotalBuffer[FileNum19])^.v := 0;
        end;
      end;
      10: begin
        if PText255At78(DialTotalBuffer[FileNum19])^.v=#255 then begin
          POctetAt78(DialTotalBuffer[FileNum19])^.v := 0;
        end;
      end;
    end;
  end;
end;
{ Window for Sort menu. }
procedure ShowPhoneSrtMenu;
begin
  OpenWindow(50, 2, 78, 16, SetuFlag31, SetuFlag33, 3, 2, SetuFlag32, ' Sort menu ');
  UserFlag51 := SetuFlag33;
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
  UserFlag51 := SetuFlag34;
  WriteAt(13, 1, NumberField(PhonPosn3, 4));
  WriteAt(18, 1, LongStr(PhonPosn4));
  SetHelpTopic('PHONEBOO.HLP', '^hS^n');
  repeat
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 13, PhonFlag39, SetuFlag36, 1, 0, 0);
    if LastKey<>27 then begin
      if PhonFlag39=1 then begin
        UserFlag51 := SetuFlag34;
        SetuNum5 := DrawWinPick5(13, 1, SetuFlag34, SetuFlag35, 4, 500, PhonPosn3Value);
        if SetuNum5<>27 then begin
          SetuNum5 := DrawWinPick5(18, 1, SetuFlag34, SetuFlag35, 4, 500, PhonPosn4Value);
        end;
        if PhonPosn4>PhonPosn then begin
          PhonPosn4 := PhonPosn;
        end;
        if PhonPosn3>PhonPosn4 then begin
          PhonPosn3 := PhonPosn4;
        end;
        UserFlag51 := SetuFlag34;
        WriteAt(13, 1, NumberField(PhonPosn3, 4));
        WriteAt(18, 1, PadRight(LongStr(PhonPosn4), 4));
        LastKey := 0;
      end else begin
        if ConfirmChoice('Are you sure you want to sort ?', 0, 0)<>0 then begin
          ShowTermUtil('Sorting');
          RunPhoneSrt(PhonPosn3, PhonPosn4);
          CloseWindow;
          LastKey := 27;
        end;
      end;
    end;
  until LastKey=27;
  CloseWindow;
  LastKey := 0;
end;
end.
