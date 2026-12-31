{ Modem setup / modem data editor. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ModemEd;
interface
uses Imports;
procedure ModemEdUpdateModemEd21(Arg14: TStr12; Arg9: TStr128; Arg5: TStr8; Arg6: byte; var Arg8);
procedure ModemEdUpdateModemEd8(var Arg8);
procedure ModemEdUpdateModemEd9(var Arg8);
procedure ModemEdUpdateModemEd25(Arg6: byte; var Arg8);
procedure ModemEdUpdateSetup(Arg6: byte; var Arg8);
procedure ModemEdUpdateModemEd11(Arg6: byte; var Arg8);
procedure ModemEdUpdateSelect4(Arg5: byte; var Arg7; Arg8: byte);
procedure ModemEdUpdateModemEd12(Arg6: byte; var Arg8);
procedure ModemEdUpdateModemEd13(Arg6: byte; var Arg8);
procedure ModemEdUpdateModemEd14(Arg5: byte; var Arg7; Arg8: byte);
procedure ModemEdUpdateBaud2;
procedure ModemEdUpdateTerminal2(var Arg8);
procedure ModemEdUpdateModemEd26(var Arg8);
procedure ModemEdUpdateDial3(var Arg8);
procedure ModemEdUpdateDial4(var Arg8);
function ModemEdGetModemEd3: word;
function ModemEdGetModemEd4(var Arg5; Arg7: TStr40; Arg8: byte): word;
procedure ModemEdUpdateMemory2;
procedure ModemEdUpdateAddress(var Arg7; Arg8: byte);
function ModemEdGetModemEd2(Arg8: byte): string;
procedure ModemEdUpdateDownload2(var Arg8);
function ModemEdGetSend(var Arg7; Arg8: byte): word;
procedure ModemEdUpdateSetup2;
implementation

{ Associate a path with ImpoArea12. }
procedure ModemEdUpdateModemEd21(Arg14: TStr12; Arg9: TStr128; Arg5: TStr8; Arg6: byte; var Arg8);
var
  Addr: pointer;  { addr }
  Temp: TByteArray18;  { temp }
  Temp2: TByteArray1;  { temp2 }
  Temp3: TStr8;  { temp3 }
  Value: byte;
  Value2: byte;
  Total: longint;  { total }
  Value3: byte;
  Temp4: TByteArray1;  { temp4 }
  Idx: integer;
  Idx2: integer;
  Value4: byte absolute Total;
  Temp5: TFields2 absolute Total;
  Idx3: integer absolute Total;
  Temp6: TByteArray17 absolute Temp;

  { Call ColourRect. }
  procedure ModemEdUpdateModemEd18;

  begin
    ColourRect(1, Value4, 14, Value4, ord(ModeArea38));
  end;


  { Call WriteAt and WindowsUpdateWindows43. }
  procedure ModemEdUpdateModemEd19;

  begin
    if Value2<=Value then begin
      for CallArea4 := 1 to Value2 do begin
        WriteAt(1, ord(CallArea4Ch), ' '+PadRight(PItems(Addr)^[CallArea4].a, 13));
      end;
    end else begin
      for CallArea4 := 1 to Value do begin
        if word(Value2)>=Temp5.f-Idx3+CallArea4 then begin
          WriteAt(1, ord(CallArea4Ch), ' '+PadRight(PItems(Addr)^[Temp5.f-Idx3+CallArea4].a, 13));
        end else begin
          WindowsUpdateWindows43(char(1), CallArea4Ch, char(14), CallArea4Ch, SetuArea17, 32);
        end;
      end;
    end;
  end;


  { Update Idx3, Temp5.f and call ModemEdUpdateModemEd18. }
  procedure ModemEdUpdateModemEd20;

  begin
    if Idx3>1 then begin
      dec(Idx3);
      dec(Temp5.f);
      ModemEdUpdateModemEd18;
    end else if Temp5.f>1 then begin
      DispatchWindows(2, 1, 1, 14, ord(ScreenRows)-5, 1, ord(UserArea28));
      dec(Temp5.f);
      WriteAt(1, Value4, ' '+PadRight(PItems(Addr)^[Temp5.f].a, 13));
      ModemEdUpdateModemEd18;
    end else begin
      Idx3 := Value;
      Temp5.f := Value2;
      ModemEdUpdateModemEd19;
    end;
  end;


  { Associate a path with ImpoArea12. }
  procedure ClearName;

  begin
    if Value2>Temp5.f then begin
      if Value>Idx3 then begin
        inc(Idx3);
        inc(Temp5.f);
        ModemEdUpdateModemEd18;
      end else begin
        DispatchWindows(1, 1, 1, 14, ord(ScreenRows)-5, 1, ord(UserArea28));
        inc(Temp5.f);
        WriteAt(1, Value4, ' '+PadRight(PItems(Addr)^[Temp5.f].a, 13));
        ModemEdUpdateModemEd18;
      end;
    end else begin
      Total := 65537;
      ModemEdUpdateModemEd19;
    end;
  end;


begin
  Temp3 := TStr12(Arg8);
  getmem(Addr, 1700);                                                 { Allocate the work area. }
  fillchar(PStr12(Addr)^, 1700, 0);
  PStr12(Addr)^ := '<-New-name->';
  Value2 := 1;
  FindFirst(ExpandEnv(Arg9)+'*.'+Arg5, 32, PbSeArea408);
  while (DosStatus=0) and (Value2<100) do begin
    inc(Value2);
    PItems(Addr)^[Value2].a := FileArea51;
    PFields4(Addr)^.f[Value2].a := HostArea104;
    FindNext(PbSeArea408);
  end;
  if SetuArea82<>0 then begin
    for Idx := 3 to Value2 do begin
      for Idx2 := Value2 downto Idx do begin
        if PItems(Addr)^[Idx2-1].a>PItems(Addr)^[Idx2].a then begin
          Temp6 := PItems3(Addr)^[Idx2];
          PItems3(Addr)^[Idx2] := PItems3(Addr)^[Idx2-1];
          PItems3(Addr)^[Idx2-1] := Temp6;
        end;
      end;
    end;
  end else begin
    for Idx := 3 to Value2 do begin
      for Idx2 := Value2 downto Idx do begin
        if PFields4(Addr)^.f[Idx2-1].a<PFields4(Addr)^.f[Idx2].a then begin
          Temp6 := PItems3(Addr)^[Idx2];
          PItems3(Addr)^[Idx2] := PItems3(Addr)^[Idx2-1];
          PItems3(Addr)^[Idx2-1] := Temp6;
        end;
      end;
    end;
  end;
  Value := ord(ScreenRows)-5;                                         { Allow for the current screen height. }
  if Value2<Value then begin
    Value := Value2;
  end;
  if Arg5='KDB' then begin
    CallArea4 := 2;
  end else begin
    CallArea4 := 1;
  end;
  if ExtPArea26<>0 then begin
    Value3 := 2;
  end else begin
    Value3 := ord(ScreenCols)-17;                                     { Allow for the width of the current screen. }
  end;
  WinPickUpdateWinPick17;
  OpenWindow(Value3, 2, char(Value3+15), char(Value+3), UserArea26, UserArea28, 1, ord(CallArea4Ch), UserArea27, ' '+
  Arg14+' ');
  RunWindows4;
  WriteColourAt(10, Value+1, UserArea26, '´DELÃ');
  ColourRect(11, Value+1, 13, Value+1, ord(UserArea27));
  UserArea76 := UserArea28;
  if Value2>1 then begin
    Temp5.f := 2;
  end else begin
    Temp5.f := 1;
  end;
  Idx3 := Temp5.f;
  ModemEdUpdateModemEd19;
  repeat
    ModemEdUpdateModemEd18;
    UpdateOpCrt5(2, Value4);
    if WinPArea8<>0 then begin
      MouseDrvUpdateMouseDrv16;
    end;
    while not GetMouseDrv3 and not GetScreSave do begin
      if (EngArea51>0) and (EngArea51<ElapsedSecs(6)) then begin
        TermScrUpdateTermScr15(1, 1, 1);
      end;
      TaskEnvUpdateTaskEnv5;
    end;
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
    end else begin
      LastKey := GetMouseDrv2;
    end;
    if LastKey=60928 then begin
      LastKey := 27;
    end;
    MouseDrvUpdateMouseDrv17;
    WriteAt(1, Value4, ' '+PadRight(PItems(Addr)^[Temp5.f].a, 13));
    if LastKey<>27 then begin
      case LastKey of                                                 { Check the keyboard input. }
        61184: begin
          CallArea4 := ord(FileArea28)-1-1;
          if Value2>=CallArea4 then begin
            LastKey := 13;
            Temp5.f := CallArea4;
          end;
        end;
        328: begin
          ModemEdUpdateModemEd20;
        end;
        336: begin
          ClearName;
        end;
        329: begin
          if Temp5.f>1 then begin
            dec(Temp5.f, Value);
            if Temp5.f<1 then begin
              Temp5.f := 1;
            end;
            Idx3 := 1;
            ModemEdUpdateModemEd19;
          end;
        end;
        337: begin
          if Value2>Temp5.f then begin
            inc(Temp5.f, Value);
            if Value2<Temp5.f then begin
              Temp5.f := Value2;
            end;
            if Value<Value2 then begin
              Idx3 := Value;
            end else begin
              Idx3 := Value2;
            end;
            ModemEdUpdateModemEd19;
          end;
        end;
        327: begin
          if Temp5.f>1 then begin
            Temp5.f := 1;
            Idx3 := 1;
            ModemEdUpdateModemEd19;
          end;
        end;
        335: begin
          if Value2>Temp5.f then begin
            if Value<Value2 then begin
              Idx3 := Value;
            end else begin
              Idx3 := Value2;
            end;
            Temp5.f := Value2;
            ModemEdUpdateModemEd19;
          end;
        end;
        339: begin
          { Locate the text in the string. }
          if (Value2>1) and ((Temp5.f>1) and (pos('-deleted', PItems(Addr)^[Temp5.f].a)=0)) then begin
            if ConfirmChoice('Delete '+ExpandEnv(Arg9)+PItems(Addr)^[Temp5.f].a, 0, 0) then begin
              assign(ImpoArea12, ExpandEnv(Arg9)+PItems(Addr)^[Temp5.f].a);
              erase(ImpoArea12);
              if ioresult=0 then begin
                PItems(Addr)^[Temp5.f].a := '-deleted-';
              end else begin
                TermKeysUpdateTermKeys19('Could not delete file', 1);
              end;
            end;
            ModemEdUpdateModemEd19;
          end;
        end;
      end;
    end;
  until (LastKey=27) or (LastKey=13);                                 { Check the keyboard input. }
  if (LastKey<>27) and (PItems(Addr)^[Temp5.f].a<>'-deleted-') then begin
    if Arg6=0 then begin
      TStr12(Arg8) := copy(PItems(Addr)^[Temp5.f].a, 1, 8);
    end else begin
      TStr12(Arg8) := copy(PItems(Addr)^[Temp5.f].a, 1, 12);
    end;
    if Temp5.f=1 then begin
      PByte(Addr)^ := 0;
      if TermKeysGetTermKeys31(PStr12(Addr)^, 'Filename', 2) then begin
        TStr12(Arg8) := PStr12(Addr)^;
      end else begin
        TStr12(Arg8) := Temp3;
      end;
      if TStr12(Arg8)='.'+Arg5 then begin
        TStr12(Arg8) := Temp3;
      end;
    end;
    if Arg6=0 then begin
      CallArea4 := pos('.', TStr12(Arg8));                            { Locate the text in the string. }
      if CallArea4<>0 then begin
        delete(TStr12(Arg8), CallArea4, 255);
      end;
    end;
  end;
  CloseWindow;
  WinPickUpdateWinPick18;
  freemem(Addr, 1700);
  LastKey := 0;
end;


{ Dispatch on LastKey and call WinPickUpdateWinPick17, OpenWindow. }
procedure ModemEdUpdateModemEd8(var Arg8);
var
  Value5: word;
  Temp7: integer;  { temp7 }
  Idx4: integer;
  Value6: byte absolute Idx4;
  Value7: byte absolute Value5;

  { Call ColourRect. }
  procedure ModemEdUpdateModemEd22;

  begin
    ColourRect(1, Value6, 48, Value6, ord(ModeArea38));
  end;


  { Call WriteColourAt. }
  procedure ModemEdUpdateModemEd23(Arg15: word; Arg16: word);
  var
    ArgView: byte absolute Arg15;

  begin
    { Display the text with its screen attribute. }
    WriteColourAt(1, ArgView, UserArea28, ' '+PadRight(NumberField(GetCountry10(Arg16), 3)+'  '+GetCountry9(Arg16), 48));
  end;


  { Update Temp7, Idx4, CallArea4 and call ModemEdUpdateModemEd23. }
  procedure ModemEdUpdateModemEd6;

  begin
    if Temp7>81 then begin
      Temp7 := 81;
    end;
    if Temp7<1 then begin
      Temp7 := 1;
    end;
    if Idx4>Temp7 then begin
      Idx4 := Temp7;
    end else if Idx4>Value5 then begin
      Idx4 := Value5;
    end;
    if Idx4<1 then begin
      Idx4 := 1;
    end;
    for CallArea4 := 1 to Value5 do begin
      if Temp7-Idx4+CallArea4<=81 then begin
        ModemEdUpdateModemEd23(CallArea4, Temp7-Idx4+CallArea4);
      end else begin
        WindowsUpdateWindows43(char(1), CallArea4Ch, char(48), CallArea4Ch, UserArea28, 32);
      end;
    end;
  end;


  { Call ModemEdUpdateModemEd22 and DispatchWindows. }
  procedure ModemEdUpdateModemEd24;

  begin
    if Idx4>1 then begin
      dec(Idx4);
      dec(Temp7);
      ModemEdUpdateModemEd22;
    end else if Temp7>1 then begin
      DispatchWindows(2, 1, 1, 48, Value7, 1, ord(UserArea28));
      dec(Temp7);
      ModemEdUpdateModemEd23(Idx4, Temp7);
      ModemEdUpdateModemEd22;
    end;
  end;


  { Dispatch on LastKey and call ModemEdUpdateModemEd22, DispatchWindows. }
  procedure ModemEdUpdateSelect;

  begin
    if Temp7<81 then begin
      if Idx4<Value5 then begin
        inc(Idx4);
        inc(Temp7);
        ModemEdUpdateModemEd22;
      end else begin
        DispatchWindows(1, 1, 1, 48, Value7, 1, ord(UserArea28));
        inc(Temp7);
        ModemEdUpdateModemEd23(Idx4, Temp7);
        ModemEdUpdateModemEd22;
      end;
    end;
  end;


begin
  Value5 := ord(ScreenRows)-1-1;                                      { Allow for the current screen height. }
  Temp7 := GetCountry4(word(Arg8));
  if Temp7<1 then begin
    Temp7 := 1;
  end;
  WinPickUpdateWinPick17;
  OpenWindow(ord(ScreenCols)-50, 1, ScreenCols, char(Value5+1+1), UserArea26, UserArea28, 1, 0, UserArea27,
  ' Select Country ');
  RunWindows4;
  Idx4 := Temp7;
  ModemEdUpdateModemEd6;
  repeat
    ModemEdUpdateModemEd22;
    UpdateOpCrt5(2, Value6);
    LastKey := ScreSaveGetScreSave;                                   { Check the keyboard input. }
    ModemEdUpdateModemEd23(Idx4, Temp7);
    if LastKey<>27 then begin
      case LastKey of
        328: begin
          ModemEdUpdateModemEd24;
        end;
        336: begin
          ModemEdUpdateSelect;
        end;
        329: begin
          if Temp7>1 then begin
            dec(Temp7, Value5);
            if Temp7<1 then begin
              Temp7 := 1;
            end;
            Idx4 := 1;
            ModemEdUpdateModemEd6;
          end;
        end;
        337: begin
          if Temp7<81 then begin
            inc(Temp7, Value5);
            if Temp7>81 then begin
              Temp7 := 81;
            end;
            if Value5<81 then begin
              Idx4 := Value5;
            end else begin
              Idx4 := 81;
            end;
            ModemEdUpdateModemEd6;
          end;
        end;
        327: begin
          if Temp7>1 then begin
            Temp7 := 1;
            Idx4 := 1;
            ModemEdUpdateModemEd6;
          end;
        end;
        335: begin
          if Temp7<81 then begin
            if Value5<81 then begin
              Idx4 := Value5;
            end else begin
              Idx4 := 81;
            end;
            Temp7 := 81;
            ModemEdUpdateModemEd6;
          end;
        end;
      end;
    end;
  until (LastKey=27) or (LastKey=13);                                 { Check the keyboard input. }
  if LastKey=13 then begin
    word(Arg8) := GetCountry10(Temp7);
  end;
  CloseWindow;
  WinPickUpdateWinPick18;
end;


{ Call ModemEdUpdateModemEd21. }
procedure ModemEdUpdateModemEd9(var Arg8);

begin
  ModemEdUpdateModemEd21('Phonebooks', PhonArea16, 'FON', 0, byte(Arg8));
end;


{ Dispatch on Arg6. }
procedure ModemEdUpdateModemEd25(Arg6: byte; var Arg8);
var
  Letter: byte;
  Value5: byte;

begin
  Value5 := 0;
  for Letter := 1 to 18 do begin
    if BaudRatesView[Letter]=longint(Arg8) then begin
      Value5 := 1;
    end;
  end;
  if (Value5=0) and (Arg6<>1) then begin
    longint(Arg8) := 2400;
  end else begin
    case Arg6 of
      1: begin
        if longint(Arg8)<1 then begin
          longint(Arg8) := 1;
        end else if longint(Arg8)>115200 then begin
          longint(Arg8) := 115200;
        end;
      end;
      2: begin
        if longint(Arg8)<110 then begin
          longint(Arg8) := 110;
        end else if longint(Arg8)>9600 then begin
          longint(Arg8) := 9600;
        end;
      end;
      3: begin
        if longint(Arg8)=300 then begin
        end else if longint(Arg8)=1200 then begin
        end else if longint(Arg8)=2400 then begin
        end else if longint(Arg8)=4800 then begin
        end else if longint(Arg8)=9600 then begin
        end else if longint(Arg8)=19200 then begin
        end else if longint(Arg8)<>38400 then begin
          if ModeArea4 then begin
            if (longint(Arg8)<>64000) and (longint(Arg8)<>128000) then begin
              longint(Arg8) := 19200;
            end;
          end else if (FossArea<30) and ((longint(Arg8)<>57600) and (longint(Arg8)<>115000)) then begin
            longint(Arg8) := 2400;
          end;
        end;
      end;
      4: begin
        if longint(Arg8)<300 then begin
          longint(Arg8) := 300;
        end;
      end;
      5: begin
        if (longint(Arg8)<>19200) and ((longint(Arg8)<>38400) and ((longint(Arg8)<>64000) and (longint(Arg8)<>128000)))
    then begin
          longint(Arg8) := 64000;
        end;
      end;
    end;
  end;
end;


{ Update SetuArea9, Letter, CnstArea2View and call WinPickUpdateWinPick17. }
procedure ModemEdUpdateSetup(Arg6: byte; var Arg8);
var
  Letter: byte;  { argument to PickItem }
  Value5: byte;

begin
  SetuArea9 := 0;
  for Letter := 1 to 10 do begin
    if CnstAreaView[Letter].a=0 then begin
      CnstArea2View[Letter] := false;
    end;
  end;
  Letter := 10;
  while CnstAreaView[Letter].a=0 do begin
    dec(Letter);
  end;
  if Letter=0 then begin
    Letter := 1;
  end;
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(Arg6, 7, char(Arg6+23), char(Letter+8), UserArea26, UserArea28, 3, 1, UserArea27, ' Device ');
  UserArea76 := UserArea28;
  for Arg6 := 1 to 10 do begin
    WriteAt(2, Arg6, CnstAreaView2[Arg6].a);
  end;
  Value5 := byte(Arg8);
  SetHelpTopic('COMMUNIC.HLP', '^hDevice setup^n');
  ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
  if PickItem(1, Letter, Value5, ord(ModeArea38), 1, 0, 0)=13 then begin
    byte(Arg8) := Value5;
  end else begin
    LastKey := 65535;                                                 { Check the keyboard input. }
  end;
  CloseWindow;
  WinPickUpdateWinPick18;
end;


{ Update UserArea76, Arg6, FileArea19 and call WinPickUpdateWinPick17. }
procedure ModemEdUpdateModemEd11(Arg6: byte; var Arg8);

begin
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(Arg6, 8, char(Arg6+12), char(17), UserArea26, UserArea28, 3, 1, UserArea27, ' COMport ');
  UserArea76 := UserArea28;
  for Arg6 := 1 to 8 do begin
    WriteAt(4, Arg6, 'COM '+LongStr(word(Arg6)));
  end;
  ColourRect(8, 1, 8, 8, ord(ModeArea37));
  FileArea19 := char(Arg8);
  for Arg6 := 1 to 8 do begin
    CnstArea3View[Arg6] := char(Arg6+48);
  end;
  SetHelpTopic('COMMUNIC.HLP', '');                                   { Select help for this screen. }
  ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
  if PickItem(1, 8, FileArea19, ord(ModeArea38), 1, 0, 0)=13 then begin
    char(Arg8) := FileArea19;
  end else begin
    LastKey := 65535;
  end;
  CloseWindow;
  WinPickUpdateWinPick18;
end;


{ Dispatch on Arg8 and call WinPickUpdateWinPick17, OpenWindow. }
procedure ModemEdUpdateSelect4(Arg5: byte; var Arg7; Arg8: byte);
var
  Letter: byte;  { letter }
  Temp8: TStr10;  { LongStr result }
  Total2: longint;  { total2 }
  Total3: longint;  { total3 }

begin
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(Arg5, 2, char(Arg5+13), char(21), UserArea26, UserArea28, 3, 1, UserArea27, ' BaudRate ');
  UserArea76 := UserArea28;
  WriteAt(4, 1, 'Define');
  Total2 := ModeArea10;
  Total3 := ModeArea11;
  ModeArea10 := 57600;
  ModeArea11 := 115200;
  SetuArea9 := 0;
  if Arg8<>1 then begin
    ModeArea13 := 0;
    HostArea22 := 0;
    HostArea23 := 0;
    HostArea24 := 0;
    ModeArea16 := 0;
    ModeArea17 := 0;
    ModeArea20 := 0;
  end;
  case Arg8 of
    2: begin
      for Arg5 := 14 to 18 do begin
        CnstArea2View[Arg5] := false;
      end;
    end;
    3: begin
      ModeArea14 := 0;
      if not ModeArea4 and (FossArea<30) then begin
        ModeArea19 := 0;
        ModeArea21 := 0;
      end else if DgroArea302<>0 then begin
        ModeArea10 := 64000;
        ModeArea11 := 128000;
      end;
    end;
    4: begin
      ModeArea13 := 0;
      ModeArea14 := 0;
    end;
    5: begin
      ModeArea10 := 64000;
      ModeArea11 := 128000;
      for Arg5 := 1 to 18 do begin
        CnstArea2View[Arg5] := false;
      end;
      ModeArea18 := 1;
      ProtArea9 := 1;
      ModeArea19 := 1;
      ModeArea21 := 1;
    end;
  end;
  ModemEdUpdateModemEd25(Arg8, longint(Arg7));
  Letter := 1;
  for Arg5 := 1 to 18 do begin
    if BaudRatesView[Arg5]=longint(Arg7) then begin
      Letter := Arg5;
    end;
  end;
  for Arg5 := 2 to 18 do begin
    WriteAt(4, Arg5, NumberField(BaudRatesView[Arg5], 6));
  end;
  HostArea27 := 68;
  ModeArea24 := 51;
  ModeArea26 := 50;
  ModeArea28 := 52;
  ModeArea30 := 54;
  ModeArea31 := 57;
  ModeArea32 := 56;
  ModeArea33 := 48;
  ModeArea33 := 55;
  ModeArea34 := 53;
  PutCellAttr(4, 1, ModeArea37);
  PutCellAttr(7, 4, ModeArea37);
  PutCellAttr(7, 6, ModeArea37);
  PutCellAttr(7, 9, ModeArea37);
  PutCellAttr(7, 13, ModeArea37);
  PutCellAttr(6, 14, ModeArea37);
  PutCellAttr(6, 15, ModeArea37);
  PutCellAttr(6, 16, ModeArea37);
  PutCellAttr(6, 18, ModeArea37);
  repeat
    SetHelpTopic('COMMUNIC.HLP', '^hBaudrate^n');                     { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 18, Letter, ord(ModeArea38), 1, 0, 0);
    if LastKey=13 then begin
      if Letter<>1 then begin
        longint(Arg7) := BaudRatesView[Letter];
        if (Arg8=1) and ((longint(Arg7)>=57600) and ((DgroArea295=0) and (ClassifyUart(UserArea41View[ord(ModeArea5)].a,
  1)<>4))) then
    begin
          TermKeysUpdateTermKeys20('WARNING! No FIFO buffer (16550A) detected and baudrate above 38400', 50, 1);
          SetHelpTopic('COMMUNIC.HLP', '^hWhen to use');
          ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
          if ConfirmChoice('F1 for information. Select a lower baudrate ?', 1, 1) then begin
            LastKey := 0;                                             { Check the keyboard input. }
          end else begin
            LastKey := 13;
          end;
        end;
      end else begin
        Temp8 := LongStr(longint(Arg7));
        LastKey := TermKeysGetTermKeys30(Temp8, 'New Baud', 10, WinPArea);
        if LastKey<>65535 then begin
          longint(Arg7) := LeadingNumber(Temp8);
          ModemEdUpdateModemEd25(Arg8, longint(Arg7));
        end;
      end;
    end else begin
      LastKey := 65535;                                               { Check the keyboard input. }
    end;
  until (LastKey=13) or ((LastKey=65535) or (LastKey=27));
  CloseWindow;
  WinPickUpdateWinPick18;
  ModeArea10 := Total2;
  ModeArea11 := Total3;
end;


{ Update UserArea76, Arg6, FileArea19 and call WinPickUpdateWinPick17. }
procedure ModemEdUpdateModemEd12(Arg6: byte; var Arg8);

begin
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(Arg6, 5, char(Arg6+13), char(10), UserArea26, UserArea28, 3, 1, UserArea27, ' DataBits ');
  UserArea76 := UserArea28;
  for Arg6 := 1 to 4 do begin
    WriteAt(7, Arg6, LongStr(Arg6+4));
  end;
  FileArea19 := char(byte(Arg8)-4);
  for Arg6 := 1 to 4 do begin
    PutCellAttr(7, Arg6, ModeArea37);
  end;
  HostArea27 := 53;
  ModeArea22 := 54;
  ModeArea23 := 55;
  ModeArea24 := 56;
  SetHelpTopic('COMMUNIC.HLP', '^hDatabits^n');                       { Select help for this screen. }
  ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
  if PickItem(1, 4, FileArea19, ord(ModeArea38), 1, 0, 0)=13 then begin
    byte(Arg8) := ord(FileArea19)+4;
  end else begin
    LastKey := 65535;
  end;
  CloseWindow;
  WinPickUpdateWinPick18;
end;


{ Update UserArea76, Arg6, FileArea19 and call WinPickUpdateWinPick17. }
procedure ModemEdUpdateModemEd13(Arg6: byte; var Arg8);

begin
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(Arg6, 7, char(Arg6+13), char(10), UserArea26, UserArea28, 3, 1, UserArea27, ' StopBits ');
  UserArea76 := UserArea28;
  for Arg6 := 1 to 2 do begin
    WriteAt(7, Arg6, LongStr(word(Arg6)));
  end;
  for Arg6 := 1 to 2 do begin
    PutCellAttr(7, Arg6, ModeArea37);
  end;
  FileArea19 := char(Arg8);
  HostArea27 := 49;
  ModeArea22 := 50;
  SetHelpTopic('COMMUNIC.HLP', '^hStopbits^n');                       { Select help for this screen. }
  ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
  if PickItem(1, 2, FileArea19, ord(ModeArea38), 1, 0, 0)=13 then begin
    char(Arg8) := FileArea19;
  end else begin
    LastKey := 65535;
  end;
  CloseWindow;
  WinPickUpdateWinPick18;
end;


{ Dispatch on FileArea19 and call WinPickUpdateWinPick17, OpenWindow. }
procedure ModemEdUpdateModemEd14(Arg5: byte; var Arg7; Arg8: byte);

begin
  case byte(Arg7) of
    78: begin
      FileArea19 := chr(1);
    end;
    69: begin
      FileArea19 := chr(2);
    end;
    79: begin
      FileArea19 := chr(3);
    end;
    77: begin
      FileArea19 := chr(4);
    end;
    83: begin
      FileArea19 := chr(5);
    end;
  end;
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(Arg5, 6, char(Arg5+11), char(12), UserArea26, UserArea28, 3, 1, UserArea27, ' Parity ');
  UserArea76 := UserArea28;
  WriteAt(4, 1, 'None');
  WriteAt(4, 2, 'Even');
  WriteAt(4, 3, 'Odd');
  WriteAt(4, 4, 'Mark');
  WriteAt(4, 5, 'Space');
  ColourRect(4, 1, 4, 5, ord(ModeArea37));
  if Arg8<>1 then begin
    if FileArea19>#3 then begin
      FileArea19 := chr(1);
      byte(Arg7) := 78;
    end;
    SetuArea9 := 0;
    ModeArea15 := 0;
    ProtArea7 := 0;
  end;
  HostArea27 := 78;
  ModeArea22 := 69;
  ModeArea23 := 79;
  ModeArea24 := 77;
  ModeArea25 := 83;
  SetHelpTopic('COMMUNIC.HLP', '^hParity^n');                         { Select help for this screen. }
  ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
  if PickItem(1, 5, FileArea19, ord(ModeArea38), 1, 0, 0)=13 then begin
    case FileArea19 of
      #1: begin
        byte(Arg7) := 78;
      end;
      #2: begin
        byte(Arg7) := 69;
      end;
      #3: begin
        byte(Arg7) := 79;
      end;
      #4: begin
        byte(Arg7) := 77;
      end;
      #5: begin
        byte(Arg7) := 83;
      end;
    end;
  end else begin
    LastKey := 65535;                                                 { Check the keyboard input. }
  end;
  CloseWindow;
  WinPickUpdateWinPick18;
end;


{ Dispatch on ProtArea2 and call WinPickUpdateWinPick17, OpenWindow. }
procedure ModemEdUpdateBaud2;
var
  Letter: char;  { letter }
  Value5: char;

begin
  if TermKeysGetTermKeys22(6) then begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(ord(ScreenCols)-35, 2, char(ord(ScreenCols)-1-1), char(22), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Communication ');
    RunWindows4;
    WriteColourAt(0, 3, UserArea26, UserArea11+RepeatChar(ord(UserArea10), 32)+SmarArea3);
    ProcessWindows(10, 1, 10, 2, ord(DialArea4));
    WriteAt(10, 0, ModeArea2);
    WriteAt(10, 3, 'Á');
    UserArea76 := UserArea28;
    WriteAt(2, 1, 'Current');
    WriteAt(2, 2, 'Device');
    WriteAt(2, 4, 'Device');
    WriteAt(2, 5, 'Port             A  57600,8N1');
    WriteAt(2, 6, 'Baud             B  38400,8N1');
    WriteAt(2, 7, 'Databit          C  19200,8N1');
    WriteAt(2, 8, 'Parity           D   9600,8N1');
    WriteAt(2, 9, 'Stopbit          E   2400,8N1');
    WriteAt(2, 10, 'Save             F   1200,8N1');
    WriteAt(2, 12, 'COM1             G  57600,7E1');
    WriteAt(2, 13, 'COM2             H  38400,7E1');
    WriteAt(2, 14, 'COM3             I  19200,7E1');
    WriteAt(2, 15, 'COM4             J   9600,7E1');
    WriteAt(2, 16, 'COM5             K   2400,7E1');
    WriteAt(2, 17, 'COM6             L   1200,7E1');
    WriteAt(2, 18, 'COM7');
    WriteAt(2, 19, 'COM8');
    ColourRect(5, 12, 5, 19, ord(ModeArea37));
    ColourRect(19, 5, 19, 10, ord(ModeArea37));
    ColourRect(19, 12, 19, 17, ord(ModeArea37));
    PutCellAttr(4, 10, ModeArea37);
    WriteColourAt(16, 3, UserArea26, 'Â');                            { Display the text with its screen attribute. }
    ProcessWindows(16, 4, 16, 19, ord(DialArea4));
    WriteAt(16, 20, ModeArea3);
    WriteAt(0, 11, UserArea11+RepeatChar(ord(UserArea10), 15)+SmarArea3);
    Value5 := ModeArea5;
    ProtArea2 := 3;
    repeat
      WriteColourAt(12, 1, SetuArea17, 'COM'+LongStr(word(ord(ModeArea5)))+','+NumberField(ModeArea6, 6)+','+LongStr(word(
  ModeArea7))+
    ModeArea9+LongStr(word(ord(ModeArea8))));
      WriteAt(12, 2, PadRight(CnstAreaView2[ord(ExtPArea30)].a, 20));
      UpdateOpCrt5(12, 1);
      ModeArea := 1;
      for CallArea4 := 1 to 8 do begin
        CnstArea4View[CallArea4] := CallArea4+48;
      end;
      for CallArea4 := 9 to 20 do begin
        CnstArea4View[CallArea4] := CallArea4+65-9;
      end;
      ModeArea27 := 86;
      SetHelpTopic('COMMUNIC.HLP', '');                               { Select help for this screen. }
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(4, 7, ProtArea2, ord(ModeArea38), 1, 15, 0);
      if LastKey<>27 then begin
        if LastKey=13 then begin
          case ProtArea2 of
            1: begin
              Letter := ExtPArea30;
              ModemEdUpdateSetup(ord(ScreenCols)-31, ExtPArea30);
              if (LastKey<>65535) and (Letter<>ExtPArea30) then begin
                RunTermEng7;
                TermEngUpdateTermEng30(ExtPArea30);
              end;
              DialArea21 := ModeArea6;
            end;
            2: begin
              ModemEdUpdateModemEd11(ord(ScreenCols)-20, ModeArea5);
            end;
            3: begin
              ModemEdUpdateSelect4(ord(ScreenCols)-20, ModeArea6, ord(EngArea24));
              DialArea21 := ModeArea6;
            end;
            4: begin
              ModemEdUpdateModemEd12(ord(ScreenCols)-20, ModeArea7);
            end;
            5: begin
              ModemEdUpdateModemEd14(ord(ScreenCols)-20, ModeArea9, ord(EngArea24));
            end;
            6: begin
              ModemEdUpdateModemEd13(ord(ScreenCols)-20, ModeArea8);
            end;
            7: begin
              ImpoArea4 := ExtPArea30;
              CnstArea5View[ord(ImpoArea4)].a := ModeArea5;
              ImpoArea4View[ord(ImpoArea4)].a := ModeArea6;
              CnstArea6View[ord(ImpoArea4)].a := ModeArea7;
              CnstArea7View[ord(ImpoArea4)].a := ModeArea9;
              CnstArea8View[ord(ImpoArea4)].a := ModeArea8;
              TermKeysSetWrite(0);
              TermKeysUpdateTermKeys19('Parameters saved in startup configuration', 1);
            end;
          end;
        end else begin
          case LastKey of                                             { Check the keyboard input. }
            49..57: begin
              ModeArea5 := char(LastKey-48);
            end;
            65..76: begin
              if LastKey<71 then begin
                ModeArea7 := 8;
                ModeArea8 := chr(1);
                ModeArea9 := chr(78);
              end else begin
                ModeArea7 := 7;
                ModeArea8 := chr(1);
                ModeArea9 := chr(69);
                dec(LastKey, 6);
              end;
              case LastKey of                                         { Check the keyboard input. }
                65: begin
                  ModeArea6 := 57600;
                end;
                66: begin
                  ModeArea6 := 38400;
                end;
                67: begin
                  ModeArea6 := 19200;
                end;
                68: begin
                  ModeArea6 := 9600;
                end;
                69: begin
                  ModeArea6 := 2400;
                end;
                70: begin
                  ModeArea6 := 1200;
                end;
              end;
              ModemEdUpdateModemEd25(ord(EngArea24), ModeArea6);
              DialArea21 := ModeArea6;
            end;
          end;
        end;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    CloseWindow;
    WinPickUpdateWinPick18;
    if Value5<>ModeArea5 then begin
      RunTermEng7;
    end;
    ReportTermEngAddress(1);
    ExtPArea39(EngArea8, 1, 1);
    SetDTR(EngArea8, 1);
    SetRTS(EngArea8, true);
    LastKey := 0;                                                     { Check the keyboard input. }
  end;
end;


{ Update Letter, UserArea76, Temp7 and call TermKeysUpdateTermKeys19. }
procedure ModemEdUpdateTerminal2(var Arg8);
var
  Letter: char;  { letter }
  Value5: byte;
  Value8: byte;
  Temp7: byte;  { temp7 }
  Value9: byte;

begin
  Value5 := 0;
  for Letter := chr(1) to chr(16) do begin
    if CnstArea9View[ord(Letter)].a then begin
      inc(Value5);
    end;
  end;
  if Value5=0 then begin
    TermKeysUpdateTermKeys19('You must enable at least one terminal', 1);
    byte(Arg8) := 1;
  end else begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(ord(ScreenCols)-66, 2, char(ord(ScreenCols)-1-1), char(Value5+3), UserArea26, UserArea28, 3, 1, UserArea27,
  '');
    WriteColourAt(24, 0, UserArea26, HostArea4+' Select Terminal '+HostArea3);
    ColourRect(25, 0, 41, 0, ord(UserArea27));
    Value8 := 0;
    for Letter := chr(1) to chr(16) do begin
      if CnstArea9View[ord(Letter)].a then begin
        inc(Value8);
        WriteColourAt(2, Value8, UserArea28, PadRight(DialogsGetTerminal(CnstArea10View[ord(Letter)].a, 0), 51)+
  CnstArea11View[ord(Letter)]);
        if Letter=ModeArea51 then begin
          WriteColourAt(1, Value8, ModeArea37, FileArea29);
        end;
      end;
    end;
    WindowsUpdateWindows43(char(51), char(1), char(51), char(Value5), UserArea26, ord(DialArea4));
    WriteAt(51, 0, ModeArea2);
    WriteAt(51, Value5+1, ModeArea3);
    Value8 := 0;
    Value9 := byte(Arg8);
    for Letter := chr(1) to chr(16) do begin
      dec(Value9);
      if CnstArea9View[ord(Letter)].a then begin
        inc(Value8);
      end;
      if Value9=0 then begin
        Letter := chr(16);
      end;
    end;
    Value9 := Value8;
    if Value9>Value5 then begin
      Value9 := Value5;
    end;
    UserArea76 := UserArea26;
    WriteAt(14, 0, ModeArea2);
    WriteAt(14, Value5+1, ModeArea3);
    ColourRect(14, 1, 14, Value5, ord(UserArea26));
    Temp7 := byte(Arg8);
    SetHelpTopic('EMULATIO.HLP', '^hDefault terminal^n');             { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    ModeArea := 1;
    ModeArea35 := 32;
    LastKey := PickItem(1, Value5, Value9, ord(ModeArea38), 1, 13, 0);
    CloseWindow;
    WinPickUpdateWinPick18;
    Value8 := 0;
    for Letter := chr(1) to chr(16) do begin
      inc(Value8);
      if CnstArea9View[ord(Letter)].a then begin
        dec(Value9);
        if Value9=0 then begin
          Letter := chr(16);
        end;
      end;
    end;
    if LastKey<>27 then begin                                         { Check the keyboard input. }
      byte(Arg8) := Value8;
    end else begin
      LastKey := 65535;
    end;
  end;
end;


{ Update UserArea76, CallArea4, FileArea19 and call WinPickUpdateWinPick17. }
procedure ModemEdUpdateModemEd26(var Arg8);

begin
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(ord(ScreenCols)-66, 2, char(ord(ScreenCols)-1-1), char(17), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Change Emulation ');
  UserArea76 := UserArea28;
  for CallArea4 := 1 to 14 do begin
    WriteAt(2, ord(CallArea4Ch), DialogsGetTerminal(ord(CallArea4Ch), 0));
  end;
  UserArea76 := UserArea26;
  WriteAt(14, 0, ModeArea2);
  WriteAt(14, 15, ModeArea3);
  ColourRect(14, 1, 14, 14, ord(UserArea26));
  FileArea19 := char(Arg8);
  SetHelpTopic('EMULATIO.HLP', '');                                   { Select help for this screen. }
  ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
  LastKey := PickItem(1, 14, FileArea19, ord(ModeArea38), 1, 13, 0);
  CloseWindow;
  WinPickUpdateWinPick18;
  if LastKey=13 then begin
    char(Arg8) := FileArea19;
  end;
end;


{ Update Letter, CallArea4, CnstArea3View and call WinPickUpdateWinPick17. }
procedure ModemEdUpdateDial3(var Arg8);
var
  Letter: byte;  { letter }

begin
  Letter := byte(Arg8);
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(17, 10, char(78), char(21), UserArea26, UserArea28, 3, 1, UserArea27, ' Dial prefix ');
  for CallArea4 := 1 to 10 do begin
    WriteColourAt(2, ord(CallArea4Ch), SetuArea17, copy(NumberField(CallArea4, 2), 2, 1)+' '+DialArea4+' '+RepeatChar(32,
  17)+DialArea4+' '+
    TermKeysGetTermKeys29(CnstArea12View[CallArea4].a));
    WriteColourAt(6, ord(CallArea4Ch), UserArea28, CnstArea13View[CallArea4]);
  end;
  WriteAt(4, 0, ModeArea2);
  WriteAt(4, 11, ModeArea3);
  ColourRect(4, 0, 4, 11, ord(UserArea26));
  WriteAt(23, 0, ModeArea2);
  WriteAt(23, 11, ModeArea3);
  ColourRect(23, 0, 23, 11, ord(UserArea26));
  ColourRect(2, 1, 2, 10, ord(ModeArea37));
  { Display the text with its screen attribute. }
  WriteColourAt(51, 11, UserArea26, HostArea4+' E Edit '+HostArea3);
  ColourRect(52, 11, 59, 11, ord(UserArea27));
  repeat
    for CallArea4 := 1 to 9 do begin
      CnstArea3View[CallArea4] := char(CallArea4+48);
    end;
    ModeArea29 := 48;
    SetHelpTopic('MODEMDIA.HLP', '^hDial prefix/suffix^n');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    ModeArea := 1;
    ModeArea35Count := 2097221;
    LastKey := PickItem(1, 10, Letter, ord(ModeArea38), 1, 3, 0);     { Check the keyboard input. }
    if LastKey=27 then begin
      LastKey := 65535;
    end else if (LastKey=69) or (LastKey=32) then begin
      UserArea12 := WinPickGetWinPick22(6, Letter, UserArea28, char(SetuArea18), 15, CnstArea13View2[Letter].a, SetuArea);
      if UserArea12<>27 then begin
        GetTermEng3(25, Letter, 35, CnstArea12View[Letter].a);
        WriteAt(25, Letter, TermKeysGetTermKeys29(CnstArea12View[Letter].a));
      end;
      CnstArea12View[Letter].a := TrimRight(CnstArea12View[Letter].a);
      LastKey := 0;                                                   { Check the keyboard input. }
    end else begin
      byte(Arg8) := Letter;
    end;
  until (LastKey=13) or (LastKey=65535);
  CloseWindow;
  WinPickUpdateWinPick18;
end;


{ Update SessArea10, UserArea76, CallArea4 and call WinPickUpdateWinPick17. }
procedure ModemEdUpdateDial4(var Arg8);

begin
  SessArea10 := char(Arg8);
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(17, 11, char(78), char(15), UserArea26, UserArea28, 3, 1, UserArea27, ' Dial suffix ');
  UserArea76 := SetuArea17;
  for CallArea4 := 1 to 3 do begin
    WriteColourAt(2, ord(CallArea4Ch), SetuArea17, LongStr(CallArea4)+' '+DialArea4+' '+RepeatChar(32, 17)+DialArea4+' '+
  TermKeysGetTermKeys29(
    PbSeArea106View[CallArea4].a));
    WriteColourAt(6, ord(CallArea4Ch), UserArea28, CnstArea14View[CallArea4]);
  end;
  WriteAt(4, 0, ModeArea2);
  WriteAt(4, 4, ModeArea3);
  ColourRect(4, 0, 4, 4, ord(UserArea26));
  WriteAt(23, 0, ModeArea2);
  WriteAt(23, 4, ModeArea3);
  ColourRect(23, 0, 23, 4, ord(UserArea26));
  ColourRect(2, 1, 2, 3, ord(ModeArea37));
  { Display the text with its screen attribute. }
  WriteColourAt(51, 4, UserArea26, HostArea4+' E Edit '+HostArea3);
  ColourRect(52, 4, 59, 4, ord(UserArea27));
  repeat
    for CallArea4 := 1 to 3 do begin
      CnstArea3View[CallArea4] := char(CallArea4+48);
    end;
    SetHelpTopic('MODEMDIA.HLP', '^hDial prefix/suffix^n');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    ModeArea := 1;
    ModeArea35Count := 2097221;
    { Check the keyboard input. }
    LastKey := PickItem(1, 3, SessArea10, ord(ModeArea38), 1, 3, 0);
    if LastKey=27 then begin
      LastKey := 65535;
    end else if (LastKey=69) or (LastKey=32) then begin
      UserArea12 := WinPickGetWinPick22(6, ord(SessArea10), UserArea28, char(SetuArea18), 15, CnstArea14View2[ord(
  SessArea10)].a, SetuArea);
      if UserArea12<>27 then begin
        GetTermEng3(25, ord(SessArea10), 35, PbSeArea106View[ord(SessArea10)].a);
        WriteAt(25, ord(SessArea10), TermKeysGetTermKeys29(PbSeArea106View[ord(SessArea10)].a));
      end;
      LastKey := 0;
    end else begin
      char(Arg8) := SessArea10;
    end;
  until (LastKey=13) or (LastKey=65535);                              { Check the keyboard input. }
  CloseWindow;
  WinPickUpdateWinPick18;
end;


{ Associate a path with PbFiArea18. }
function ModemEdGetModemEd3: word;
var
  Value8: byte;
  Temp7: TByteArray1;  { temp7 }
  Addr2: pointer;  { addr2 }
  Letter2: char;  { letter2 }

  { Update Temp10, Letter2 and call WriteColourAt. }
  procedure ModemEdUpdateModemEd27(Arg16: byte);
  var
    Temp9: TByteArray1;  { temp9 }
    Temp10: TStr12;  { StrUtilCopyText3 result }

  begin
    if PFields15(Addr2)^.f[Arg16].a=0 then begin
      Temp10 := '           ';
    end else begin
      Temp10 := StrUtilCopyText3(PFields17(Addr2)^.f[Arg16].a, 11);
    end;
    if PItems6(Addr2)^[Arg16].a then begin
      Letter2 := FileArea29;
    end else begin
      Letter2 := chr(32);
    end;
    { Display the text with its screen attribute. }
    WriteColourAt(1, Arg16, UserArea28, Letter2+PadRight(PFields20(Addr2)^.f[Arg16].a, 65)+Temp10+' ');
  end;


  { Update Total4, CallArea4 and call WriteColourAt. }
  procedure ModemEdUpdateModemEd28;
  var
    Total4: longint;  { argument to StrUtilCopyText3 }

  begin
    Total4 := 0;
    for CallArea4 := 1 to 20 do begin
      inc(Total4, PFields17(Addr2)^.f[CallArea4].a);
    end;
    { Display the text with its screen attribute. }
    WriteColourAt(65, 22, ModeArea37, StrUtilCopyText3(Total4, 13));
    Total4 := 0;
    for CallArea4 := 1 to 20 do begin
      if PItems6(Addr2)^[CallArea4].a then begin
        inc(Total4, PFields17(Addr2)^.f[CallArea4].a);
      end;
    end;
    WriteColourAt(65, 23, ModeArea37, StrUtilCopyText3(Total4, 13));
  end;


  { Associate a path with PbFiArea18. }
  procedure ModemEdClearUpload;

  begin
    for CallArea4 := 1 to 20 do begin
      { Extract the required part of the string. }
      PFields20(Addr2)^.f[CallArea4].a := copy(PFields20(Addr2)^.f[CallArea4].a, 1, 65);
      ModemEdUpdateModemEd27(ord(CallArea4Ch));
    end;
    ModemEdUpdateModemEd28;
  end;


begin
  ModemEdGetModemEd3 := 27;
  if maxavail<8192 then begin
    TermKeysUpdateTermKeys19('Not enough memory', 1);
  end else begin
    XferArea2 := 1600;
    getmem(Addr2, 1420);                                              { Allocate the work area. }
    fillchar(PByte(Addr2)^, 1420, 0);
    if TermKeysSetReset3('UPLOAD.TXT') then begin
      CallArea4 := 0;
      {$I+}while not eof(PbFiArea18) and (CallArea4<20) do begin{$I-}
        inc(CallArea4);
        {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
        PFields20(Addr2)^.f[CallArea4].a := TrimLeft(copy(PbFiArea2, 1, 65));
        if (PFields15(Addr2)^.f[CallArea4].a<>0) and (PFields21(Addr2)^.f[CallArea4].a=35) then begin
          delete(PFields20(Addr2)^.f[CallArea4].a, 1, 1);
          PItems6(Addr2)^[CallArea4].a := true;
        end;
        PFields17(Addr2)^.f[CallArea4].a := FaxTablSetReset(PFields20(Addr2)^.f[CallArea4].a);
        if PFields17(Addr2)^.f[CallArea4].a<0 then begin
          PFields17(Addr2)^.f[CallArea4].a := 0;
        end;
      end;
      {$I+}close(PbFiArea18); {$I-}
    end;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea26, UserArea28, 3, 0, UserArea27, ' Batch upload ');
    WriteColourAt(0, 21, UserArea26, UserArea11+RepeatChar(ord(UserArea10), 78)+SmarArea3);
    WriteAt(57, 21, 'Â');
    WriteAt(57, 24, ModeArea3);
    WriteColourAt(2, 22, UserArea28, 'Space=Tag/untag      E=Edit  Del/Ins   F=Filemanager   '+DialArea4+' Total');
    WriteAt(2, 23, 'Return=Upload file   U=Upload tagged   A=Upload all    '+DialArea4+' Tagged');
    ColourRect(2, 22, 6, 22, ord(SetuArea17));
    PutCellAttr(23, 22, SetuArea17);
    ColourRect(31, 22, 33, 22, ord(SetuArea17));
    ColourRect(35, 22, 37, 22, ord(SetuArea17));
    ColourRect(41, 22, 41, 23, ord(SetuArea17));
    ColourRect(57, 22, 57, 23, ord(UserArea26));
    ColourRect(2, 23, 7, 23, ord(SetuArea17));
    PutCellAttr(23, 23, SetuArea17);
    ModemEdClearUpload;
    Value8 := 1;
    repeat
      SetHelpTopic('PROTOCOL.HLP', '^hBatch upload^n');               { Select help for this screen. }
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      ModeArea := 1;
      ModeArea35Count := 22216774;
      SetuArea15 := 2097490;
      SetuArea16 := 5570629;
      ModeArea36 := 2752577;
      UserArea16 := 2949163;
      LastKey := PickItem(1, 20, Value8, ord(ModeArea38), 1, 0, 0);
      if LastKey=13 then begin
        if PFields15(Addr2)^.f[Value8].a<>0 then begin
          ApAbsPclSetStatus2(ExtPArea, XferArea, XferArea2);
          ApAbsPclSetStatus3(ExtPArea, XferArea, PFields20(Addr2)^.f[Value8].a);
          LastKey := 13;                                              { Check the keyboard input. }
        end else begin
          LastKey := 0;
        end;
      end else if LastKey=42 then begin
        for CallArea4 := 1 to 20 do begin
          if PItems6(Addr2)^[CallArea4].a then begin
            PItems6(Addr2)^[CallArea4].a := false;
          end else if PFields15(Addr2)^.f[CallArea4].a<>0 then begin
            PItems6(Addr2)^[CallArea4].a := true;
          end;
        end;
        ModemEdClearUpload;
      end else if LastKey=43 then begin
        for CallArea4 := 1 to 20 do begin
          if PFields15(Addr2)^.f[CallArea4].a<>0 then begin
            PItems6(Addr2)^[CallArea4].a := true;
          end;
        end;
        ModemEdClearUpload;
      end else if LastKey=45 then begin
        for CallArea4 := 1 to 20 do begin
          PItems6(Addr2)^[CallArea4].a := false;
        end;
        ModemEdClearUpload;
      end else if LastKey=85 then begin
        FidoArea18 := false;
        for CallArea4 := 1 to 20 do begin
          if PItems6(Addr2)^[CallArea4].a and (PFields15(Addr2)^.f[CallArea4].a<>0) then begin
            if not FidoArea18 then begin
              ApAbsPclSetStatus2(ExtPArea, XferArea, XferArea2);
              FidoArea18 := true;
            end;
            ApAbsPclSetStatus3(ExtPArea, XferArea, PFields20(Addr2)^.f[CallArea4].a);
          end;
        end;
        if not FidoArea18 then begin
          TermKeysUpdateTermKeys19('No tagged files', 1);
        end else begin
          LastKey := 13;                                              { Check the keyboard input. }
        end;
      end else if LastKey=65 then begin
        FidoArea18 := false;
        for CallArea4 := 1 to 20 do begin
          if PFields15(Addr2)^.f[CallArea4].a<>0 then begin
            if not FidoArea18 then begin
              ApAbsPclSetStatus2(ExtPArea, XferArea, XferArea2);
              FidoArea18 := true;
            end;
            ApAbsPclSetStatus3(ExtPArea, XferArea, PFields20(Addr2)^.f[CallArea4].a);
          end;
        end;
        if not FidoArea18 then begin
          TermKeysUpdateTermKeys19('No files', 1);
        end else begin
          LastKey := 13;                                              { Check the keyboard input. }
        end;
      end else if LastKey=69 then begin
        SetuArea8 := 1;
        WinPickGetWinPick22(2, Value8, SetuArea17, char(SetuArea18), 65, PFields20(Addr2)^.f[Value8].a,
  SetuArea-SetuArea2);
        SetuArea8 := 0;
        PFields17(Addr2)^.f[Value8].a := FaxTablSetReset(PFields20(Addr2)^.f[Value8].a);
        if PFields17(Addr2)^.f[Value8].a<0 then begin
          PFields17(Addr2)^.f[Value8].a := 0;
        end;
        ModemEdUpdateModemEd27(Value8);
        ModemEdUpdateModemEd28;
        LastKey := 0;                                                 { Check the keyboard input. }
      end else if LastKey=70 then begin
        ChangeFileMgr(2);
        if PbFiArea2Ch<>#0 then begin
          PFields20(Addr2)^.f[Value8].a := copy(PbFiArea2, 1, 65);
          PFields17(Addr2)^.f[Value8].a := FaxTablSetReset(PFields20(Addr2)^.f[Value8].a);
          if PFields17(Addr2)^.f[Value8].a<0 then begin
            PFields17(Addr2)^.f[Value8].a := 0;
          end;
          ModemEdUpdateModemEd27(Value8);
          ModemEdUpdateModemEd28;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
        if Value8<20 then begin
          inc(Value8);
        end;
      end else if LastKey=339 then begin
        for CallArea4 := Value8 to 19 do begin
          PItems8(Addr2)^[CallArea4] := PItems8(Addr2)^[CallArea4+1];
        end;
        fillchar(PFields22(Addr2)^.f, 71, 0);
        ModemEdClearUpload;
      end else if LastKey=338 then begin
        for CallArea4 := 20 downto Value8+1 do begin
          PItems8(Addr2)^[CallArea4] := PItems8(Addr2)^[CallArea4-1];
        end;
        fillchar(PItems6(Addr2)^[Value8].a, 71, 0);                   { Initialise the work area. }
        ModemEdClearUpload;
      end else if LastKey=32 then begin
        if PFields15(Addr2)^.f[Value8].a<>0 then begin
          PItems6(Addr2)^[Value8].a := not PItems6(Addr2)^[Value8].a;
          ModemEdUpdateModemEd27(Value8);
          ModemEdUpdateModemEd28;
        end;
        if FileArea30<>0 then begin
          inc(Value8);
        end;
        if Value8>20 then begin
          Value8 := 1;
        end;
      end;
    until (LastKey=27) or (LastKey=13);                               { Check the keyboard input. }
    ModemEdGetModemEd3 := LastKey;
    assign(PbFiArea18, SetuArea94+'UPLOAD.TXT');
    rewrite(PbFiArea18);
    if ioresult=0 then begin
      for CallArea4 := 1 to 20 do begin
        if PFields15(Addr2)^.f[CallArea4].a<>0 then begin
          if PItems6(Addr2)^[CallArea4].a then begin
            PbFiArea2 := '#';
          end else begin
            PbFiArea2Ch := chr(0);
          end;
          {$I+}writeln(PbFiArea18, PbFiArea2+PFields20(Addr2)^.f[CallArea4].a); {$I-}
        end;
      end;
      {$I+}close(PbFiArea18); {$I-}
    end;
    freemem(Addr2, 1420);                                             { Return the work area to the heap. }
    CloseWindow;
  end;
end;


{ Update UserArea12, CallArea4, PbFiArea and call TermKeysUpdateTermKeys19. }
function ModemEdGetModemEd4(var Arg5; Arg7: TStr40; Arg8: byte): word;
var
  Value10: byte;
  Temp11: byte;  { temp11 }

  { Update PbFiArea, CallArea4, FidoArea18 and call TermKeysUpdateTermKeys19. }
  procedure ModemEdUpdateProtocol;

  begin
    PbFiArea := 0;
    for CallArea4 := 1 to 22 do begin
      inc(PbFiArea);
      if CallArea4<=10 then begin
        FidoArea18 := ProtArea41View[CallArea4].a;
      end else begin
        FidoArea18 := CnstArea15View[CallArea4].a;
      end;
      if FidoArea18 then begin
        dec(Temp11);
        if Temp11=0 then begin
          CallArea4 := 22;
        end;
      end;
    end;
  end;


begin
  if SessArea9<>0 then begin
    byte(Arg5) := 2;
  end;
  UserArea12 := 0;
  for CallArea4 := 1 to 10 do begin
    if ProtArea41View[CallArea4].a then begin
      inc(UserArea12);
    end;
  end;
  for CallArea4 := 11 to 22 do begin
    if CnstArea15View[CallArea4].a then begin
      inc(UserArea12);
    end;
  end;
  if UserArea12=0 then begin
    TermKeysUpdateTermKeys19('You must enable at least one protocol', 1);
    ModemEdGetModemEd4 := 27;
  end else begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(ord(ScreenCols)-65, 1, char(ord(ScreenCols)-1), char(UserArea12+1+1), UserArea26, UserArea28, 3, 1,
  UserArea27, Arg7);
    if Arg8<>0 then begin
      WriteColourAt(1, 0, UserArea26, HostArea4+' Alt-B Batch upload '+HostArea3);
      ColourRect(2, 0, 21, 0, ord(UserArea27));
    end;
    PbFiArea := 0;
    for CallArea4 := 1 to 10 do begin
      if ProtArea41View[CallArea4].a then begin
        inc(PbFiArea);
        WriteColourAt(2, PbFiAreaValue, SetuArea17, XferArea9View[CallArea4].a);
        { Display the text with its screen attribute. }
        WriteColourAt(4, PbFiAreaValue, UserArea28, GetDialogsProtocol(ord(CallArea4Ch)));
        CnstArea3View[PbFiArea] := XferArea9View[CallArea4].a;
      end;
    end;
    for CallArea4 := 11 to 22 do begin
      if CnstArea15View[CallArea4].a then begin
        inc(PbFiArea);
        WriteColourAt(2, PbFiAreaValue, SetuArea17, CnstArea16View[CallArea4].a);
        WriteColourAt(4, PbFiAreaValue, UserArea28, CnstArea17View[CallArea4].a);
        WriteAt(25, PbFiAreaValue, CnstArea18View[CallArea4].a);
        CnstArea3View[PbFiArea] := CnstArea16View[CallArea4].a;
      end;
    end;
    UserArea76 := UserArea26;
    ProcessWindows(23, 1, 23, ord(UserArea12Ch), ord(DialArea4));
    PutCellChar(23, 0, ModeArea2);
    PutCellChar(23, UserArea12+1, ModeArea3);
    PbFiArea := 0;
    Temp11 := byte(Arg5);
    for CallArea4 := 1 to 22 do begin
      dec(Temp11);
      if CallArea4<=10 then begin
        FidoArea18 := ProtArea41View[CallArea4].a;
      end else begin
        FidoArea18 := CnstArea15View[CallArea4].a;
      end;
      if FidoArea18 then begin
        inc(PbFiArea);
      end;
      if Temp11=0 then begin
        CallArea4 := 22;
      end;
    end;
    Temp11 := PbFiAreaValue;
    if Temp11>UserArea12 then begin
      Temp11 := byte(UserArea12Ch);
    end;
    repeat
      SetHelpTopic('PROTOCOL.HLP', '');                               { Select help for this screen. }
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      ModeArea := 1;
      ModeArea35 := 304;
      UserArea12 := PickItem(1, ord(UserArea12Ch), Temp11, ord(ModeArea38), 1, 22, 0);
      if UserArea12=304 then begin
        Value10 := Temp11;
        ModemEdUpdateProtocol;
        Temp11 := Value10;
        if GetDialogs2(PbFiAreaValue) then begin
          UserArea12 := ModemEdGetModemEd3;
        end else begin
          TermKeysUpdateTermKeys19('Not a batch protocol', 1);
        end;
      end;
    until (UserArea12=27) or (UserArea12=13);
    ModemEdUpdateProtocol;
    if UserArea12<>27 then begin
      byte(Arg5) := PbFiAreaValue;
    end;
    ModemEdGetModemEd4 := UserArea12;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;
end;


{ Allocate storage for ScrArea11. }
procedure ModemEdUpdateMemory2;

begin
  if maxavail<24000 then begin                                        { Check the largest free heap block. }
    WriteTermScr('Not enough memory for scrollback buffer', 1);
  end;
  if maxavail<longint(SetuArea20)*2+50000 then begin
    SetuArea20 := 10000;
  end;
  getmem(ScrArea11, SetuArea20);
  getmem(BaudRates, SetuArea20);
  EngArea47 := 0;
  for UserArea12 := 0 to SetuArea20-1 do begin
    PCharArray2(ScrArea11)^[UserArea12] := chr(32);
    PCharArray2(BaudRates)^[UserArea12] := KeysArea9;
  end;
end;


{ Copy data from Temp13.f to HostArea27. }
procedure ModemEdUpdateAddress(var Arg7; Arg8: byte);
var
  Letter: TByteArray1;  { letter }
  Temp12: TStr40;  { TermKeysGetTermKeys9 result }
  Num: word;
  Temp11: TByteArray2;  { temp11 }
  Value11: byte;
  Value12: byte absolute Num;
  Temp13: TFields29 absolute Temp12;
  Value13: byte absolute Temp12;

begin
  WinPickUpdateWinPick17;
  if Arg8<>0 then begin
    Temp12 := 'Select';
  end else begin
    Temp12 := 'Change';
  end;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-38, 4, char(CentreCol+39), char(19), UserArea26, UserArea28, 3, 1, UserArea27, ' '+Temp12+
  ' address ');
  UserArea76 := UserArea26;
  WriteAt(0, 13, 'Ã'+RepeatChar(196, 76)+'´');
  WindowsUpdateWindows44(14, 0, ModeArea2+RepeatChar(179, 12)+'Á');
  WindowsUpdateWindows44(37, 0, ModeArea2+RepeatChar(179, 12)+'Á');
  WriteColourAt(2, 14, UserArea28, FileArea29+' = Main address (SPACE to select)');
  for Num := 1 to 12 do begin
    WriteColourAt(2, Value12, UserArea28, 'Address '+NumberField(Num, 2));
    WriteColourAt(16, Value12, SetuArea17, TermKeysGetTermKeys9(CnstArea19View[Num].a));
    WriteAt(39, Value12, CnstArea20View[Num]);
  end;
  ColourRect(11, 1, 11, 10, ord(ModeArea37));
  if Arg8<>0 then begin
    { Display the text with its screen attribute. }
    WriteColourAt(67, 13, UserArea26, HostArea4+' E Edit '+HostArea3);
    ColourRect(68, 13, 75, 13, ord(UserArea27));
  end;
  Value11 := byte(Arg7);
  repeat
    for Num := 1 to 12 do begin
      if FidoArea37=Num then begin
        WriteColourAt(1, Value12, ModeArea37, FileArea29);
      end else begin
        WriteColourAt(1, Value12, UserArea28, ' ');
      end;
    end;
    SetHelpTopic('POINTSYS.HLP', '^hMain address^n');                 { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    ModeArea := 1;
    ModeArea35Count := 2097221;
    Temp12 := '1234567890';
    move(Temp13.f, HostArea27, Value13);
    LastKey := PickItem(1, 12, Value11, ord(ModeArea38), 1, 13, 0);
    if LastKey=32 then begin
      byte(Arg7) := Value11;
    end else if (Arg8=0) and (LastKey=13) or (Arg8<>0) and (LastKey=69) then begin
      Temp12 := TermKeysGetTermKeys9(CnstArea19View[Value11].a);
      { Check the keyboard input. }
      LastKey := WinPickGetWinPick22(16, Value11, SetuArea17, char(SetuArea18), 20, Temp12, WinPArea+[46..47, 58]);
      if LastKey<>27 then begin
        ClearTermKeys(Temp12, CnstArea19View2[Value11].a);
        WriteColourAt(16, Value11, SetuArea17, PadRight(TermKeysGetTermKeys9(CnstArea19View[Value11].a), 20));
      end;
      if LastKey<>27 then begin
        LastKey := WinPickGetWinPick22(39, Value11, SetuArea17, char(SetuArea18), 35, CnstArea20View[Value11], SetuArea);
      end;
      LastKey := 0;
    end;
    { Check the keyboard input. }
    if (Arg8=0) and (LastKey=32) or (Arg8<>0) and (LastKey=13) then begin
      if Arg8<>0 then begin
        byte(Arg7) := Value11;
      end;
      if (CnstArea21View[byte(Arg7)].a=0) and (CnstArea22View[byte(Arg7)].a=0) then begin
        TermKeysUpdateTermKeys19('Warning zero address selected, disconnects possible', 1);
      end;
      LastKey := 13;
    end;
  until (LastKey=27) or (LastKey=13) and (Arg8<>0);
  CloseWindow;
  WinPickUpdateWinPick18;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


{ Test Arg8=0 before continuing. }
function ModemEdGetModemEd2(Arg8: byte): string;

begin
  if Arg8=0 then begin
    ModemEdGetModemEd2 := 'Use wildcards';
  end else begin
    ModemEdGetModemEd2 := CnstArea23View[Arg8];
  end;
end;


{ Update UserArea76, CallArea4, FileArea19 and call WinPickUpdateWinPick17. }
procedure ModemEdUpdateDownload2(var Arg8);

begin
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(ord(ScreenCols)-58, 8, char(ord(ScreenCols)-1-1), char(18), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Download paths ');
  UserArea76 := UserArea26;
  WriteAt(4, 0, ModeArea2);
  WriteAt(4, 10, ModeArea3);
  ProcessWindows(4, 1, 4, 9, ord(DialArea4));
  WriteColourAt(46, 10, UserArea26, HostArea4+' E Edit '+HostArea3);
  ColourRect(47, 10, 54, 10, ord(UserArea27));
  UserArea76 := UserArea28;
  WriteColourAt(2, 1, ModeArea37, 'W');
  WriteColourAt(6, 1, SetuArea17, 'Use wildcards');
  for CallArea4 := 1 to 8 do begin
    { Display the text with its screen attribute. }
    WriteColourAt(2, CallArea4+1, ModeArea37, LongStr(CallArea4));
    WriteColourAt(6, CallArea4+1, SetuArea17, CnstArea23View[CallArea4]);
  end;
  FileArea19 := char(byte(Arg8)+1);
  repeat
    HostArea27 := 87;
    for CallArea4 := 1 to 8 do begin
      CnstArea3View[CallArea4+1] := char(CallArea4+48);
    end;
    SetHelpTopic('FILEPATH.HLP', '^hDownload manager^n');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    ModeArea := 1;
    ModeArea35 := 69;
    { Check the keyboard input. }
    LastKey := PickItem(1, 9, FileArea19, ord(ModeArea38), 1, 3, 0);
    if LastKey<>27 then begin
      if LastKey=69 then begin
        if FileArea19>#1 then begin
          repeat
            SetuArea8 := 1;
            UserArea12 := WinPickGetWinPick22(6, ord(FileArea19), SetuArea17, char(SetuArea18), 45, CnstArea23View[ord(
  FileArea19)-1], SetuArea-SetuArea2);
            SetuArea8 := 0;
            CnstArea23View[ord(FileArea19)-1] := AddBackslash(TrimChars(CnstArea23View[ord(FileArea19)-1], [32]));
            WriteColourAt(6, ord(FileArea19), SetuArea17, PadRight(CnstArea23View[ord(FileArea19)-1], 46));
          until TermScrFindDirectory(CnstArea23View[ord(FileArea19)-1]);
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end else if LastKey=13 then begin
        byte(Arg8) := ord(FileArea19)-1;
      end;
    end;
  until (LastKey=13) or (LastKey=27);
  LastKey := 0;
  CloseWindow;
  WinPickUpdateWinPick18;
end;


{ Update UserArea76, CallArea4, ModeArea and call WinPickUpdateWinPick17. }
function ModemEdGetSend(var Arg7; Arg8: byte): word;
var
  Value8: byte;

begin
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(6, 3, char(75), char(14), UserArea26, UserArea28, 3, 1, UserArea27, ' Select init string ');
  UserArea76 := UserArea26;
  ProcessWindows(15, 1, 15, 10, ord(DialArea4));
  WriteAt(15, 0, ModeArea2);
  WriteAt(15, 11, ModeArea3);
  if Arg8<>0 then begin
    WriteColourAt(20, 11, UserArea26, HostArea4+' S Send all strings   Press Space to edit '+HostArea3);
    ColourRect(21, 11, 62, 11, ord(UserArea27));
  end else begin
    WriteColourAt(46, 11, UserArea26, HostArea4+' Press Space to edit '+HostArea3);
    ColourRect(47, 11, 67, 11, ord(UserArea27));
  end;
  for CallArea4 := 1 to 10 do begin
    { Display the text with its screen attribute. }
    WriteColourAt(2, ord(CallArea4Ch), UserArea28, CnstArea24View[CallArea4].a);
    WriteColourAt(17, ord(CallArea4Ch), SetuArea17, StarArea44View[CallArea4]);
  end;
  Value8 := byte(Arg7);
  repeat
    ModeArea := 1;
    ModeArea35 := 32;
    SetuArea15Word := 69;
    if Arg8<>0 then begin
      HypeArea2 := 83;
    end;
    SetHelpTopic('MODEMDIA.HLP', '^hInit strings^n');                 { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 10, Value8, ord(ModeArea38), 1, 14, 0);
    if LastKey=13 then begin
      byte(Arg7) := Value8;
    end else if (LastKey=32) or (LastKey=69) then begin
      LastKey := WinPickGetWinPick22(17, Value8, SetuArea17, char(SetuArea18), 50, StarArea44View2[Value8].a, SetuArea);
      LastKey := 0;
    end;
  until (LastKey=27) or ((LastKey=13) or (GetWinPick10(LastKey)=83));
  CloseWindow;
  WinPickUpdateWinPick18;
  ModemEdGetSend := LastKey;                                          { Check the keyboard input. }
  LastKey := 0;
end;


{ Copy data from HostArea11 to HostArea27. }
procedure ModemEdUpdateSetup2;
var
  Letter: char;  { letter }

begin
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(3, 3, char(76), char(14), UserArea26, UserArea28, 3, 1, UserArea27, ' Nodelist setup ');
  UserArea76 := UserArea26;
  ProcessWindows(18, 1, 18, 10, ord(DialArea4));
  WriteAt(18, 0, ModeArea2);
  WriteAt(18, 11, ModeArea3);
  WriteColourAt(20, 10, UserArea28, FileArea29+' Nodelist in use, SPACE to enable/disable');
  for CallArea4 := 1 to 8 do begin
    if CnstArea25View[CallArea4].a then begin
      Letter := FileArea29;
    end else begin
      Letter := chr(32);
    end;
    WriteColourAt(2, ord(CallArea4Ch), ModeArea37, Letter);           { Display the text with its screen attribute. }
    WriteColourAt(4, ord(CallArea4Ch), UserArea28, 'Nodelist '+LongStr(CallArea4));
    WriteColourAt(20, ord(CallArea4Ch), SetuArea17, CnstArea26View[CallArea4].a);
  end;
  ColourRect(13, 1, 13, 8, ord(ModeArea37));
  repeat
    HelpArea := 'Raw nodelist/pointlist. If wildcards used, then latest (date) will be used. (*=nnn,eg:123)';
    HelpArea2 := 'Alternate nodelist - use this if you have a secondary nodelist, wildcards ok';
    for CallArea4 := 3 to 8 do begin
      CnstArea27View[CallArea4] := 'Alternate nodelist';
    end;
    SetHelpTopic('POINTSYS.HLP', '');                                 { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    ModeArea := 1;
    ModeArea35 := 32;
    PbFiArea2 := '12345678';
    move(HostArea11, HostArea27, ord(PbFiArea2Ch));
    LastKey := PickItem(1, 8, ModeArea53, ord(ModeArea38), 1, 17, 0);
    if LastKey=32 then begin
      CnstArea25View[ModeArea53].a := not CnstArea25View[ModeArea53].a;
      if CnstArea25View[ModeArea53].a then begin
        Letter := FileArea29;
      end else begin
        Letter := chr(32);
      end;
      WriteColourAt(2, ModeArea53, ModeArea37, Letter);               { Display the text with its screen attribute. }
    end else if LastKey=13 then begin
      SetuArea8 := 1;
      UserArea12 := GetTermEng3(20, ModeArea53, 45, CnstArea26View[ModeArea53].a);
      SetuArea8 := 0;
      LastKey := 0;
      if CnstArea26View2[ModeArea53].a<>0 then begin
        FindFirst(CnstArea26View[ModeArea53].a, 32, PbSeArea408);
        if DosStatus<>0 then begin
          TermKeysUpdateTermKeys19('Nodelist not found', 1);
        end;
      end;
    end;
  until LastKey=27;                                                   { Check the keyboard input. }
  CloseWindow;
  WinPickUpdateWinPick18;
  LastKey := 0;
end;

end.
