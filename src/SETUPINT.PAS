{ International settings and keyboard options. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit SetupIntl;
interface
uses Imports;
procedure SetupIntlUpdateSetupIntl15;
implementation

{ Copy data from ModeArea13 to Temp6. }
procedure SetupIntlUpdateSetupIntl15;
var
  Addr: pointer;  { addr }
  Temp: TByteArray256;  { temp }
  Idx: integer;
  Idx2: integer;
  Letter: char;  { letter }
  Temp2: TByteArray1;  { temp2 }
  Temp3: TStr79;  { temp3 }
  Value: byte;
  Value2: byte;
  Value3: byte;
  Value4: byte;
  Value5: byte;
  Value6: byte;
  Value7: byte;
  Temp4: TByteArray1;  { temp4 }
  Temp5: TStr79;  { temp5 }
  Total: longint;  { total }
  Total2: longint;  { total2 }
  Temp6: TByteArray26;  { temp6 }
  Temp7: TByteArray1;  { temp7 }
  Value8: byte;
  Temp8: text absolute Temp;
  Value9: byte absolute Idx2;

  { Fill the buffer at Temp11.f. }
  procedure SetupIntlUpdateSetupIntl10;
  var
    Temp9: TByteArray26;  { temp9 }
    Temp10: TStr79;  { temp10 }
    Temp11: TFields absolute Temp9;
    Temp12: TFields2 absolute Temp9;
    Temp13: TFields3 absolute Temp9;

    { Fill the buffer at Temp11.f. }
    function ClearColor(Arg12: byte): string;

    begin
      case Arg12 of
        1: begin
          ClearColor := 'TERMINAT.HLP';
        end;
        2: begin
          ClearColor := 'MAINCONF.HLP';
        end;
        3: begin
          ClearColor := 'SCRCOLOR.HLP';
        end;
        4: begin
          ClearColor := 'COMMUNIC.HLP';
        end;
        5: begin
          ClearColor := 'GENERALM.HLP';
        end;
        6: begin
          ClearColor := 'TOGGLESM.HLP';
        end;
        7: begin
          ClearColor := 'MODEMDIA.HLP';
        end;
        8: begin
          ClearColor := 'FILEPATH.HLP';
        end;
        9: begin
          ClearColor := 'PROTOCOL.HLP';
        end;
        10: begin
          ClearColor := 'EMULATIO.HLP';
        end;
        11: begin
          ClearColor := 'HOSTSETT.HLP';
        end;
        12: begin
          ClearColor := 'LOGINSCR.HLP';
        end;
        13: begin
          ClearColor := 'USERSSET.HLP';
        end;
        14: begin
          ClearColor := 'POINTSYS.HLP';
        end;
        15: begin
          ClearColor := 'COSTMANA.HLP';
        end;
        16: begin
          ClearColor := 'PHONEBOO.HLP';
        end;
        17: begin
          ClearColor := 'FILETAGG.HLP';
        end;
        18: begin
          ClearColor := 'FILEMANA.HLP';
        end;
        19: begin
          ClearColor := 'CDROMPLA.HLP';
        end;
        20: begin
          ClearColor := 'FAXMANAG.HLP';
        end;
        21: begin
          ClearColor := 'PRSCRIPT.HLP';
        end;
        22: begin
          ClearColor := 'INTERNAT.HLP';
        end;
        23: begin
          ClearColor := 'ENDOFMAN.HLP';
        end;
        24: begin
          ClearColor := 'TERMINAT.DOC';
        end;
      end;
    end;


  begin
    if (SetuArea95=0) or (SetuArea96<>92) and (SetuArea97<>58) then begin
      Temp10 := StarArea19+SetuArea95View;
    end else begin
      Temp10 := SetuArea95View;
    end;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-30, 1, char(CentreCol+30), char(25), ProtArea10, NodeArea11, 3, 0, char(0), '');
    fillchar(Temp11.f, 24, 0);
    WriteColourAt(1, 0, ProtArea10, HostArea4+RepeatChar(32, 57)+HostArea3);
    WriteAt(1, 24, HostArea4+RepeatChar(32, 57)+HostArea3);
    WriteColourAt(2, 0, ScrArea17, ' Description                  Helpfile       Found  Size');
    UserArea76 := NodeArea11;
    WriteAt(3, 1, 'Terminal mode');
    WriteAt(3, 2, 'Terminate configuration');
    WriteAt(3, 3, 'Screen and Colors');
    WriteAt(3, 4, 'Communications');
    WriteAt(3, 5, 'General options');
    WriteAt(3, 6, 'Toggles');
    WriteAt(3, 7, 'Modem and dialing');
    WriteAt(3, 8, 'Filenames and paths');
    WriteAt(3, 9, 'Protocols');
    WriteAt(3, 10, 'Emulations');
    WriteAt(3, 11, 'Host mode');
    WriteAt(3, 12, 'Auto login');
    WriteAt(3, 13, 'Users / IEMSI setup');
    WriteAt(3, 14, 'The Pointsystem');
    WriteAt(3, 15, 'Cost management');
    WriteAt(3, 16, 'The Phonebook');
    WriteAt(3, 17, 'File tagging and tagmenu');
    WriteAt(3, 18, 'The Filemanager');
    WriteAt(3, 19, 'CD audio player');
    WriteAt(3, 20, 'The Fax Manager');
    WriteAt(3, 21, 'PreScription language');
    WriteAt(3, 22, 'International information');
    WriteAt(3, 23, 'End of manual / Credits');
    WriteAt(3, 24, 'View compiled manual');
    UserArea12 := 0;
    for CallArea4 := 1 to 24 do begin
      WriteAt(32, ord(CallArea4Ch), ClearColor(ord(CallArea4Ch)));
      { Start the directory search. }
      FindFirst(Temp10+ClearColor(ord(CallArea4Ch)), 32, PbSeArea408);
      WriteAt(48, ord(CallArea4Ch), YesNo(DosStatus=0));
      Temp12.f[CallArea4] := DosStatus=0;
      if DosStatus=0 then begin
        inc(UserArea12);
        WriteAt(54, ord(CallArea4Ch), NumberField(NodeArea16 div 1024, 3)+'k');
      end;
    end;
    if UserArea12=0 then begin
      TermKeysUpdateTermKeys19('No help files available in '+Temp10, 1);
      ScreSaveGetScreSave;
      LastKey := 0;                                                   { Check the keyboard input. }
    end else begin
      Temp13.f := 1;
      while (Temp13.f<24) and ((ClearColor(Temp13.f)<>SetuArea3) and Temp12.f[Temp13.f]) do begin
        inc(Temp13.f);
      end;
      if Temp13.f=24 then begin
        Temp13.f := 1;
      end;
      repeat
        SetuArea9 := 0;
        for CallArea4 := 1 to 24 do begin
          CnstArea2View[CallArea4] := Temp12.f[CallArea4];
        end;
        ModeArea := 1;
        ModeArea35 := 315;
        { Check the keyboard input. }
        LastKey := PickItem(1, 24, Temp13.f, ord(ModeArea38), 32, 43, 2);
        if LastKey=315 then begin
          OpenWindow(CentreCol-17, 5, char(CentreCol+17), char(15), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Color codes in helpfiles ');
          WriteAt(2, 2, '^n   Normal text color');
          ColourRect(7, 2, 32, 2, ord(UserArea28));
          WriteAt(2, 3, '^h   Highlighted text color');
          ColourRect(7, 3, 32, 3, ord(SetuArea17));
          WriteAt(2, 4, '^b   Bold text color');
          ColourRect(7, 4, 32, 4, ord(ModeArea37));
          WriteAt(2, 5, '^r   Menu bar color');
          ColourRect(7, 5, 32, 5, ord(ModeArea38));
          WriteAt(2, 6, '^m   Menu color');
          ColourRect(7, 6, 32, 6, ord(UserArea26));
          WriteAt(2, 7, '^t   Menu head color');
          ColourRect(7, 7, 32, 7, ord(UserArea27));
          WriteAt(2, 8, '^f   Toggle flash/blink');
          ColourRect(7, 8, 32, 8, ord(UserArea28) or 128);
          ScreSaveGetScreSave;
          CloseWindow;
          LastKey := 0;                                               { Check the keyboard input. }
        end else if LastKey<>27 then begin
          if Temp13.f=24 then begin
            ReportDialogsList(Temp10+ClearColor(Temp13.f), 0);
            LastKey := 0;
          end else begin
            SetHelpTopic(ClearColor(Temp13.f), '');
            LastKey := 76;
          end;
        end;
      until ((Temp13.f<>24) or (LastKey=27)) and (LastKey<>0);        { Check the keyboard input. }
      if LastKey<>76 then begin
        LastKey := 0;
      end;
    end;
    CloseWindow;
  end;


  { Call ColourRect and UpdateOpCrt5. }
  procedure SetupIntlUpdateSetupIntl11;
  var
    Num: integer;
    Value10: integer;

  begin
    ColourRect(1, SetuArea7, 78, SetuArea7, ord(ModeArea38));
    UpdateOpCrt5(1, SetuArea7);
    UserArea76 := UserArea26;
    ProcessWindows(79, 2, 79, Idx2-1, 177);
    Num := Idx2-1-1;
    if Idx div 10<>0 then begin
      Value10 := 10*SetuArea6 div (Idx div 10)*Num div 100;
    end else begin
      Value10 := 1;
    end;
    if Num-1<Value10 then begin
      Value10 := Num-1;
    end;
    PutCellChar(79, Value10+1+1, char(254));
    { Display the text with its screen attribute. }
    WriteColourAt(55, ord(ScreenRows)-1, UserArea27, NumberField(SetuArea6, 4));
  end;


  { Call WriteColourAt. }
  procedure SetupIntlUpdateSetupIntl2(Arg13: word; Arg14: word);
  var
    Value11: byte;
    Num: byte;
    Value12: byte;
    Value10: byte;
    ArgView: byte absolute Arg13;

  begin
    Letter := PItems2(Addr)^[Arg14].a;
    Value11 := pos('^', PString(PFields6(Addr)^.f[Arg14].a)^);        { Locate the text in the string. }
    if (Value11=0) or (Value11<>0) and not (PCharArray2(PFields6(Addr)^.f[Arg14].a)^[Value11+1] in ['b', 'f', 'h',
  'm'..'n', 'r', 't']) then begin
      WriteColourAt(1, ArgView, Letter, PadRight(copy(PString(PFields6(Addr)^.f[Arg14].a)^, 1, 78), 78));
    end else begin
      Num := 0;
      Value12 := 0;
      Value10 := PByte(PFields6(Addr)^.f[Arg14].a)^;
      while (Num<Value10) and (Value12<78) do begin
        inc(Num);
        if (PCharArray2(PFields6(Addr)^.f[Arg14].a)^[Num]='^') and (PCharArray2(PFields6(Addr)^.f[Arg14].a)^[Num+1] in
  ['b', 'f', 'h', 'm'..'n', 'r',
    't']) then begin
          case PCharArray2(PFields6(Addr)^.f[Arg14].a)^[Num+1] of
            #110: begin
              Letter := UserArea28;
            end;
            #109: begin
              Letter := UserArea26;
            end;
            #104: begin
              Letter := SetuArea17;
            end;
            #98: begin
              Letter := ModeArea37;
            end;
            #116: begin
              Letter := UserArea27;
            end;
            #114: begin
              Letter := ModeArea38;
            end;
            #102: begin
              Letter := char(ord(Letter) xor 128);
            end;
          end;
          inc(Num);
        end else begin
          inc(Value12);
          { Display the text with its screen attribute. }
          WriteColourAt(Value12, ArgView, Letter, PCharArray2(PFields6(Addr)^.f[Arg14].a)^[Num]);
        end;
      end;
      WriteColourAt(Value12+1, ArgView, UserArea28, RepeatChar(32, 78-Value12));
    end;
  end;


  { Call SetupIntlUpdateSetupIntl2 and WindowsUpdateWindows43. }
  procedure SetupIntlUpdateSetupIntl12(Arg14: byte);

  begin
    if Idx<=Idx2 then begin
      for CallArea4 := 1 to Idx do begin
        SetupIntlUpdateSetupIntl2(CallArea4, CallArea4);
      end;
      for CallArea4 := Idx+1 to Idx2 do begin
        WindowsUpdateWindows43(char(1), CallArea4Ch, char(79), CallArea4Ch, char(3), 32);
      end;
    end else begin
      for CallArea4 := 1 to Idx2 do begin
        if Idx>=SetuArea6-SetuArea7Index+CallArea4 then begin
          SetupIntlUpdateSetupIntl2(CallArea4, SetuArea6-SetuArea7Index+CallArea4);
        end else begin
          WindowsUpdateWindows43(char(1), CallArea4Ch, char(79), CallArea4Ch, char(3), 32);
        end;
      end;
    end;
    if Arg14<>0 then begin
      SetupIntlUpdateSetupIntl11;
    end;
  end;


  { Call SetupIntlUpdateSetupIntl2 and SetupIntlUpdateSetupIntl11. }
  procedure SetupIntlUpdateSetupIntl13;
  var
    Num: TByteArray2;

  begin
    if SetuArea7Index>1 then begin
      SetupIntlUpdateSetupIntl2(SetuArea7Index, SetuArea6);
      dec(SetuArea7Index);
      dec(SetuArea6);
      SetupIntlUpdateSetupIntl11;
    end else if SetuArea6>1 then begin
      SetupIntlUpdateSetupIntl2(SetuArea7Index, SetuArea6);
      DispatchWindows(2, 1, 1, 78, ord(ScreenRows)-1-1, 1, ord(UserArea28));
      dec(SetuArea6);
      SetupIntlUpdateSetupIntl2(SetuArea7Index, SetuArea6);
      SetupIntlUpdateSetupIntl11;
    end;
  end;


  { Call SetupIntlUpdateSetupIntl2 and SetupIntlUpdateSetupIntl11. }
  procedure SetupIntlUpdateSetupIntl14;
  var
    Num: TByteArray2;

  begin
    if SetuArea6<Idx then begin
      if SetuArea7Index<Idx2 then begin
        SetupIntlUpdateSetupIntl2(SetuArea7Index, SetuArea6);
        inc(SetuArea7Index);
        inc(SetuArea6);
        SetupIntlUpdateSetupIntl11;
      end else begin
        SetupIntlUpdateSetupIntl2(SetuArea7Index, SetuArea6);
        DispatchWindows(1, 1, 1, 78, ord(ScreenRows)-1-1, 1, ord(UserArea28));
        inc(SetuArea6);
        SetupIntlUpdateSetupIntl2(SetuArea7Index, SetuArea6);
        SetupIntlUpdateSetupIntl11;
      end;
    end;
  end;


  { Update Idx and call freemem. }
  procedure SetupIntlUpdateSetupIntl6;
  var
    Num: word;

  begin
    for Num := 1 to Idx do begin
      { Return the work area to the heap. }
      freemem(PFields6(Addr)^.f[Num].a, PByte(PFields6(Addr)^.f[Num].a)^+1);
    end;
    Idx := 0;
  end;


  { Dispatch on Arg14. }
  function GetSetupIntl(Arg14: byte): byte;

  begin
    case Arg14 of
      181: begin
        GetSetupIntl := 180;
      end;
      182: begin
        GetSetupIntl := 180;
      end;
      183: begin
        GetSetupIntl := 191;
      end;
      184: begin
        GetSetupIntl := 191;
      end;
      185: begin
        GetSetupIntl := 180;
      end;
      186: begin
        GetSetupIntl := 179;
      end;
      187: begin
        GetSetupIntl := 191;
      end;
      188: begin
        GetSetupIntl := 217;
      end;
      189: begin
        GetSetupIntl := 217;
      end;
      190: begin
        GetSetupIntl := 217;
      end;
      198: begin
        GetSetupIntl := 195;
      end;
      199: begin
        GetSetupIntl := 195;
      end;
      200: begin
        GetSetupIntl := 192;
      end;
      201: begin
        GetSetupIntl := 218;
      end;
      202: begin
        GetSetupIntl := 193;
      end;
      203: begin
        GetSetupIntl := 194;
      end;
      204: begin
        GetSetupIntl := 195;
      end;
      205: begin
        GetSetupIntl := 196;
      end;
      206: begin
        GetSetupIntl := 197;
      end;
      207: begin
        GetSetupIntl := 193;
      end;
      208: begin
        GetSetupIntl := 193;
      end;
      209: begin
        GetSetupIntl := 194;
      end;
      210: begin
        GetSetupIntl := 194;
      end;
      211: begin
        GetSetupIntl := 192;
      end;
      212: begin
        GetSetupIntl := 192;
      end;
      213: begin
        GetSetupIntl := 218;
      end;
      214: begin
        GetSetupIntl := 218;
      end;
      215: begin
        GetSetupIntl := 197;
      end;
      216: begin
        GetSetupIntl := 197;
      end;
      221: begin
        GetSetupIntl := 219;
      end;
      222: begin
        GetSetupIntl := 219;
      end;
      249: begin
        GetSetupIntl := 250;
      end;
    else
      GetSetupIntl := Arg14;
    end;
  end;


  { Call TByteArray2. }
  procedure SetupIntlUpdateSetupIntl7(var Arg13; Arg14: word);
  var
    Value11: byte;

  begin
    for Value11 := 1 to byte(Arg13) do begin
      TByteArray2(Arg13)[Value11] := GetSetupIntl(TByteArray2(Arg13)[Value11]);
    end;
  end;


  { Associate a path with Temp8. }
  function SetupIntlSetHelp: boolean;
  var
    Num: TByteArray1;
    Temp14: string;  { argument to readln }
    Value13: byte absolute Temp14;

  begin
    SetupIntlSetHelp := false;
    Idx := 0;
    if (SetuArea95=0) or (SetuArea96<>92) and (SetuArea97<>58) then begin
      Temp3 := StarArea19+SetuArea95View+SetuArea3;
    end else begin
      Temp3 := SetuArea95View+SetuArea3;
    end;
    FindFirst(Temp3, 32, PbSeArea408);                                { Start the directory search. }
    if DosStatus<>0 then begin
      Temp3 := StarArea19+SetuArea3;
    end;
    assign(Temp8, Temp3);
    settextbuf(Temp8, FidoArea43, 4096);
    reset(Temp8);
    if ioresult=0 then begin
      Letter := UserArea28;
      TermKeysUpdateTermKeys18('Loading helpfile');
      { Check for the end of the file. }
      while not eof(Temp8) and ((Idx<2000) and (maxavail>10000)) do begin
        inc(Idx);
        readln(Temp8, Temp14);
        if (PbSeArea5=850) or (UserArea41<>0) then begin
          SetupIntlUpdateSetupIntl7(Temp14, 255);
        end;
        getmem(PFields6(Addr)^.f[Idx].a, Value13+1);
        PString(PFields6(Addr)^.f[Idx].a)^ := Temp14;
        CallArea4 := pos(#12, PString(PFields6(Addr)^.f[Idx].a)^);
        if CallArea4<>0 then begin
          { Remove characters from the string. }
          delete(PString(PFields6(Addr)^.f[Idx].a)^, CallArea4, 1);
        end;
        PItems2(Addr)^[Idx].a := Letter;
        if pos('^', PString(PFields6(Addr)^.f[Idx].a)^)<>0 then begin
          Value := GetStrUtil12('^h', PString(PFields6(Addr)^.f[Idx].a)^);
          Value2 := GetStrUtil12('^n', PString(PFields6(Addr)^.f[Idx].a)^);
          Value3 := GetStrUtil12('^b', PString(PFields6(Addr)^.f[Idx].a)^);
          Value4 := GetStrUtil12('^t', PString(PFields6(Addr)^.f[Idx].a)^);
          Value5 := GetStrUtil12('^m', PString(PFields6(Addr)^.f[Idx].a)^);
          Value6 := GetStrUtil12('^r', PString(PFields6(Addr)^.f[Idx].a)^);
          Value7 := GetStrUtil12('^f', PString(PFields6(Addr)^.f[Idx].a)^);
          if (Value>Value3) and ((Value>Value2) and ((Value>Value4) and ((Value>Value5) and ((Value>Value6) and (
    Value>Value7))))) then begin
            Letter := SetuArea17;
          end else if (Value3>Value) and ((Value3>Value2) and ((Value3>Value4) and ((Value3>Value5) and ((Value3>Value6)
  and (
    Value3>Value7))))) then begin
            Letter := ModeArea37;
          end else if (Value2>Value) and ((Value2>Value3) and ((Value2>Value4) and ((Value2>Value5) and ((Value2>Value6)
  and (
    Value2>Value7))))) then begin
            Letter := UserArea28;
          end else if (Value4>Value) and ((Value4>Value3) and ((Value4>Value2) and ((Value4>Value5) and ((Value4>Value6)
  and (
    Value4>Value7))))) then begin
            Letter := UserArea27;
          end else if (Value5>Value) and ((Value5>Value3) and ((Value5>Value4) and ((Value5>Value2) and ((Value5>Value6)
  and (
    Value5>Value7))))) then begin
            Letter := UserArea26;
          end else if (Value6>Value) and ((Value6>Value3) and ((Value6>Value4) and ((Value6>Value2) and ((Value6>Value5)
  and (
    Value6>Value7))))) then begin
            Letter := ModeArea38;
          end else if (Value7>Value) and ((Value7>Value3) and ((Value7>Value4) and ((Value7>Value2) and ((Value7>Value5)
  and (
    Value7>Value6))))) then begin
            Letter := char(ord(Letter) xor 128);
          end;
        end;
      end;
      CloseWindow;
      if maxavail<=10000 then begin                                   { Check the largest free heap block. }
        TermKeysUpdateTermKeys19('Not enough memory, entire help not loaded', 1);
      end else if not eof(Temp8) then begin
        TermKeysUpdateTermKeys19('Help file to big, max '+LongStr(2000)+' lines', 1);
      end;
      close(Temp8);
      NodeArea8 := ioresult;
      if Idx=0 then begin
        TermKeysUpdateTermKeys19('Empty helpfile : '+SetuArea3, 1);
      end else begin
        SetupIntlSetHelp := true;
      end;
    end else begin
      TermKeysUpdateTermKeys19('Could not open helpfile : '+SetuArea3, 1);
    end;
  end;


  { Update SetuArea11, SetuArea6, FidoArea18 and call SetupIntlUpdateSetupIntl12. }
  function SetupIntlGetSetupIntl: boolean;

  begin
    SetupIntlGetSetupIntl := false;
    SetuArea11 := UpdateApmiApmo4(SetuArea11);
    inc(SetuArea6);
    if SetuArea6>Idx then begin
      SetuArea6 := Idx;
    end;
    FidoArea18 := false;
    if SetuArea11Value<>0 then begin
      for CallArea4 := SetuArea6 to Idx do begin
        { Locate the text in the string. }
        if pos(SetuArea11, UpdateApmiApmo4(PString(PFields6(Addr)^.f[CallArea4].a)^))<>0 then begin
          SetuArea6 := CallArea4;
          CallArea4 := Idx;
          FidoArea18 := true;
        end;
      end;
    end;
    if SetuArea5<>0 then begin
      for CallArea4 := SetuArea6+1 to Idx do begin
        if pos(SetuArea5View, UpdateApmiApmo4(PString(PFields6(Addr)^.f[CallArea4].a)^))<>0 then begin
          SetuArea6 := CallArea4;
          CallArea4 := Idx;
          FidoArea18 := true;
        end;
      end;
    end;
    if FidoArea18 then begin
      SetupIntlGetSetupIntl := true;
      if Idx<=Idx2 then begin
        SetuArea7Index := SetuArea6;
      end else if Idx-SetuArea6>=Idx2 then begin
        SetuArea7Index := 1;
      end else begin
        SetuArea7Index := Idx2-(Idx-SetuArea6);
      end;
      SetupIntlUpdateSetupIntl12(1);
    end else begin
      dec(SetuArea6);
    end;
  end;


  { Call delete. }
  procedure SetupIntlUpdateSetupIntl8(var Arg13; Arg14: word);

  begin
    while pos('^b', string(Arg13))<>0 do begin                        { Locate the text in the string. }
      delete(string(Arg13), pos('^b', string(Arg13)), 2);
    end;
    while pos('^n', string(Arg13))<>0 do begin
      delete(string(Arg13), pos('^n', string(Arg13)), 2);
    end;
    while pos('^h', string(Arg13))<>0 do begin
      delete(string(Arg13), pos('^h', string(Arg13)), 2);
    end;
    while pos('^t', string(Arg13))<>0 do begin
      delete(string(Arg13), pos('^t', string(Arg13)), 2);             { Remove characters from the string. }
    end;
    while pos('^m', string(Arg13))<>0 do begin
      delete(string(Arg13), pos('^m', string(Arg13)), 2);
    end;
    while pos('^r', string(Arg13))<>0 do begin
      delete(string(Arg13), pos('^r', string(Arg13)), 2);
    end;
    while pos('^f', string(Arg13))<>0 do begin
      delete(string(Arg13), pos('^f', string(Arg13)), 2);
    end;
    while pos(#12, string(Arg13))<>0 do begin                         { Locate the text in the string. }
      delete(string(Arg13), pos(#12, string(Arg13)), 1);
    end;
  end;


  { Update NodeArea8, LastKey and call TermKeysUpdateTermKeys18. }
  function SetupIntlWriteKey(var Arg15; Arg14: string): boolean;

  begin
    SetupIntlWriteKey := true;
    writeln(text(Arg15), Arg14);                                      { Finish the output line. }
    NodeArea8 := ioresult;
    if NodeArea8=159 then begin
      TermKeysUpdateTermKeys18('OUT OF PAPER, PRESS ANY KEY TO CONTINUE, ESC TO ABORT');
      LastKey := ScreSaveGetScreSave;
      CloseWindow;
      if LastKey=27 then begin
        SetupIntlWriteKey := false;
      end;
    end;
  end;


  { Write "Print help". }
  procedure SetPrint;
  var
    Num: word;
    Temp14: TByteArray256;  { argument to SetupIntlWriteKey }
    Temp15: TByteArray1;  { temp15 }
    Temp16: TStr20;  { argument to TermKeysGetTermKeys30 }
    Idx3: integer;
    Num2: word;
    Temp17: string;  { PString result }
    Value14: byte absolute Num;
    Temp18: text absolute Temp14;  { file used by SetPrint }

  begin
    Num := ord(ShowDialogs2('Print help    ', 'Print only page', 'Print help file', 'Exit', 0, 1));
    LastKey := 0;                                                     { Check the keyboard input. }
    case Value14 of
      0, 3: begin
        exit;
      end;
    end;
    Temp16 := 'PRN';
    UserArea12 := TermKeysGetTermKeys30(Temp16, 'Printer', 20, SetuArea);
    if UserArea12<>27 then begin
      assign(Temp18, Temp16);
      LastKey := 0;                                                   { Check the keyboard input. }
      repeat
        rewrite(Temp18);
        NodeArea8 := ioresult;
        if (NodeArea8<>0) and not ConfirmChoice('Printer not online, try again ?', 0, 0) then begin
          exit;
        end;
      until NodeArea8=0;
      if Num=2 then begin
        Idx3 := 1;
        Num2 := Idx;
      end else begin
        Idx3 := SetuArea6-SetuArea7Index+1;
        if Idx3<1 then begin
          Idx3 := 1;
        end;
        Num2 := Idx3+Idx2-1;
      end;
      if SetupIntlWriteKey(Temp14, 'File: '+SetuArea3+', Lines '+LongStr(Idx3)+'-'+LongStr(integer(Num2))+#13#10+
    RepeatChar(196, 34)+#13#10) then begin
        TermKeysUpdateTermKeys18('Printing');
        for Num := Idx3 to Num2 do begin
          Temp17 := PString(PFields6(Addr)^.f[Num].a)^;
          SetupIntlUpdateSetupIntl8(Temp17, 255);
          if not SetupIntlWriteKey(Temp14, Temp17) then begin
            break;
          end;
        end;
        CloseWindow;
        writeln(Temp18, chr(12));                                     { Finish the output line. }
        NodeArea8 := ioresult;
      end;
      close(Temp18);
      NodeArea8 := ioresult;
    end;
  end;


  { Allocate storage for Addr. }
  procedure SetupIntlUpdateFind;

  begin
    if memavail<14096 then begin                                      { Check available heap space. }
      TermKeysUpdateTermKeys19('Not enough memory for help', 1);
    end else begin
      getmem(Addr, 10000);
      if SetupIntlSetHelp then begin
        Idx2 := ord(ScreenRows)-1-1;
        OpenWindow(CentreCol-39, 1, char(CentreCol+40), ScreenRows, UserArea26, UserArea28, 3, 0, UserArea27, '');
        SetupIntlUpdateSetupIntl11;
        UserArea76 := UserArea26;
        Letter := UserArea28;
        PutCellChar(79, 1, char(30));
        PutCellChar(79, Value9, char(31));
        PbFiArea2 := HostArea4+' '+SetuArea3+' '+HostArea3;
        WriteAt(79-ord(PbFiArea2Ch), ord(ScreenRows)-1, PbFiArea2);
        WriteAt(2, ord(ScreenRows)-1, HostArea4+' F=Find   N=Next   E=Edit   F1,L=Load   P=Print '+HostArea3);
        WriteAt(53, ord(ScreenRows)-1, HostArea4+'      '+HostArea3);
        ColourRect(3, ord(ScreenRows)-1, 50, ord(ScreenRows)-1, ord(UserArea27));
        ColourRect(54, ord(ScreenRows)-1, 59, ord(ScreenRows)-1, ord(UserArea27));
        ColourRect(80-ord(PbFiArea2Ch), ord(ScreenRows)-1, 77, ord(ScreenRows)-1, ord(UserArea27));
        RunWindows4;
        if (SetuArea4<>0) or (SetuArea5<>0) then begin
          SetuArea6Count := 65537;
          SetuArea11 := SetuArea4View;
          if not SetupIntlGetSetupIntl then begin
            SetuArea6Count := 65537;
            SetupIntlUpdateSetupIntl12(1);
            if SetuArea4<>0 then begin
              TermKeysUpdateTermKeys19('Could not find keyword: '+SetuArea4View, 1);
            end;
          end;
        end else begin
          SetupIntlUpdateSetupIntl12(0);
          if (SetuArea6=1) and (SetuArea7Index=1) then begin
            inc(SetuArea6, Idx2-1);
            if SetuArea6>Idx then begin
              SetuArea6 := Idx;
            end;
            if Idx2<Idx then begin
              SetuArea7Index := Idx2;
            end else begin
              SetuArea7Index := Idx;
            end;
          end;
          SetupIntlUpdateSetupIntl11;
        end;
        if ScriArea=0 then begin
          SetuArea11Value := 0;
        end;
        repeat
          if WinPArea8<>0 then begin
            MouseDrvUpdateMouseDrv16;
          end;
          while not GetMouseDrv3 and not GetScreSave do begin
            ScrArea15;
            TaskEnvUpdateTaskEnv5;
          end;
          if GetScreSave then begin
            LastKey := GetWinPick10(ScreSaveGetScreSave);             { Check the keyboard input. }
          end else if GetMouseDrv then begin
            LastKey := GetMouseDrv2;
          end;
          if LastKey=60928 then begin
            LastKey := 27;
          end else if LastKey=61184 then begin
            if ord(FileArea28)<=ord(ScreenRows) shr 1 then begin
              LastKey := 329;
            end else if FileArea28<ScreenRows then begin
              LastKey := 337;                                         { Check the keyboard input. }
            end else if FileArea27<=#13 then begin
              LastKey := 70;
            end else if FileArea27<=#22 then begin
              LastKey := 78;
            end else if FileArea27<=#31 then begin
              LastKey := 69;
            end else if FileArea27<='+' then begin
              LastKey := 315;
            end else if FileArea27<='3' then begin
              LastKey := 80;                                          { Check the keyboard input. }
            end;
          end;
          if WinPArea8<>0 then begin
            MouseDrvUpdateMouseDrv17;
          end;
          StartClock(6);
          case LastKey of
            76, 315: begin
              SetupIntlUpdateSetupIntl10;
            end;
            328: begin
              SetupIntlUpdateSetupIntl13;
            end;
            336: begin
              SetupIntlUpdateSetupIntl14;
            end;
            329: begin
              if SetuArea6>1 then begin
                dec(SetuArea6, Idx2);
                if SetuArea6<1 then begin
                  SetuArea6 := 1;
                end;
                SetuArea7Index := 1;
                SetupIntlUpdateSetupIntl12(1);
              end;
            end;
            337: begin
              if SetuArea6<Idx then begin
                inc(SetuArea6, Idx2);
                if SetuArea6>Idx then begin
                  SetuArea6 := Idx;
                end;
                if Idx2<Idx then begin
                  SetuArea7Index := Idx2;
                end else begin
                  SetuArea7Index := Idx;
                end;
                SetupIntlUpdateSetupIntl12(1);
              end;
            end;
            327: begin
              if SetuArea6>1 then begin
                SetuArea6Count := 65537;
                SetupIntlUpdateSetupIntl12(1);
              end;
            end;
            335: begin
              if SetuArea6<Idx then begin
                if Idx2<Idx then begin
                  SetuArea7Index := Idx2;
                end else begin
                  SetuArea7Index := Idx;
                end;
                SetuArea6 := Idx;
                SetupIntlUpdateSetupIntl12(1);
              end;
            end;
            318, 70: begin
              SetuArea8 := 1;
              PbFiArea2 := SetuArea11;
              UserArea12 := TermKeysGetTermKeys30(PbFiArea2, 'Forward search, Enter keyword to find', 39, SetuArea);
              SetuArea11 := copy(PbFiArea2, 1, 20);                   { Extract the required part of the string. }
              SetuArea8 := 0;
              SetuArea5 := 0;
              if (UserArea12<>27) and (UserArea12<>65535) then begin
                SetupIntlGetSetupIntl;
              end;
            end;
            78: begin
              SetupIntlGetSetupIntl;
            end;
            80: begin
              SetPrint;
            end;
          end;
        { Check the keyboard input. }
        until (LastKey=27) or ((LastKey=13) or ((LastKey=32) or ((LastKey=69) or ((LastKey=76) or (LastKey=301)))));
        CloseWindow;
        SetupIntlUpdateSetupIntl6;
      end else begin
        SetupIntlUpdateSetupIntl10;
      end;
      freemem(Addr, 10000);
    end;
  end;


begin
  Value8 := SetuArea8;
  SetuArea8 := 0;
  Temp5 := SetuArea3;
  Total := ModeArea12;
  ModeArea12 := longint(@WinPickUpdateWinPick16);
  Total2 := SetuArea13;
  SetuArea13 := longint(@WinPickGetWinPick18);
  move(ModeArea13, Temp6, 25);                                        { Copy the data to the destination. }
  repeat
    SetupIntlUpdateFind;
    if LastKey=69 then begin
      ReportDialogsEditor(Temp3+GetLine(SetuArea6));
      LastKey := 69;
    end else if LastKey=76 then begin
      LastKey := 69;
    end;
  until LastKey<>69;
  LastKey := 0;                                                       { Check the keyboard input. }
  ModeArea12 := Total;
  SetuArea13 := Total2;
  SetuArea3 := Temp5;
  move(Temp6, ModeArea13, 25);
  SetuArea8 := Value8;
end;

end.
