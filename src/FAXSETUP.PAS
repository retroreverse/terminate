{ Fax setup. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxSetup;
interface
uses Imports;
procedure FaxSetupUpdateFaxSetup3(var Arg11: openstring);
implementation

{ Allocate storage for Addr. }
procedure FaxSetupUpdateFaxSetup3(var Arg11: openstring);
var
  Addr: pointer;  { addr }
  Num: word;
  Idx: integer;
  Idx2: integer;
  Num2: word;
  Value: byte absolute Num2;
  Value2: byte absolute Idx2;

  { Allocate storage for Addr. }
  function FaxSetupReadInit(Arg12: word): string;

  begin
    if PFields2(Addr)^.f[Arg12].a=0 then begin
      FaxSetupReadInit := PString(PFields4(Addr)^.f[Arg12].a)^;
    end else begin
      FaxSetupReadInit := CnstArea54View[PFields2(Addr)^.f[Arg12].a];
    end;
  end;


begin
  byte(Arg11[0]) := 0;
  if memavail<20000 then begin                                        { Check available heap space. }
    exit;
  end;
  if TermKeysSetReset3('FAX\TERMINAT.FAX') then begin
    getmem(Addr, 22800);
    for CallArea4 := 1 to 300 do begin
      PItems(Addr)^[CallArea4].a := 0;
      PFields2(Addr)^.f[CallArea4].a := 0;
      PFields4(Addr)^.f[CallArea4].a := nil;
    end;
    Num := 0;
    for CallArea4 := 1 to 7 do begin
      {$I+}readln(PbFiArea18); {$I-}
    end;
    for CallArea4 := 1 to 8 do begin
      {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
      CnstArea54View[CallArea4] := copy(PbFiArea2, 7, 80);            { Extract the required part of the string. }
    end;
    {$I+}readln(PbFiArea18); {$I-}
    {$I+}while not eof(PbFiArea18) and (Num<300) do begin{$I-}
      inc(Num);
      {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
      PItems3(Addr)^[Num].a := copy(PbFiArea2, 1, 70);
      {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
      if (PbFiArea2Ch<>#0) and (copy(PbFiArea2, 1, 4)='@DEF') then begin
        PFields2(Addr)^.f[Num].a := LeadingNumber(DgroArea316);
        if not (PFields2(Addr)^.f[Num].a in [1..8]) then begin
          PFields2(Addr)^.f[Num].a := 1;
        end;
      end else begin
        getmem(PFields4(Addr)^.f[Num].a, 41);                         { Allocate the work area. }
        PStr40(PFields4(Addr)^.f[Num].a)^ := copy(PbFiArea2, 1, 40);
      end;
    end;
    close(PbFiArea18);
    NodeArea8 := ioresult;
    OpenWindow(ord(ScreenCols)-70, 1, char(ord(ScreenCols)-1), char(22), UserArea26, UserArea28, 3, 0, UserArea27,
  ' Fax init strings ');
    UserArea76 := UserArea26;
    WriteAt(1, 0, HostArea4+' Total faxmodems : '+NumberField(Num, 3)+' '+HostArea3);
    Idx := 1;
    Idx2 := 1;
    repeat
      SetHelpTopic('FAXMANAG.HLP', '^hInitstring^n');                 { Select help for this screen. }
      UserArea76 := UserArea28;
      for Num2 := 1 to 20 do begin
        WriteAt(1, Value, PadRight(copy(' '+PItems3(Addr)^[Idx-Idx2+Num2].a, 1, 68), 68));
      end;
      WinPArea18 := false;
      WriteColourAt(1, ord(ScreenRows), char(7), PadRight('Init: '+FaxSetupReadInit(Idx), ord(ScreenCols)));
      WinPArea18 := true;
      ColourRect(1, Value2, 68, Value2, ord(ModeArea38));
      UpdateOpCrt5(2, Value2);
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
      if LastKey<>27 then begin
        case LastKey of
          315: begin
            SetupIntlUpdateSetupIntl15;
          end;
          328: begin
            if Idx>1 then begin
              dec(Idx);
            end;
            if Idx2>1 then begin
              dec(Idx2);
            end;
          end;
          336: begin
            if Idx<Num then begin
              inc(Idx);
              if Idx2<20 then begin
                inc(Idx2);
              end;
            end;
          end;
          327: begin
            Idx := 1;
            Idx2 := 1;
          end;
          335: begin
            Idx := Num;
            if Num<20 then begin
              Idx2 := Num;
            end else begin
              Idx2 := 20;
            end;
          end;
          329: begin
            dec(Idx, 10);
            dec(Idx2, 10);
            if Idx<1 then begin
              Idx := 1;
            end;
            if Idx2<1 then begin
              Idx2 := 1;
            end;
          end;
          337: begin
            inc(Idx, 20);
            if Idx>Num then begin
              Idx := Num;
            end;
            if Num<20 then begin
              Idx2 := Num;
            end else begin
              Idx2 := 20;
            end;
          end;
          13, 32: begin
            Arg11 := FaxSetupReadInit(Idx);
            LastKey := 13;                                            { Check the keyboard input. }
          end;
        end;
      end;
    until (LastKey=27) or (LastKey=13);
    CloseWindow;
    for CallArea4 := 1 to Num do begin
      if PFields2(Addr)^.f[CallArea4].a=0 then begin
        freemem(PFields4(Addr)^.f[CallArea4].a, 41);
      end;
    end;
    freemem(Addr, 22800);                                             { Return the work area to the heap. }
    NodeArea8 := ioresult;
  end else begin
    TermKeysUpdateTermKeys19('Could not open FAX\TERMINAT.FAX', 1);
  end;
end;

end.
