{ Modem command strings. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ModemCfg;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunModemCfg;
implementation
uses PortCfg, TermHelp, Dialogs, TermUtil, WinPick, KeyInput, Windows, MenuFmt, StrUtil, Country;
type
  TBlock22=record case byte of 0: (f: byte); 1: (x: array[1..22] of byte) end;
  TBlock26=record case byte of 0: (f: byte); 1: (x: array[1..26] of byte) end;
  TBlock31=record case byte of 0: (f: byte); 1: (x: array[1..31] of byte) end;
  TBlock51=record case byte of 0: (f: byte); 1: (x: array[1..51] of byte) end;
  TBlock56=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TBlock562=record case byte of 0: (f: longint); 1: (x: array[1..56] of byte) end;
  TBlock563=record case byte of 0: (f: TStr20); 1: (x: array[1..56] of byte) end;
  TBlock81=record case byte of 0: (f: byte); 1: (x: array[1..81] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Buf2: array[1..802] of TBlock81);
    1: (Buf3: array[1..802] of TStr80);
    2: (Filler: array[1..1] of byte; Buf4: array[1..802] of TBlock81);
    3: (Filler2: array[1..324] of byte; Temp: string);
    4: (Filler3: array[1..405] of byte; Temp2: string);
    5: (Filler4: array[1..486] of byte; Temp3: string);
    6: (Filler5: array[1..567] of byte; Temp4: string);
    7: (Filler6: array[1..972] of byte; Temp5: string);
    8: (Filler7: array[1..1053] of byte; Temp6: string);
    9: (Filler8: array[1..1134] of byte; Temp7: string);
    10: (Filler9: array[1..1215] of byte; Temp8: string);
    11: (Filler10: array[1..1296] of byte; Temp9: string);
    12: (Filler11: array[1..1377] of byte; Temp10: string);
    13: (Filler12: array[1..1539] of byte; Temp11: string);
    14: (Filler13: array[1..1620] of byte; Temp12: string);
    15: (Filler14: array[1..1701] of byte; Temp13: string) end;
  PString=^string;
  PDataView=^TDataView;
var
  ModeBuf21Buffer: array[0..3119] of TStr20 absolute ModeBuf21;
  ModeFlagBuffer: array[0..2977] of TBlock22 absolute ModeFlag;
  ModeFlag2Buffer: array[0..2977] of TBlock22 absolute ModeFlag2;
  ConfBuf7Buffer: array[0..2519] of TBlock26 absolute ConfBuf7;
  ConfBuf7Buffer2: array[0..2519] of TStr25 absolute ConfBuf7;
  ModeBuf15Buffer: array[0..2112] of TBlock31 absolute ModeBuf15;
  ModeBuf15Buffer2: array[0..2112] of TStr30 absolute ModeBuf15;
  BaudRatesBuffer: array[0..16379] of longint absolute BaudRates;
  ConfNum6Buffer: array[0..1283] of TBlock51 absolute ConfNum6;
  ConfNum6Buffer2: array[0..1283] of TStr50 absolute ConfNum6;
  InfoFlag17Buffer: array[0..1169] of TBlock56 absolute InfoFlag17;
  InfoFlag18Buffer: array[0..1169] of TBlock56 absolute InfoFlag18;
  InfoBuf13Buffer: array[0..1169] of TBlock562 absolute InfoBuf13;
  StarFlag15Buffer2: array[0..1169] of TBlock563 absolute StarFlag15;
  HelpBuf3Buffer: array[0..807] of TStr80 absolute HelpBuf3;
  MainFlag6Value: byte absolute MainFlag6;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoBuf13Value: byte absolute InfoBuf13;
  ModeFlag3Value: byte absolute ModeFlag3;
  DialFlag30Value: byte absolute DialFlag30;
  ModeNumValue: byte absolute ModeNum;
  ModeNum2Value: byte absolute ModeNum2;
  ModeNum3Value: byte absolute ModeNum3;
  DialFlag31Value: byte absolute DialFlag31;
  InfoFlag70Value: byte absolute InfoFlag70;
  ModeFlag4Value: byte absolute ModeFlag4;
  InfoFlag141Value: byte absolute InfoFlag141;
  ConfNum7Value: byte absolute ConfNum7;
  ConfNum8Value: byte absolute ConfNum8;
  ConfFlag48Value: byte absolute ConfFlag48;
  InfoFlag169Value: byte absolute InfoFlag169;
  IrqPFlag2Value: byte absolute IrqPFlag2;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag43Value: byte absolute UIFlag43;
  KeysFlag21Value: byte absolute KeysFlag21;
  ConfFlag52Value: byte absolute ConfFlag52;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag3Ch: char absolute ConfFlag3;
  ConfFlag4Ch: char absolute ConfFlag4;
  ConfFlag5Ch: char absolute ConfFlag5;
  ConfFlag6Ch: char absolute ConfFlag6;
  LastKeyIndex: integer absolute LastKey;
  SetuNum10Index: integer absolute SetuNum10;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  Branch: longint absolute RandSeed;
  ConfLong2Count: longint absolute ConfLong2;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  ModeBuf27View: TStr15 absolute ModeBuf27;
  ModeBuf28View: TStr15 absolute ModeBuf28;
  ModeBuf23View: TStr20 absolute ModeBuf23;
  ModeBuf24View: TStr20 absolute ModeBuf24;
  ModeBuf26View: TStr20 absolute ModeBuf26;
  ModeBuf17View: TStr25 absolute ModeBuf17;
  ModeBuf18View: TStr25 absolute ModeBuf18;
  ModeBuf19View: TStr25 absolute ModeBuf19;
  ModeBuf15View: TStr30 absolute ModeBuf15;
  ModeBuf16View: TStr30 absolute ModeBuf16;
  ModeBuf20View: TStr30 absolute ModeBuf20;
  ModeBuf22View: TStr30 absolute ModeBuf22;
  ModeBuf25View: TStr30 absolute ModeBuf25;
  ImpoFlagView: TStr50 absolute ImpoFlag;
  UserBuf11View: TStr57 absolute UserBuf11;
  ModeBuf15Text: string absolute ModeBuf15;
  ModeBuf16Text: string absolute ModeBuf16;
  ModeBuf17Text: string absolute ModeBuf17;
  ModeBuf20Text: string absolute ModeBuf20;
  InfoBuf48Text: string absolute InfoBuf48;
  InfoBuf49Text: string absolute InfoBuf49;
  InfoBuf50Text: string absolute InfoBuf50;
  InfoBuf51Text: string absolute InfoBuf51;
  ModeBuf22Text: string absolute ModeBuf22;
  ModeBuf23Text: string absolute ModeBuf23;
  ModeBuf24Text: string absolute ModeBuf24;
  ModeBuf25Text: string absolute ModeBuf25;
  ModeBuf26Text: string absolute ModeBuf26;
  ModeBuf27Text: string absolute ModeBuf27;
  ModeBuf28Text: string absolute ModeBuf28;
  ModeBufView: TStr80 absolute ModeBuf;
  ModeBuf2View: TStr80 absolute ModeBuf2;
  ModeBuf3View: TStr80 absolute ModeBuf3;
  ModeBuf4View: TStr80 absolute ModeBuf4;
  ModeBuf5View: TStr80 absolute ModeBuf5;
  ModeBuf6View: TStr80 absolute ModeBuf6;
  ModeBuf7View: TStr80 absolute ModeBuf7;
  ModeBuf8View: TStr80 absolute ModeBuf8;
  ModeBuf9View: TStr80 absolute ModeBuf9;
  ModeBuf10View: TStr80 absolute ModeBuf10;
  ModeBuf11View: TStr80 absolute ModeBuf11;
  HelpBuf5View: TStr80 absolute HelpBuf5;
  HelpBuf6View: TStr80 absolute HelpBuf6;
  ModeBuf12View: TStr80 absolute ModeBuf12;
  ModeBuf13View: TStr80 absolute ModeBuf13;
  ModeBuf14View: TStr80 absolute ModeBuf14;
  FileFlag15Text: string absolute FileFlag15;
  DialBuf39File: text absolute DialBuf39;
  ModeNumWord: word absolute ModeNum;
  ModeNum2Word: word absolute ModeNum2;
  ModeNum3Word: word absolute ModeNum3;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  UILong4Word: word absolute UILong4;
{$F+}
procedure ModemCfgAllocBufferKey; forward;
{ Install modem settings and help. }
procedure ModemCfgAllocBufferKey;
var Addr: pointer;
  Addr2: pointer;
  Val: byte;
  Idx: integer;
  Idx2: integer;
  Val2: byte absolute Idx2;
begin
  if TermUtilAssignFile('TERMINAT.MOD') then
  begin
    Branch := 1517;
    getmem(Addr, 16200);
    getmem(Addr2, 4050);
    for ConfNum7Index := 1 to 200 do
      PDataView(Addr)^.Buf2[ConfNum7Index].f := 0;
    Val := 0;
    while ((not eof(DialBuf39File)) and (Val<200)) do
    begin
      readln(DialBuf39File, FileFlag15Text);
      if (UIFlag43Value=64) then
      begin
        inc(Val);
        PDataView(Addr)^.Buf3[Val] := copy(FileFlag15Text, 2, 80);
      end;
    end;
    OpenWindow((ScreenColsValue - 54), 2, (ScreenColsValue - 2), 23, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, ' Modem Quick install ');
    MainFlag18Value := ConfFlag33Value;
    WriteAt(1, 0, ConfFlag6Ch+' Total modems : '+NumberField(Val, 3)+' '+ConfFlag5Ch);
    MainFlag18Value := ConfFlag35Value;
    Idx := 1;
    Idx2 := 1;
    repeat
      SetHelpTopic('MODEMDIA.HLP', '^hInstall modem^n');                { Select help for this screen. }
      for ConfNum8Index := 1 to 20 do
        WriteAt(1, ConfNum8Value, PadRight(' '+PString(@PDataView(Addr)^.Buf2[word((longint((Idx - Idx2)) +
  ConfNum8Word))].f)^, 51));
      ColourRect(1, Val2, 51, Val2, ConfFlag39Value);
      LastKeyIndex := ReadKeyCode;
      if (LastKeyIndex<>27) then
      begin
        case LastKeyIndex of
          315:
            ShowContextHelp;
          328:
          begin
            if (Idx>1) then
              dec(Idx);
            if (Idx2>1) then
              dec(Idx2);
          end;
          336:
          begin
            if (Val>Idx) then
            begin
              inc(Idx);
              if (Idx2<20) then
                inc(Idx2);
            end;
          end;
          327:
          begin
            Idx := 1;
            Idx2 := 1;
          end;
          335:
          begin
            Idx := Val;
            if (Val<20) then
              Idx2 := Val
            else
              Idx2 := 20;
          end;
          329:
          begin
            dec(Idx, 10);
            dec(Idx2, 10);
            if (Idx<1) then
              Idx := 1;
            if (Idx2<1) then
              Idx2 := 1;
          end;
          337:
          begin
            inc(Idx, 20);
            if (Val<Idx) then
              Idx := Val;
            if (Val<20) then
              Idx2 := Val
            else
              Idx2 := 20;
          end;
          13, 32:
          begin
            if (ConfirmChoice('Are you sure', 0, 0)<>0) then
            begin
              for ConfNum7Index := 1 to 50 do
                PDataView(Addr2)^.Buf2[ConfNum7Index].f := 0;
              reset(DialBuf39File);
              FileFlag15Value := 0;
              while ((pos(PString(@PDataView(Addr)^.Buf2[Idx].f)^, FileFlag15Text)=0) or eof(DialBuf39File)) do
                readln(DialBuf39File, FileFlag15Text);
              if eof(DialBuf39File) then
                ShowErrorMessage('Error in MODEMSET.LST', 1)
              else
              begin
                StarFlag15Buffer2[InfoBuf13Value].f := copy(FileFlag15Text, 2, 20);
                ConfNum7Index := 0;
                FileFlag15Text := ' ';
                while ((not eof(DialBuf39File)) and ((ConfNum7Word<50) and (UIFlag43Value<>64))) do
                begin
                  inc(ConfNum7Index);
                  readln(DialBuf39File, FileFlag15Text);
                  PDataView(Addr2)^.Buf3[ConfNum7Index] := FileFlag15Text;
                  if (FileFlag15Value=0) then
                    FileFlag15Text := ' ';
                end;
                dec(ConfNum7Index);
                InfoBuf13Buffer[InfoBuf13Value].f := StrUtilParseNumber(PString(Addr2)^);
                InfoFlag169Value := 0;
                for ConfNum8Index := 1 to 17 do
                begin
                  if (InfoBuf13Buffer[InfoBuf13Value].f=BaudRatesBuffer[ConfNum8Index]) then
                    InfoFlag169Value := 1;
                end;
                if (InfoFlag169Value=0) then
                  InfoBuf13Buffer[InfoBuf13Value].f := ConfLong2Count;
                ImpoFlagView := copy(PDataView(Addr2)^.Temp, 1, 51);
                for ConfNum8Index := 1 to 6 do
                  ModeBuf15Buffer2[ConfNum8Index] := copy(PDataView(Addr2)^.Temp2, 1, 31);
                ModeBuf16View := ModeBuf16Text+' '+GetCountry6(SetuNum10Index);
                ModeBuf17View := copy(PDataView(Addr2)^.Temp3, 1, 26);
                ModeBuf18View := ModeBuf17Text;
                ModeBuf19View := ModeBuf17Text;
                ModeBuf15View := copy(PDataView(Addr2)^.Temp4, 1, 31);
                for ConfNum8Index := 1 to 4 do
                  ModeBuf21Buffer[ConfNum8Index] := copy(PString(@PDataView(Addr2)^.Buf2[(ConfNum8Index + 8)].f)^, 1, 21);
                ModeBuf25View := copy(PDataView(Addr2)^.Temp5, 1, 31);
                if (PDataView(Addr2)^.Temp6='DTR') then
                  DialFlag30Value := 100
                else
                begin
                  DialFlag30Value := 0;
                  ModeBuf22View := copy(PDataView(Addr2)^.Temp6, 1, 31);
                end;
                ModeBuf23View := copy(PDataView(Addr2)^.Temp7, 1, 21);
                UserBuf11View := copy(PDataView(Addr2)^.Temp8, 1, 58);
                ModeBuf26View := copy(PDataView(Addr2)^.Temp9, 1, 21);
                ModeBuf24View := copy(PDataView(Addr2)^.Temp10, 1, 21);
                if (PDataView(Addr2)^.Temp11='0') then
                  InfoFlag18Buffer[InfoBuf13Value].f := 0
                else
                  InfoFlag18Buffer[InfoBuf13Value].f := 1;
                if (PDataView(Addr2)^.Temp12='0') then
                  InfoFlag17Buffer[InfoBuf13Value].f := 0
                else
                  InfoFlag17Buffer[InfoBuf13Value].f := 1;
                UILong4Index := (StrUtilParseNumber(PDataView(Addr2)^.Temp13) div 10);
              end;
              ConfNum7Index := 23;
              ConfNum8Index := 22;
              while ((PDataView(Addr2)^.Buf4[(ConfNum8Index + 1)].f=36) and (ConfNum8Word<35)) do
                inc(ConfNum8Index);
              if (ConfNum8Word>=ConfNum7Word) then
              begin
                OpenWindow(1, 2, 78, ((ConfNum8Index - ConfNum7Index) + 4), ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Modem information ');
                MainFlag18Value := ConfFlag36Value;
                for UILong4Word := ConfNum7Word to ConfNum8Word do
                  WriteAt(1, ((UILong4Index - ConfNum7Index) + 1), copy(PString(@PDataView(Addr2)^.Buf2[UILong4Index].f)^,
  2, 70));
                MainFlag18Value := ConfFlag37Value;
                WriteAt(30, ((ConfNum8Index - ConfNum7Index) + 2), ' Press any key ');
                LastKeyIndex := ReadKeyCode;
                CloseWindow;
              end;
              ConfNum7Index := (ConfNum8Index + 1);
              while ((PDataView(Addr2)^.Buf4[(ConfNum8Index + 1)].f=94) and (ConfNum8Word<40)) do
                inc(ConfNum8Index);
              if (ConfNum8Word>=ConfNum7Word) then
              begin
                OpenWindow(1, 2, 78, ((ConfNum8Index - ConfNum7Index) + 4), ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Save config in modem ');
                MainFlag18Value := ConfFlag36Value;
                for UILong4Word := ConfNum7Word to ConfNum8Word do
                  WriteAt(1, ((UILong4Index - ConfNum7Index) + 1), copy(PString(@PDataView(Addr2)^.Buf2[UILong4Index].f)^,
  2, 70));
                if (ConfirmChoice('Send these commands to modem ?', 0, 1)<>0) then
                begin
                  ConfFlag48Value := InfoFlag70Value;
                  IrqPFlag2Value := KeysFlag21Value;
                  KeysFlag21Value := 0;
                  InfoFlag70Value := 10;
                  for UILong4Word := ConfNum7Word to ConfNum8Word do
                  begin
                    UpperTermUtilDial(copy(PString(@PDataView(Addr2)^.Buf2[UILong4Index].f)^, 2, PDataView(
  Addr2)^.Buf2[UILong4Index].f), 0);
                    WaitTicks(100);
                  end;
                  InfoFlag70Value := ConfFlag48Value;
                  KeysFlag21Value := IrqPFlag2Value;
                end;
                CloseWindow;
              end;
              ConfNum7Index := (ConfNum8Index + 1);
              while ((PDataView(Addr2)^.Buf4[(ConfNum8Index + 1)].f=42) and (ConfNum8Word<50)) do
                inc(ConfNum8Index);
              if (ConfNum8Word>=ConfNum7Word) then
              begin
                OpenWindow(1, 2, 78, ((ConfNum8Index - ConfNum7Index) + 4), ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' The modem is now ready ');
                MainFlag18Value := ConfFlag36Value;
                for UILong4Word := ConfNum7Word to ConfNum8Word do
                  WriteAt(1, ((UILong4Index - ConfNum7Index) + 1), copy(PString(@PDataView(Addr2)^.Buf2[UILong4Index].f)^,
  2, 70));
                MainFlag18Value := ConfFlag37Value;
                WriteAt(30, ((ConfNum8Index - ConfNum7Index) + 2), ' Press any key ');
                LastKeyIndex := ReadKeyCode;
                CloseWindow;
              end;
              LastKeyIndex := 255;
            end;
          end;
        end;
      end;
    until ((LastKeyIndex=27) or (LastKeyIndex=255));
    if (LastKeyIndex=27) then
      LastKeyIndex := 0;
    CloseWindow;
    freemem(Addr2, 4050);                                               { Return the work area to the heap. }
    freemem(Addr, 16200);
  end
  else
    ShowErrorMessage('Could not open TERMINAT.MOD', 1);
end;
{ Run modem cfg. }
procedure RunModemCfg;
  { Extract the required part of the string. }
  procedure ModemCfgCopyTextSend;
  begin
    ModeBufView := 'More than 100 modems in pick list: quick configure. Flow control, init., etc,';
    ModeBuf2View := 'Which string to send to modem, when starting program or pressing Alt-M,M';
    ModeBuf3View := 'Change dial prefix / suffix commands to use when dialing';
    ModeBuf4View := 'Alt-X: Command to send before closing down Terminate  << to set DTR low';
    ModeBuf5View := 'What will your modem respond when connecting';
    ModeBuf6View := 'Strings that report when your modem was not able to connect';
    ModeBuf7View := 'Set DTR low in 1/100 second, default=100 (preferred), 0=Send string to modem';
    ModeBuf8View := 'Response when incoming call arrives / String from modem saying command was ok';
    ModeBuf9View := 'Timeout when dialing';
    ModeBuf10View := 'What string can be used to abort dialing, normally ^M to abort, <~> to hang up';
    ModeBuf11View := 'Delay: how long to wait between each call. Pause: when all numbers are called';
    HelpBuf5View := copy('Which command will pick up the phone and connect, when: '+ModeBuf23Text, 1, 80);
    HelpBuf6View := 'If On then '+ModeBuf26Text+' will be sent to modem';
    ModeBuf12View := 'Strings to send before and after an autobaud change';
    ModeBuf13View := 'When sending string to modem, use pause between each char, 1/100 seconds';
    ModeBuf14View := 'At startup, if carrier send initstring anyway ?';
  end;
  { Init strings settings and help. }
  procedure ShowModemCfgSend;
  begin
    OpenWindow((CentreColValue - 37), 7, (CentreColValue + 37), 14, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Init strings ');
    MainFlag18Value := ConfFlag33Value;
    ProcessWindows(21, 1, 21, 6, 179);
    WriteAt(21, 0, ConfFlag3Ch);
    WriteAt(21, 7, ConfFlag4Ch);
    MainFlag18Value := ConfFlag35Value;
    for ConfNum7Index := 1 to 5 do
      WriteAt(2, ConfNum7Value, 'Init string '+LongStr(ConfNum7Word));
    WriteAt(2, 6, 'Send all');
    MainFlag18Value := ConfFlag36Value;
    for ConfNum7Index := 1 to 5 do
      WriteAt(23, ConfNum7Value, PString(@ConfNum6Buffer[ConfNum7Index].f)^);
    WriteAt(23, 6, YesNo(ModeFlag3Value));
    ConfFlag52Value := 1;
    repeat
      ModeBufView := 'Send to modem at startup, you can select initstring for each device';
      for ConfNum7Index := 2 to 5 do
        HelpBuf3Buffer[ConfNum7Index] := 'Alternate init string, can be used for other devices';
      ModeBuf6View := 'Send all init strings at startup';
      MainFlag18Value := ConfFlag36Value;
      SetHelpTopic('MODEMDIA.HLP', '^hInit strings^n');
      HelpBuf4Ptr := @ShowContextHelp;
      LastKeyIndex := PickItem(1, 6, ConfFlag52Value, ConfFlag39Value, 1, 20, 1);
      if (LastKeyIndex<>27) then
      begin
        if (ConfFlag52Value=6) then
          ToggleYesNo(23, 6, ModeFlag3Value)
        else
          ConfNum8Index := GetTermUtil(23, ConfFlag52Value, 50, ConfNum6Buffer2[ConfFlag52Value]);
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    LastKeyIndex := 0;
    CloseWindow;
    ModemCfgCopyTextSend;
  end;
  { Dial prefix/suffix settings and help. }
  procedure ShowModemCfgDial;
  begin
    OpenWindow((CentreColValue - 30), 7, (CentreColValue + 24), 17, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Prefix / Suffix ');
    MainFlag18Value := ConfFlag33Value;
    ProcessWindows(21, 1, 21, 9, 179);
    WriteAt(21, 0, ConfFlag3Ch);
    WriteAt(21, 10, ConfFlag4Ch);
    MainFlag18Value := ConfFlag35Value;
    for ConfNum7Index := 1 to 5 do
      WriteAt(2, ConfNum7Value, 'Dialing prefix '+LongStr(ConfNum7Word));
    WriteAt(2, 6, 'International dial');
    for ConfNum7Index := 1 to 3 do
      WriteAt(2, (ConfNum7Index + 6), 'Dialing suffix '+LongStr(ConfNum7Word));
    MainFlag18Value := ConfFlag36Value;
    for ConfNum7Index := 1 to 6 do
      WriteAt(23, ConfNum7Value, PString(@ModeBuf15Buffer[ConfNum7Index].f)^);
    for ConfNum7Index := 1 to 3 do
      WriteAt(23, (ConfNum7Index + 6), PString(@ConfBuf7Buffer[ConfNum7Index].f)^);
    ConfFlag52Value := 1;
    repeat
      ModeBufView := 'Command to send to modem before dialing';
      for ConfNum7Index := 2 to 5 do
        HelpBuf3Buffer[ConfNum7Index] := 'Alternate dialcommands like ATB1X1DT , AT&M0&N3DT';
      ModeBuf6View := 'Dial prefix 6 should always be used for international calls';
      ModeBuf7View := 'Command to send after number ^M = Return, This one is used with the pointsystem';
      for ConfNum7Index := 8 to 9 do
        HelpBuf3Buffer[ConfNum7Index] := 'Alternate suffix, if you are using calling cards, you might need this';
      MainFlag18Value := ConfFlag36Value;
      SetHelpTopic('MODEMDIA.HLP', '^hDial prefix/suffix^n');           { Select help for this screen. }
      HelpBuf4Ptr := @ShowContextHelp;
      LastKeyIndex := PickItem(1, 9, ConfFlag52Value, ConfFlag39Value, 1, 20, 1);
      if (LastKeyIndex<>27) then
      begin
        case ConfFlag52Value of
          1..6:
            ConfNum8Index := GetTermUtil(23, ConfFlag52Value, 30, ModeBuf15Buffer2[ConfFlag52Value]);
          7..9:
            ConfNum8Index := GetTermUtil(23, ConfFlag52Value, 25, ConfBuf7Buffer2[(ConfFlag52Value - 6)]);
        end;
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    LastKeyIndex := 0;
    CloseWindow;
    ModemCfgCopyTextSend;
  end;
begin
  OpenWindow((CentreColValue - 38), 3, (CentreColValue + 38), 20, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value,
  ' Modem and dialing ');
  MainFlag18Value := ConfFlag33Value;
  for ConfNum7Index := 1 to 16 do
    WriteAt(21, ConfNum7Value, '³');
  WriteAt(21, 0, ConfFlag3Ch);
  WriteAt(21, 17, ConfFlag4Ch);
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Install modem');
  WriteAt(2, 2, 'Init strings');
  WriteAt(2, 3, 'Dial prefix/suffix');
  WriteAt(2, 4, 'Exit string');
  WriteAt(2, 5, 'Connect string');
  WriteAt(2, 6, 'No connect strings');
  WriteAt(2, 7, 'Hang-up');
  WriteAt(2, 8, 'Ring/Ok string');
  WriteAt(2, 9, 'Dial time');
  WriteAt(2, 10, 'Dial cancel string');
  WriteAt(2, 11, 'Redial timers');
  WriteAt(2, 12, 'Auto-answer string');
  WriteAt(2, 13, 'Auto answer');
  WriteAt(2, 14, 'Baud change');
  WriteAt(2, 15, 'Modem string delay');
  WriteAt(2, 16, 'Force initstring');
  WriteAt(23, 1, ' ^M Return  ~ « sec. pause  << DTR low  >> DTR high');
  WriteAt(23, 14, 'Before:                  After:');
  WriteAt(27, 9, 'seconds');
  WriteAt(23, 11, 'Delay:      Pause:       seconds');
  MainFlag18Value := ConfFlag36Value;
  WriteAt(23, 4, ModeBuf20Text);
  WriteAt(23, 5, ModeBuf15Text);
  WriteAt(23, 6, copy(InfoBuf48Text+','+InfoBuf49Text+','+InfoBuf50Text+','+InfoBuf51Text, 1, 52));
  WriteAt(23, 7, LongStr(DialFlag30Value));
  WriteAt(28, 7, ModeBuf22Text);
  WriteAt(23, 8, ModeBuf23Text);
  WriteAt(45, 8, ModeBuf24Text);
  WriteAt(23, 9, LongStr(ModeNumWord));
  WriteAt(23, 10, ModeBuf25Text);
  WriteAt(30, 11, LongStr(ModeNum2Word));
  WriteAt(42, 11, LongStr(ModeNum3Word));
  WriteAt(23, 12, ModeBuf26Text);
  WriteAt(23, 13, OnOff(DialFlag31Value));
  WriteAt(31, 14, ModeBuf27Text);
  WriteAt(55, 14, ModeBuf28Text);
  WriteAt(23, 15, LongStr(InfoFlag70Value));
  WriteAt(23, 16, YesNo(ModeFlag4Value));
  ModemCfgCopyTextSend;
  repeat
    SetHelpTopic('MODEMDIA.HLP', '');                                   { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(1, 16, InfoFlag141Value, ConfFlag39Value, 1, 20, 1);
    if (LastKeyIndex<>27) then
    begin
      case InfoFlag141Value of
        1:
          ModemCfgAllocBufferKey;
        2:
          ShowModemCfgSend;
        3:
          ShowModemCfgDial;
        4:
          ConfNum8Index := GetTermUtil(23, 4, 30, ModeBuf20View);
        5:
          ConfNum8Index := GetTermUtil(23, 5, 30, ModeBuf15View);
        6:
        begin
          for ConfNum7Index := 1 to 4 do
          begin
            WriteAt(22, 6, LongStr(ConfNum7Word));
            WriteAt(23, 6, PadRight('', ((ModeFlag2Buffer[MainFlag6Value].f - ModeFlagBuffer[MainFlag6Value].f) - 24)));
            ConfNum8Index := GetTermUtil(23, 6, 20, ModeBuf21Buffer[ConfNum7Index]);
            WriteAt(23, 6, PadRight(copy(InfoBuf48Text+','+InfoBuf49Text+','+InfoBuf50Text+','+InfoBuf51Text, 1, 52),
  52));
          end;
          WriteAt(22, 6, ' ');
        end;
        7:
        begin
          ConfNum8Index := DrawWinPick3(23, 7, ConfFlag36Value, ConfFlag38Value, 3, 255, DialFlag30Value);
          if ((ConfNum8Index<>27) and (DialFlag30Value=0)) then
            ConfNum8Index := GetTermUtil(28, 7, 30, ModeBuf22View);
        end;
        8:
        begin
          ConfNum8Index := GetTermUtil(23, 8, 20, ModeBuf23View);
          if (ConfNum8Index<>27) then
            ConfNum8Index := GetTermUtil(45, 8, 20, ModeBuf24View);
        end;
        9:
          ConfNum8Index := DrawWinPick4(23, 9, ConfFlag36Value, ConfFlag38Value, 3, 600, ModeNumValue);
        10:
          ConfNum8Index := GetTermUtil(23, 10, 30, ModeBuf25View);
        11:
        begin
          ConfNum8Index := DrawWinPick4(30, 11, ConfFlag36Value, ConfFlag38Value, 3, 60, ModeNum2Value);
          if (ConfNum8Index<>27) then
            ConfNum8Index := DrawWinPick4(42, 11, ConfFlag36Value, ConfFlag38Value, 4, 1800, ModeNum3Value);
        end;
        12:
          ConfNum8Index := GetTermUtil(23, 12, 30, ModeBuf26View);
        13:
          ToggleOnOff(23, 13, DialFlag31Value);
        14:
        begin
          ConfNum8Index := GetTermUtil(31, 14, 15, ModeBuf27View);
          if (ConfNum8Index<>27) then
            ConfNum8Index := GetTermUtil(55, 14, 15, ModeBuf28View);
        end;
        15:
          ConfNum8Index := DrawWinPick3(23, 15, ConfFlag36Value, ConfFlag38Value, 3, 255, InfoFlag70Value);
        16:
          ToggleYesNo(23, 16, ModeFlag4Value);
      end;
      if (InfoFlag141Value<>1) then
        LastKeyIndex := 0;
    end;
  until ((LastKeyIndex=27) or (LastKeyIndex=255));
  CloseWindow;
end;
end.
