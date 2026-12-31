{ Phonebook sort. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit PhoneSrt;
interface
uses Imports;
procedure RunPhoneSrt(Arg11: integer; Arg: integer);
procedure ShowPhoneSrtMenu;
implementation

procedure RunPhoneSrt(Arg11: integer; Arg: integer);
var
  Idx: integer;
  Idx2: integer;
  Idx3: integer;
  Num: word;
  Addr: pointer;

  procedure UpperPhoneSrt;

  begin
    Addr := DialArea27View[Idx3+Arg11-1];
    DialArea27View[Idx3+Arg11-1] := DialArea27View[Num+word(Arg11)-1];
    DialArea27View[Num+word(Arg11)-1] := Addr;
    Idx3 := Idx3-Idx;
  end;


begin
  FileArea15 := -1;
  for CallArea4 := Arg11 to Arg do begin
    case PhonArea18 of
      2: begin
        if PFields(DialArea27View[CallArea4])^.f=0 then begin
          PFields2(DialArea27View[CallArea4])^.f := 'ÿ';
        end;
      end;
      4: begin
        if PFields3(DialArea27View[CallArea4])^.f=0 then begin
          PFields4(DialArea27View[CallArea4])^.f := 'ÿ';
        end;
      end;
      8: begin
        if PFields5(DialArea27View[CallArea4])^.f=0 then begin
          PFields6(DialArea27View[CallArea4])^.f := 'ÿ';
        end;
      end;
      9: begin
        if PFields7(DialArea27View[CallArea4])^.f=0 then begin
          PFields8(DialArea27View[CallArea4])^.f := 'ÿ';
        end;
      end;
      10: begin
        if PFields9(DialArea27View[CallArea4])^.f=0 then begin
          PFields10(DialArea27View[CallArea4])^.f := 'ÿ';
        end;
      end;
    end;
  end;
  Idx := (Arg-Arg11) div 2;
  Arg := Arg-Arg11+1;
  while Idx>0 do begin
    for Idx2 := Idx+1 to Arg do begin
      Idx3 := Idx2-Idx;
      while Idx3>0 do begin
        Num := Idx3+Idx;
        case PhonArea18 of
          2: begin
            if UpdateApmiApmo4(PFields11(DialArea27View[Idx3+Arg11-1])^.f)<=UpdateApmiApmo4(PFields11(DialArea27View[Num+
  word(Arg11)-1])^.f) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          3: begin
            if UpdateApmiApmo4(PFields11(DialArea27View[Idx3+Arg11-1])^.f)>=UpdateApmiApmo4(PFields11(DialArea27View[Num+
  word(Arg11)-1])^.f) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          4: begin
            if UpdateApmiApmo4(PFields12(DialArea27View[Idx3+Arg11-1])^.f)<=UpdateApmiApmo4(PFields12(DialArea27View[Num+
  word(Arg11)-1])^.f) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          5: begin
            if UpdateApmiApmo4(PFields12(DialArea27View[Idx3+Arg11-1])^.f)>=UpdateApmiApmo4(PFields12(DialArea27View[Num+
  word(Arg11)-1])^.f) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          6: begin
            if PFields13(DialArea27View[Idx3+Arg11-1])^.f>=PFields13(DialArea27View[Num+word(Arg11)-1])^.f then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          7: begin
            if PFields14(DialArea27View[Idx3+Arg11-1])^.f>=PFields14(DialArea27View[Num+word(Arg11)-1])^.f then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          8: begin
            if UpdateApmiApmo4(PFields15(DialArea27View[Idx3+Arg11-1])^.f)<=UpdateApmiApmo4(PFields15(DialArea27View[Num+
  word(Arg11)-1])^.f) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          9: begin
            if UpdateApmiApmo4(PFields16(DialArea27View[Idx3+Arg11-1])^.f)<=UpdateApmiApmo4(PFields16(DialArea27View[Num+
  word(Arg11)-1])^.f) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          10: begin
            if UpdateApmiApmo4(PFields17(DialArea27View[Idx3+Arg11-1])^.f)<=UpdateApmiApmo4(PFields17(DialArea27View[Num+
  word(Arg11)-1])^.f) then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          11: begin
            if PFields18(DialArea27View[Idx3+Arg11-1])^.f<=PFields18(DialArea27View[Num+word(Arg11)-1])^.f then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          12: begin
            if PFields19(DialArea27View[Idx3+Arg11-1])^.f<=PFields19(DialArea27View[Num+word(Arg11)-1])^.f then begin
              Idx3 := 0;
            end else begin
              UpperPhoneSrt;
            end;
          end;
          13: begin
            if PFields20(DialArea27View[Idx3+Arg11-1])^.f>=PFields20(DialArea27View[Num+word(Arg11)-1])^.f then begin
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
  for CallArea4 := Arg11 to Arg do begin
    case PhonArea18 of
      2: begin
        if PFields2(DialArea27View[CallArea4])^.f='ÿ' then begin
          PFields(DialArea27View[CallArea4])^.f := 0;
        end;
      end;
      4: begin
        if PFields4(DialArea27View[CallArea4])^.f='ÿ' then begin
          PFields3(DialArea27View[CallArea4])^.f := 0;
        end;
      end;
      8: begin
        if PFields6(DialArea27View[CallArea4])^.f='ÿ' then begin
          PFields5(DialArea27View[CallArea4])^.f := 0;
        end;
      end;
      9: begin
        if PFields8(DialArea27View[CallArea4])^.f='ÿ' then begin
          PFields7(DialArea27View[CallArea4])^.f := 0;
        end;
      end;
      10: begin
        if PFields10(DialArea27View[CallArea4])^.f='ÿ' then begin
          PFields9(DialArea27View[CallArea4])^.f := 0;
        end;
      end;
    end;
  end;
end;


procedure ShowPhoneSrtMenu;

begin
  UpdateWindows;
  { Save the screen for the dialogue. }
  OpenWindow(50, 2, char(78), char(16), UserArea31, UserArea32, 3, 2, HostArea11, ' Sort menu ');
  UserArea95 := UserArea32;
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
  UserArea95 := UserArea33;
  WriteAt(13, 1, NumberField(CallArea14, 4));
  WriteAt(18, 1, LongStr(CallArea15));
  SetHelpTopic('PHONEBOO.HLP', '^hS^n');                              { Select help for this screen. }
  repeat
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 13, PhonArea18, ord(UserArea34), 1, 0, 0);
    if LastKey<>27 then begin
      if PhonArea18=1 then begin
        UserArea95 := UserArea33;
        SetuArea12 := DrawWinPick5(13, 1, ord(UserArea33), SetuArea20, 4, 500, CallArea14Count);
        if SetuArea12<>27 then begin
          SetuArea12 := DrawWinPick5(18, 1, ord(UserArea33), SetuArea20, 4, 500, CallArea15);
        end;
        if CallArea15>PbFiArea3 then begin
          CallArea15 := PbFiArea3;
        end;
        if CallArea14>CallArea15 then begin
          CallArea14 := CallArea15;
        end;
        UserArea95 := UserArea33;
        WriteAt(13, 1, NumberField(CallArea14, 4));
        WriteAt(18, 1, PadRight(LongStr(CallArea15), 4));
        LastKey := 0;                                                 { Check the keyboard input. }
      end else if ConfirmChoice('Are you sure you want to sort ?', 0, 0) then begin
        TermKeysUpdateTermKeys18('Sorting');
        RunPhoneSrt(CallArea14, CallArea15);
        CloseWindow;
        LastKey := 27;
      end;
    end;
  until LastKey=27;
  CloseWindow;
  UpdateWindows2;
  LastKey := 0;                                                       { Check the keyboard input. }
end;

end.
