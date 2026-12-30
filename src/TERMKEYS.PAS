{ Terminal keyboard commands. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit TermKeys;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure HandleTerminalKeys;
procedure StartSession;
implementation
uses DialLog, TermMain, Config, TermHelp, Dialogs, TermUI, SetupGen, Startup, FidoMail, FileTags, HostMode, CdPlayer,
  EmsiReq, Iemsi, TermUtil, ExtProto, FileMgr, XferWin, PhoneBk, RegInfo, LoginMac, ApCom, TermEmul, SoundQ, PhoneIO,
  WinPick, KeyInput, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil, HexTools, OpCrt;
type
  NlB=function(Arg: longint): byte;
  NlQ=procedure(Arg: longint);
  TWriteProc=procedure(Arg: longint; Arg2: byte);
  TBlock190=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TBlock21=record case byte of 0: (f: byte); 1: (x: array[1..21] of byte) end;
  TBlock263=record case byte of 0: (f: byte); 1: (x: array[1..263] of byte) end;
  TBlock2632=record case byte of 0: (f: string); 1: (x: array[1..263] of byte) end;
  TBlock29=record case byte of 0: (f: byte); 1: (x: array[1..29] of byte) end;
  TBlock41=record case byte of 0: (f: byte); 1: (x: array[1..41] of byte) end;
  TBlock56=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TBlock66=record case byte of 0: (f: byte); 1: (x: array[1..66] of byte) end;
  TBlock80=record case byte of 0: (f: byte); 1: (x: array[1..80] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Buf2: array[0..64999] of byte);
    1: (Filler: array[1..2] of byte; Temp: string);
    2: (Filler2: array[1..33] of byte; Temp2: string);
    3: (Filler3: array[1..78] of byte; Temp3: string);
    4: (Filler4: array[1..78] of byte; Val: byte) end;
  PString=^string;
  PDataView=^TDataView;
var
  UILong2View: NlB absolute UILong2;
  KeysLong2View: NlQ absolute KeysLong2;
  UILongView: TWriteProc absolute UILong;
  UserBuf24Buffer: array[0..343] of TBlock190 absolute UserBuf24;
  UserBuf26Buffer: array[0..343] of TBlock190 absolute UserBuf26;
  UIFlag35Buffer: array[0..343] of TBlock190 absolute UIFlag35;
  FileFlag15Buffer: array[0..65519] of byte absolute FileFlag15;
  OverBufBuffer: array[0..65519] of byte absolute OverBuf;
  OverBufBuffer2: array[0..65519] of char absolute OverBuf;
  DialBuf4Buffer: array[0..3119] of TBlock21 absolute DialBuf4;
  ProtFlag6Buffer: array[0..248] of TBlock263 absolute ProtFlag6;
  ProtFlag8Buffer: array[0..248] of TBlock263 absolute ProtFlag8;
  ProtBuf7Buffer: array[0..248] of TBlock263 absolute ProtBuf7;
  ProtBuf2Buffer: array[0..248] of TBlock2632 absolute ProtBuf2;
  ProtBuf7Buffer3: array[0..248] of TBlock2632 absolute ProtBuf7;
  InfoBuf131Buffer2: array[0..2258] of TBlock29 absolute InfoBuf131;
  InfoBuf4Buffer: array[0..1597] of TBlock41 absolute InfoBuf4;
  EmsiBuf2Buffer: array[0..1597] of TBlock41 absolute EmsiBuf2;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  UserBuf34Buffer: array[0..1169] of TBlock56 absolute UserBuf34;
  FidoFlag10Buffer: array[0..1169] of TBlock56 absolute FidoFlag10;
  SetuBuf13Buffer: array[0..991] of TBlock66 absolute SetuBuf13;
  InfoBuf212Buffer: array[0..818] of TBlock80 absolute InfoBuf212;
  StarFlagValue: byte absolute StarFlag;
  KeysFlagValue: byte absolute KeysFlag;
  XferNumValue: byte absolute XferNum;
  DialFlag2Value: byte absolute DialFlag2;
  DialFlag3Value: byte absolute DialFlag3;
  SetuFlagValue: byte absolute SetuFlag;
  KeysFlag2Value: byte absolute KeysFlag2;
  KeysFlag3Value: byte absolute KeysFlag3;
  DialFlag4Value: byte absolute DialFlag4;
  KeysFlag4Value: byte absolute KeysFlag4;
  LastKeyValue: byte absolute LastKey;
  DialFlag6Value: byte absolute DialFlag6;
  KeysFlag5Value: byte absolute KeysFlag5;
  DialNum2Value: byte absolute DialNum2;
  DialFlag7Value: byte absolute DialFlag7;
  MouseKeysValue: byte absolute MouseKeys;
  KeysNumValue: byte absolute KeysNum;
  SessionRowsValue: byte absolute SessionRows;
  KeyPaletteValue: byte absolute KeyPalette;
  StarFlag6Value: byte absolute StarFlag6;
  DialFlag9Value: byte absolute DialFlag9;
  DialFlag10Value: byte absolute DialFlag10;
  KeysFlag6Value: byte absolute KeysFlag6;
  KeysFlag7Value: byte absolute KeysFlag7;
  KeysFlag8Value: byte absolute KeysFlag8;
  UIFlag18Value: byte absolute UIFlag18;
  ConfFlag20Value: byte absolute ConfFlag20;
  ScreenColsValue: byte absolute ScreenCols;
  ScreenRowsValue: byte absolute ScreenRows;
  DialFlag15Value: byte absolute DialFlag15;
  InfoFlag6Value: byte absolute InfoFlag6;
  SetuFlag12Value: byte absolute SetuFlag12;
  SetuFlag13Value: byte absolute SetuFlag13;
  MainFlag9Value: byte absolute MainFlag9;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoFlag26Value: byte absolute InfoFlag26;
  SetuFlag16Value: byte absolute SetuFlag16;
  InfoFlag31Value: byte absolute InfoFlag31;
  InfoFlag32Value: byte absolute InfoFlag32;
  KeysFlag9Value: byte absolute KeysFlag9;
  InfoFlag34Value: byte absolute InfoFlag34;
  InfoFlag35Value: byte absolute InfoFlag35;
  DialFlag25Value: byte absolute DialFlag25;
  InfoFlag38Value: byte absolute InfoFlag38;
  InfoFlag40Value: byte absolute InfoFlag40;
  InfoFlag46Value: byte absolute InfoFlag46;
  UIFlag32Value: byte absolute UIFlag32;
  UIFlag33Value: byte absolute UIFlag33;
  UIFlag34Value: byte absolute UIFlag34;
  InfoFlag59Value: byte absolute InfoFlag59;
  SetuFlag25Value: byte absolute SetuFlag25;
  InfoFlag63Value: byte absolute InfoFlag63;
  InfoFlag77Value: byte absolute InfoFlag77;
  ProtFlag21Value: byte absolute ProtFlag21;
  KeysFlag10Value: byte absolute KeysFlag10;
  KeysFlag11Value: byte absolute KeysFlag11;
  ConfFlag45Value: byte absolute ConfFlag45;
  UIFlag36Value: byte absolute UIFlag36;
  KeysFlag12Value: byte absolute KeysFlag12;
  KeysBuf2Value: byte absolute KeysBuf2;
  InfoFlag142Value: byte absolute InfoFlag142;
  DialFlag33Value: byte absolute DialFlag33;
  MainNum2Value: byte absolute MainNum2;
  ConfNum7Value: byte absolute ConfNum7;
  ConfNum8Value: byte absolute ConfNum8;
  UILong4Value: byte absolute UILong4;
  ConfFlag48Value: byte absolute ConfFlag48;
  ConfFlag49Value: byte absolute ConfFlag49;
  KeysNum4Value: byte absolute KeysNum4;
  StarFlag16Value: byte absolute StarFlag16;
  StarFlag17Value: byte absolute StarFlag17;
  DialFlag34Value: byte absolute DialFlag34;
  RegFFlag2Value: byte absolute RegFFlag2;
  InfoFlag169Value: byte absolute InfoFlag169;
  FileFlag15Value: byte absolute FileFlag15;
  KeysFlag13Value: byte absolute KeysFlag13;
  KeysFlag14Value: byte absolute KeysFlag14;
  StarFlag19Value: byte absolute StarFlag19;
  UIFlag45Value: byte absolute UIFlag45;
  KeysFlag15Value: byte absolute KeysFlag15;
  KeysFlag16Value: byte absolute KeysFlag16;
  KeysFlag17Value: byte absolute KeysFlag17;
  KeysFlag18Value: byte absolute KeysFlag18;
  DialFlag37Value: byte absolute DialFlag37;
  KeysFlag19Value: byte absolute KeysFlag19;
  KeysFlag20Value: byte absolute KeysFlag20;
  KeysFlag21Value: byte absolute KeysFlag21;
  KeysFlag22Value: byte absolute KeysFlag22;
  DialFlag39Value: byte absolute DialFlag39;
  ProtFlag22Value: byte absolute ProtFlag22;
  DialFlag40Value: byte absolute DialFlag40;
  StarFlag20Value: byte absolute StarFlag20;
  ConfFlag51Value: byte absolute ConfFlag51;
  DialFlag43Value: byte absolute DialFlag43;
  DialFlag44Value: byte absolute DialFlag44;
  KeysFlag23Value: byte absolute KeysFlag23;
  StarFlag21Value: byte absolute StarFlag21;
  KeysBuf3Value: byte absolute KeysBuf3;
  DialNum15Value: byte absolute DialNum15;
  ConfFlag55Value: byte absolute ConfFlag55;
  ConfFlag56Value: byte absolute ConfFlag56;
  OverBufValue: byte absolute OverBuf;
  MainFlag18Value: byte absolute MainFlag18;
  LastKeyCh: char absolute LastKey;
  ConfFlag57Ch: char absolute ConfFlag57;
  AllCharsView: TSB absolute AllChars;
  LastKeyIndex: integer absolute LastKey;
  SwapBytesIndex: integer absolute SwapBytes;
  DialNum3Index: integer absolute DialNum3;
  UINum9Index: integer absolute UINum9;
  KeysNum3Index: integer absolute KeysNum3;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  EmsiFlagIndex: integer absolute EmsiFlag;
  KeysNum4Index: integer absolute KeysNum4;
  FidoNum7Index: integer absolute FidoNum7;
  StarNum8Index: integer absolute StarNum8;
  SwapBytesCount: longint absolute SwapBytes;
  ConfLong3Count: longint absolute ConfLong3;
  KeysFlag2Flag: boolean absolute KeysFlag2;
  KeysFlag8Flag: boolean absolute KeysFlag8;
  KeysFlag9Flag: boolean absolute KeysFlag9;
  KeysFlag12Flag: boolean absolute KeysFlag12;
  InfoFlag169Flag: boolean absolute InfoFlag169;
  KeysFlag15Flag: boolean absolute KeysFlag15;
  KeysFlag16Flag: boolean absolute KeysFlag16;
  KeysFlag17Flag: boolean absolute KeysFlag17;
  KeysFlag18Flag: boolean absolute KeysFlag18;
  KeysFlag19Flag: boolean absolute KeysFlag19;
  KeysFlag20Flag: boolean absolute KeysFlag20;
  KeysFlag21Flag: boolean absolute KeysFlag21;
  KeysFlag22Flag: boolean absolute KeysFlag22;
  SwapBytesPtr: pointer absolute SwapBytes;
  ShellEntryPtr: pointer absolute ShellEntry;
  SessionKeysText: string absolute SessionKeys;
  StarFlag6Text: string absolute StarFlag6;
  SetuBuf20Text: string absolute SetuBuf20;
  ProtBuf8Text: string absolute ProtBuf8;
  SessionKeysView: TStr80 absolute SessionKeys;
  InfoBuf184Text: string absolute InfoBuf184;
  UserBuf28Text: string absolute UserBuf28;
  FidoNum6Text: string absolute FidoNum6;
  FileFlag15Text: string absolute FileFlag15;
  OverBufText: string absolute OverBuf;
  DialBuf39File: text absolute DialBuf39;
  MainBuf2File: text absolute MainBuf2;
  LastKeyWord: word absolute LastKey;
  ConfNum5Word: word absolute ConfNum5;
  SetuNum10Word: word absolute SetuNum10;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  UILong4Word: word absolute UILong4;
{$F+}
{ Dispatch the keyboard commands during a call. }
procedure HandleTerminalKeys;
label Branch;
begin
  RunTermUtil5(StarFlag16Value, StarFlag17Value);
  KeysFlag8Flag := GetApCom3(DialNum3Index, SwapBytesIndex);
  if ((DialFlag33Value=0) and (KeysFlag8Value<>0)) then
  begin
    DialFlag37Value := KeysFlag12Value;
    DialFlag44Value := 0;
    DialFlag9Value := InfoFlag31Value;
    DialFlag10Value := InfoFlag32Value;
    DialFlag33Value := 1;
    if (FidoNum7Index>=0) then
    begin
      if (FidoNum7Index=0) then
        RunTermUtil2('Manual   : '+PDataView(PhonBuf9Buffer[FidoNum7Index])^.Temp+', '+PDataView(
  PhonBuf9Buffer[FidoNum7Index])^.Temp2)
      else
        RunTermUtil2('Phonebook: '+PDataView(PhonBuf9Buffer[FidoNum7Index])^.Temp+', '+PDataView(
  PhonBuf9Buffer[FidoNum7Index])^.Temp2);
      RunTermUtil2('Connected with '+NumberField(ConfLong3Count, 6)+' baud '+LongStr(ConfFlag55Value)+ConfFlag57Ch+
  LongStr(ConfFlag56Value));
    end
    else
      RunTermUtil2('Got carrier manually');
    StartClock(1);
  end;
  if ((DialFlag33Value<>0) and (KeysFlag8Value=0)) then
  begin
    RunTermUtil2('Offline'#13#10);
    ReportDialogsCarrier;
    if (word(LastKeyIndex)=65264) then
      ReportPhoneBkMemory((-1));
  end;
  if ((DialFlag25Value<>0) and GetMouseDrv) then
  begin
    DialNum2Value := 0;
    KeysNum3Index := GetMouseDrv2;
    if (((word(KeysNum3Index)=61184) or (word(KeysNum3Index)=60928)) and ((MouseKeysValue=ScreenRowsValue) and (
  DialFlag7Value=ScreenColsValue))) then
      KeysNum3Index := ShowDialogsMenu
    else
    begin
      if ((word(KeysNum3Index)=61184) or ((word(KeysNum3Index)=60928) and (MouseKeysValue<>ScreenRowsValue))) then
      begin
        if (word(KeysNum3Index)=61184) then
          RegFFlag2Value := 13
        else
          RegFFlag2Value := 32;
        ConfNum7Index := MouseCol;
        ConfFlag48Value := ConfNum7Value;
        EmsiFlagIndex := ConfNum7Index;
        ConfNum8Index := MouseRow;
        RunMouseDrv2;
        for UILong4Word := 1 to ScreenColsValue do
          FileFlag15Buffer[UILong4Index] := ReadCellAttr(UILong4Value, ConfNum8Value);
        RunMouseDrv;
        while ((MouseRelease(1, UILong4Value, DialFlag7Value, MouseKeysValue)=0) and (MouseRelease(2, UILong4Value,
  DialFlag7Value, MouseKeysValue)=0)) do
        begin
          if (MouseCol<>EmsiFlagIndex) then
          begin
            RunMouseDrv2;
            ConfFlag48Value := ConfNum7Value;
            ConfFlag49Value := MouseCol;
            EmsiFlagIndex := ConfFlag49Value;
            if (ConfFlag49Value<ConfFlag48Value) then
            begin
              KeysNum4Index := ConfFlag48Value;
              ConfFlag48Value := ConfFlag49Value;
              ConfFlag49Value := KeysNum4Value;
            end;
            for UILong4Word := 1 to ScreenColsValue do
              PutCellAttr(UILong4Value, ConfNum8Value, FileFlag15Buffer[UILong4Index]);
            ColourRect(ConfFlag48Value, ConfNum8Value, ConfFlag49Value, ConfNum8Value, ConfFlag39Value);
          end;
        end;
        RunMouseDrv2;
        for UILong4Word := 1 to ScreenColsValue do
          PutCellAttr(UILong4Value, ConfNum8Value, FileFlag15Buffer[UILong4Index]);
        RunMouseDrv;
        if (ConfNum7Index<>EmsiFlagIndex) then
        begin
          FileFlag15Value := 0;
          for UILong4Word := ConfFlag48Value to ConfFlag49Value do
            FileFlag15Text := FileFlag15Text+chr(ReadCellChar(UILong4Value, ConfNum8Value));
          UpperTermUtilDial(FileFlag15Text, 0);
          WinPickCopyText(FileFlag15Text);
        end
        else
        begin
          if ((KeysFlag20Value<>0) and ((ScreenRowsValue=ConfNum8Index) and ((((word((ScreenColsValue - 80)) div 2) + 4)=
  word(ConfNum7Index)) and (KeysNumValue=1)))) then
          begin
            if (KeyPaletteValue=65) then
            begin
              SessionKeysView := LowerString(SessionKeysText);
              SessionRowsValue := 24;
            end
            else
            begin
              SessionKeysView := UpperString(SessionKeysText);
              SessionRowsValue := 25;
            end;
            RunTermUtil5(StarFlag16Value, StarFlag17Value);
          end
          else
          begin
            if ((KeysFlag20Value<>0) and ((ScreenRowsValue=ConfNum8Index) and (KeysNumValue<>0))) then
              UILongView(SwapBytesCount, ReadCellChar(ConfNum7Value, ConfNum8Value))
            else
            begin
              DialFlag34Value := ReadCellChar(ConfNum7Value, ConfNum8Value);
              if (DialFlag34Value<>32) then
                UILongView(SwapBytesCount, DialFlag34Value)
              else
              begin
                ConfFlag48Value := ConfNum7Value;
                ConfFlag49Value := ConfFlag48Value;
                while ((ReadCellChar(ConfFlag48Value, ConfNum8Value)=32) and (ConfFlag48Value<81)) do
                  inc(ConfFlag48Value);
                while ((ReadCellChar(ConfFlag49Value, ConfNum8Value)=32) and (ConfFlag49Value>0)) do
                  dec(ConfFlag49Value);
                if ((ConfFlag49Value=0) and (ConfFlag48Value>ScreenColsValue)) then
                  UILongView(SwapBytesCount, RegFFlag2Value)
                else
                begin
                  if (ConfFlag49Value=0) then
                    UILongView(SwapBytesCount, ReadCellChar(ConfFlag48Value, ConfNum8Value))
                  else
                  begin
                    if (ConfFlag48Value>ScreenColsValue) then
                      UILongView(SwapBytesCount, ReadCellChar(ConfFlag49Value, ConfNum8Value))
                    else
                    begin
                      if ((ConfFlag48Value - ConfNum7Word)<(ConfNum7Word - ConfFlag49Value)) then
                        UILongView(SwapBytesCount, ReadCellChar(ConfFlag48Value, ConfNum8Value))
                      else
                        UILongView(SwapBytesCount, ReadCellChar(ConfFlag49Value, ConfNum8Value));
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end
      else
      begin
        if ((word(KeysNum3Index)=60928) and ((KeysFlag20Value<>0) and (MouseKeysValue=ScreenRowsValue))) then
        begin
          inc(KeysNumValue);
          if (KeysNumValue>3) then
            KeysNumValue := 0;
          RunTermUtil5(StarFlag16Value, StarFlag17Value);
          while (MouseRelease(2, UILong4Value, DialFlag7Value, MouseKeysValue)=0) do
            RunTaskEnv2;
        end;
      end;
    end;
    DialNum2Value := 1;
  end;
  if ((KeyReady<>0) or (KeysNum3Index<>0)) then
  begin
    SetHelpTopic('TERMINAT.HLP', '');                                   { Select help for this screen. }
    RunMouseDrv2;
    StartClock(6);
    while ((KeyReady<>0) or (KeysNum3Index<>0)) do
    begin
      if (KeyReady<>0) then
      begin
        KeysFlag4Value := 0;
        KeysFlag3Value := 0;
        LastKeyIndex := ReadKeyCode;
        KeysFlag3Value := 1;
        KeysFlag4Value := 1;
      end;
      if (StarFlag19Value=0) then
      begin
        if (KeysFlag14Value<>0) then
        begin
          if (LastKeyIndex=27) then
          begin
            close(DialBuf39File);
            UINum17Index := ioresult;
            ShowTermUtilTransfer(2);
            ShowErrorMessage('Ascii download complete', 1);
            KeysFlag14Value := 0;
          end
          else
          begin
            if (LastKeyWord>=256) then
              ShowErrorMessage('Press ESC to stop Ascii download first', 1);
          end;
        end;
        InfoFlag169Value := 0;
        if ((LastKeyIndex=328) and GetWinPick4) then
        begin
          RunTermUI2;
          InfoFlag169Value := 1;
        end
        else
        begin
          if (KeysNum3Index<>0) then
          begin
            LastKeyIndex := KeysNum3Index;
            KeysNum3Index := 0;
          end
          else
            InfoFlag169Flag := GetTermUtilUpload;
        end;
        if (InfoFlag169Value=0) then
        begin
          case LastKeyWord of
            0..255:
            begin
              if ((MainNum2Value<>0) and ((SetuFlag25Value<>0) and (LastKeyWord<256))) then
              begin
                {$I+}write(MainBuf2File, '['+LastKeyCh+','+HexOctet(LastKeyValue)+']'); {$I-}
              end;
              if (UIFlag45Value=0) then
              begin
                KeysFlag6Value := 1;
                SetTermUtil8(LastKeyIndex, 1);
                if (KeysFlag21Value<>0) then
                  PositionTermUtil4(LastKeyValue);
              end
              else
                PositionTermUtil3(LastKeyValue);
            end;
            315..324, 389, 390:
            begin
              if (LastKeyWord>=389) then
                dec(LastKeyIndex, 64);
              UIFlag18Value := 1;
              UpperTermUtilDial(PString(@DialBuf4Buffer[(LastKeyIndex - 298)].f)^, 0);
              UIFlag18Value := 0;
            end;
            340..349, 391, 392:
            begin
              if (LastKeyWord>=391) then
                dec(LastKeyIndex, 41);
              UIFlag18Value := 1;
              UpperTermUtilDial(PString(@DialBuf4Buffer[(LastKeyIndex - 301)].f)^, 0);
              UIFlag18Value := 0;
            end;
            350..359, 393, 394:
            begin
              if (LastKeyWord>=393) then
                dec(LastKeyIndex, 33);
              if (GetWinPick4 or (DialFlag4Value<>0)) then
              begin
                DialFlag4Value := 0;
                if (UpperString(PString(@SetuBuf13Buffer[(LastKeyIndex - 349)].f)^)='@HELP') then
                  ShowContextHelp
                else
                begin
                  for ConfNum7Index := 1 to 10 do
                    InfoBuf212Buffer[ConfNum7Index].f := 0;
                  KeysBuf3Value := 0;
                  if (SetuBuf13Buffer[(LastKeyIndex - 349)].f<>0) then
                    RunExternalProgram('', PString(@SetuBuf13Buffer[(LastKeyIndex - 349)].f)^, 0, 0, 1);
                end;
              end
              else
                UpperTermUtilDial(PString(@InfoBuf4Buffer[(LastKeyIndex - 349)].f)^, 0);
            end;
            272:
            begin
              if (DialNum15Value=0) then
                ShowErrorMessage('Autologon is not in use right now', 1)
              else
              begin
                DialNum15Value := 0;
                DialFlag37Value := 0;
                ShowErrorMessage('Autologon has been disabled', 1);
              end;
            end;
            273:
              RunTermUI;
            274:
            begin
              KeysFlag21Flag := (KeysFlag21Value=0);
              ShowErrorMessage('Local echo '+OnOff(KeysFlag21Value), 1);
            end;
            275:
              ShowConfigDownload(DialFlag39Value);
            276:
            begin
              ShowConfigTerminal(DialFlag40Value, 1, 0);
              TermUtilAssignFile4(PString(@InfoBuf131Buffer2[DialFlag40Value].f)^);
              LastKeyIndex := 0;
            end;
            277:
            begin
              if (UIFlag45Value<>0) then
              begin
                if (UIFlag35Buffer[UIFlag36Value].f<>0) then
                  PutString(SwapBytesPtr, '**EMSI_TCH3C60'#13);
                ShowTermUIScreen(0);
              end
              else
                ShowTermUIScreen(1);
            end;
            278:
              RunTermUI4;
            279:
              RunTermUI3(DialFlag2Value, DialFlag3Value);
            280:
              ShowSetupGen2;
            281:
              ShowConfigDevice2;
            286:
            begin
              if ReportDialogsEditor('') then;
            end;
            287:
            begin
              if GetWinPick4 then
                RunDialLog
              else
              begin
                if ((word(FidoNum7Index)<>65535) and ((StarFlag21Value<>0) and (PDataView(
  PhonBuf9Buffer[FidoNum7Index])^.Val<>0))) then
                begin
                  UpperTermUtilDial(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Temp3+#13, 0);
                  TimeTermUtil('Password from phonebook send', 7, 1);
                end
                else
                begin
                  if ((word(FidoNum7Index)<>65535) and ((StarFlag21Value<>0) and (PDataView(
  PhonBuf9Buffer[FidoNum7Index])^.Val=0))) then
                  begin
                    ConfNum7Index := 0;
                    if (UserBuf26Buffer[UIFlag36Value].f<>0) then
                      ConfNum7Index := ShowDialogs('Enter password for   : '+PDataView(
  PhonBuf9Buffer[FidoNum7Index])^.Temp, 'Enter password and send',
  'Send default user password', 0, 1)
                    else
                    begin
                      if (ConfirmChoice('No password defined enter new ?', 0, 1)<>0) then
                        ConfNum7Index := 1;
                    end;
                    if (ConfNum7Index=1) then
                    begin
                      DialFlag6Value := 1;
                      SetDialogsPassword(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Val);
                      repeat
                        ConfNum8Index := ShowTermUtil2(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Val, 'Enter password',
  24, AllCharsView);
                      until ((ConfNum8Index=27) or DialogsAllocBufferPassword(PDataView(
  PhonBuf9Buffer[FidoNum7Index])^.Val, 24));
                      DialFlag6Value := 0;
                      if (ConfNum8Index=13) then
                      begin
                        UpperTermUtilDial(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Temp3+#13, 0);
                        TimeTermUtil('Password from phonebook send', 7, 1);
                      end;
                    end
                    else
                    begin
                      if (ConfNum7Index=2) then
                      begin
                        UpperTermUtilDial(PString(@UserBuf26Buffer[UIFlag36Value].f)^+#13, 0);
                        TimeTermUtil('Default password send', 7, 1);
                      end;
                    end;
                  end
                  else
                  begin
                    if (UserBuf26Buffer[UIFlag36Value].f<>0) then
                    begin
                      UpperTermUtilDial(PString(@UserBuf26Buffer[UIFlag36Value].f)^+#13, 0);
                      TimeTermUtil('Default password send', 7, 1);
                    end
                    else
                      ShowErrorMessage('No default password defined', 1);
                  end;
                end;
              end;
            end;
            288:
              ReportPhoneBkMemory((-1));
            289:
              FileMgrShowHelp(0);
            290:
              ShowErrorMessage('Scripts will soon be available', 1);
            291:
            begin
              InfoFlag169Value := 1;
              if (InfoFlag40Value<>0) then
                InfoFlag169Value := ConfirmChoice('Are you sure you want to hang-up', 0, 1);
              if (InfoFlag169Value<>0) then
              begin
                ShowTermUtil('Terminating call');
                ReportDialogsCarrier2(0);
                CloseWindow;
                RunTermUtil2('Manual hangup');
              end;
            end;
            292:
              ShellInDirectory(SetuBuf20Text);
            293:
              ShowDialogs4;
            294:
              TermUtilAssignFileCapture(1);
            300:
              TermUIAssignFileSend;
            302:
            begin
              if (UIFlag45Value=0) then
                PositionTermUtil5;
            end;
            303:
              KeysNum3Index := ShowDialogsMenu;
            304:
              RunTermUI2;
            305:
            begin
              UpperTermUtilDial(PString(@UserBuf24Buffer[UIFlag36Value].f)^+#13, 0);
              TimeTermUtil('Active username send ('+PString(@UserBuf24Buffer[UIFlag36Value].f)^+')', 7, 1);
            end;
            306:
              RunTermUI6;
            340..349:
            begin
            end;
            360:
            begin
              inc(DialFlag9Value);
              if (DialFlag9Value>3) then
                DialFlag9Value := 1;
            end;
            361:
            begin
              inc(DialFlag10Value);
              if (DialFlag10Value>4) then
                DialFlag10Value := 1;
            end;
            362:
              KeysFlag23Value := 1;
            363:
              IemsiUnpackDateSession(0);
            364:
              ShowFileTagsScreen;
            365:
              RunFileTags5(0);
            366:
            begin
              InitRegInfo;
              RunFidoMail6(0, '', 0);
            end;
            367:
              RunDialLog3;
            368:
              TermUIAssignFileSend2;
            369:
              ShowCdPlayerTime;
            373:
            begin
              ShowTermUtil('Sending Break');
              KeysLong2View(SwapBytesCount);
              CloseWindow;
            end;
            376:
            begin
              KeysFlag9Flag := (KeysFlag9Value=0);
              if (KeysFlag9Value<>0) then
                SetuFlagValue := (SetuFlagValue or 1)
              else
                SetuFlagValue := (SetuFlagValue and 254);
              ShowErrorMessage('Sound '+UpperString(OnOff(KeysFlag9Value)), 1);
            end;
            377:
            begin
              if (GetSoundQ<>0) then
              begin
                SetSoundQ2;
                ShowErrorMessage('Music buffer has been flushed', 1);
              end
              else
              begin
                KeysFlag2Flag := (KeysFlag2Value=0);
                if (KeysFlag2Value<>0) then
                  SetuFlagValue := (SetuFlagValue or 2)
                else
                  SetuFlagValue := (SetuFlagValue and 253);
                ShowErrorMessage('ANSI music '+UpperString(OnOff(KeysFlag2Value)), 1);
              end;
            end;
            378:
            begin
              KeysFlag20Flag := (KeysFlag20Value=0);
              InfoFlag169Value := KeysFlag20Value;
              SetDialogs3;
              KeysFlag20Value := InfoFlag169Value;
            end;
            379:
            begin
              KeysFlag19Flag := (KeysFlag19Value=0);
              ShowErrorMessage('Logfile '+UpperString(OnOff(KeysFlag19Value)), 1);
            end;
            380:
            begin
              KeysFlag22Flag := (KeysFlag22Value=0);
              ShowErrorMessage('Add linefeeds '+UpperString(OnOff(KeysFlag22Value)), 1);
            end;
            381:
            begin
              KeysFlag12Flag := (KeysFlag12Value=0);
              DialFlag37Value := KeysFlag12Value;
              ShowErrorMessage('IEMSI '+UpperString(OnOff(KeysFlag12Value)), 1);
            end;
            382:
            begin
              KeysFlag15Flag := (KeysFlag15Value=0);
              UIFlag32Value := KeysFlag15Value;
              ShowErrorMessage('Change statusline (Ctrl) '+UpperString(OnOff(UIFlag32Value)), 1);
            end;
            383:
            begin
              KeysFlag16Flag := (KeysFlag16Value=0);
              UIFlag33Value := KeysFlag16Value;
              ShowErrorMessage('Change statusline (Alt) '+UpperString(OnOff(UIFlag33Value)), 1);
            end;
            384:
            begin
              KeysFlag17Flag := (KeysFlag17Value=0);
              UIFlag34Value := KeysFlag17Value;
              ShowErrorMessage('Change statusline (Ctrl+Shift) '+UpperString(OnOff(UIFlag34Value)), 1);
            end;
            385:
            begin
              KeysFlag18Flag := (KeysFlag18Value=0);
              ShowErrorMessage('Auto open capture  '+UpperString(OnOff(KeysFlag18Value)), 1);
            end;
            387:
              SetTermUI;
          end;
        end;
      end
      else
        SetTermUtil8(LastKeyIndex, 0);
    end;
    StartClock(6);                                                      { Mark the start of the interval. }
    if (DialFlag25Value<>0) then
      RunMouseDrv;
  end;
  if ((StarFlag19Value=0) and GetWinPick7) then
  begin
    StarFlag19Value := 1;
    KeysFlag5Value := 1;
    if (UIFlag45Value<>0) then
      ShowTermUIScreen(0);
    KeysFlag13Value := KeysFlag20Value;
    SetTermUtil(0);
    if ((ScreenRowsValue=25) and (KeysFlag20Value<>0)) then
    begin
      KeysFlag20Value := 0;
      SetDialogs3;
      KeysFlag20Value := 0;
    end;
    ShowErrorMessage('Doorway mode is ON', 1);
  end;
  if ((StarFlag19Value<>0) and (not GetWinPick7)) then
  begin
    StarFlag19Value := 0;
    KeysFlag5Value := 0;
    ShowErrorMessage('Doorway mode is OFF', 1);
    KeysFlag20Value := KeysFlag13Value;
    if (KeysFlag13Value<>0) then
    begin
      SetDialogs3;
      RunTermUtil5(StarFlag16Value, StarFlag17Value);
    end;
    SetTermUtil(1);
  end;
  if (UIFlag45Value=0) then
    RunTermEmul11(0, 0);
  if (UILong2View(SwapBytesCount)<>0) then
  begin
    KeysFlag7Value := 1;
    RunMouseDrv2;
    StartClock(6);                                                      { Mark the start of the interval. }
    while ((UILong2View(SwapBytesCount)<>0) and (ElapsedSecs(6)<1)) do
    begin
      if (KeyReady=0) then
        StartClock(6);
      if TermUtilCopyData(RegFFlag2Value) then
        PositionTermUtil4(RegFFlag2Value);
    end;
    if (DialFlag25Value<>0) then
      RunMouseDrv;
  end
  else
    RunTaskEnv2;
  if (ConfFlag45Value<>0) then
  begin
    if ((KeysFlag11Value<>0) and ((InfoFlag77Value<>0) and (pos('**'#24'B01', StarFlag6Text)<>0))) then
    begin
      if (ConfFlag51Value<>0) then
        ProtFlag22Value := 2
      else
        ProtFlag22Value := 1;
      TermUtilClearBuffer;
      RunExtProto;
    end
    else
    begin
      if ((KeysFlag11Value<>0) and ((pos('ZAP'+ProtBuf8Text, StarFlag6Text)<>0) or ((ConfFlag51Value<>0) and (pos(
  '**'#24'B0', StarFlag6Text)<>0)))) then
      begin
        XferNumValue := ProtFlag21Value;
        RunXferWin3(DialNum3Index, SwapBytesIndex, 1, 9, 0, '');
      end
      else
      begin
        if ((KeysFlag10Value<>0) and (pos(ProtBuf8Text, StarFlag6Text)<>0)) then
        begin
          XferNumValue := ProtFlag21Value;
          RunXferWin3(DialNum3Index, SwapBytesIndex, 1, 6, 0, '');
        end
        else
        begin
          for UILong4Index := 10 to 21 do
          begin
            if ((ProtFlag6Buffer[UILong4Index].f<>0) and ((ProtFlag8Buffer[UILong4Index].f<>0) and ((
  ProtBuf7Buffer[UILong4Index].f<>0) and (pos(
  ProtBuf7Buffer3[UILong4Index].f, StarFlag6Text)<>0)))) then
            begin
              TimeTermUtil('Auto-download: '+ProtBuf2Buffer[UILong4Index].f, 4, 1);
              ExtProtoFindFileDownload2(UILong4Value);
              fillchar(StarFlag6Value, 256, 0);
              StarFlag6Value := 255;
              StartClock(6);                                            { Mark the start of the interval. }
            end;
          end;
        end;
      end;
    end;
  end;
  if ((ElapsedSecs(7) mod 10)=4) then
    SetTermUtil7;
  if ((KeysFlag8Value=0) and UpperTermUtil) then
    DrawDialogsCall(FileFlag15Text);
  if ((KeysFlag8Value<>0) and ((DialFlag37Value<>0) and (DialFlag44Value=0))) then
  begin
    if ((DialNum15Value<>0) and (pos('!I', UpperString(PString(@EmsiBuf2Buffer[DialNum15Value].f)^))<>0)) then
      DialFlag37Value := 0
    else
    begin
      if (pos('**EMSI_IRQ8E08'#13, UpperString(StarFlag6Text))<>0) then
      begin
        InitRegInfo;
        ScanWinPick;
        if (UserBuf24Buffer[UIFlag36Value].f<>0) then
          IemsiAllocBufferServer
        else
        begin
          ShowErrorMessage('No username defined, IEMSI aborted', 1);
          DialFlag37Value := 0;
        end;
      end;
      if (DialFlag44Value<>0) then
        DialNum15Value := 0;
    end;
  end;
  if ((DialNum15Value<>0) and (KeysFlag8Value<>0)) then
    ReportEmsiReqPassword;
  if (UIFlag35Buffer[UIFlag36Value].f<>0) then
  begin
    if (pos('**EMSI_CHTF5D4'#13, UpperString(StarFlag6Text))<>0) then
    begin
      TermUtilClearBuffer;
      WaitTicks(20);
      UpperTermUtilDial('**EMSI_ACKA490'#13, 0);
      if (UIFlag45Value=0) then
      begin
        ShowTermUIScreen(0);
        TimeTermUtil('(Alt-Y) Chat requested', 10, 0);
      end;
    end;
    if (pos('**EMSI_TCH3C60'#13, UpperString(StarFlag6Text))<>0) then
    begin
      TermUtilClearBuffer;
      WaitTicks(20);
      UpperTermUtilDial('**EMSI_ACKA490'#13, 0);
      if (UIFlag45Value<>0) then
      begin
        ShowErrorMessage('(Alt-Y) Chat terminate requested', 0);
        ShowTermUIScreen(0);
      end;
    end;
  end;
  if ((DialFlag43Value<>0) and ((KeysFlag8Value<>0) and (pos(#13#255'þþý'#7'TER_REQ'#12, StarFlag6Text)<>0))) then
  begin
    PositionTermUtil5;
    if (UIFlag45Value<>0) then
    begin
      ShowTermUIScreen(0);
      ShowTermUIScreen(0);
    end;
    PutString(SwapBytesPtr, FormatLoginMac2(0)+#13#10);
    PutString(SwapBytesPtr, GetStrUtil13(FidoNum6Text, 666));
    for ConfNum7Index := 1 to 10 do
    begin
      if (UserBuf24Buffer[ConfNum7Index].f<>0) then
        PutString(SwapBytesPtr, PString(@UserBuf24Buffer[ConfNum7Index].f)^+#13#10);
    end;
    PutString(SwapBytesPtr, InfoBuf184Text+#13#10);
    PutString(SwapBytesPtr, UserBuf28Text+#13#10);
    PutString(SwapBytesPtr, 'Country: '+LongStr(SetuNum10Word)+#13#10);
    WaitTicks(400);
    while TermUtilCopyData(RegFFlag2Value) do
    begin
    end;
    TermUtilClearBuffer;
    UINum9Index := 0;
    for ConfNum8Word := 0 to (ConfNum5Word - 1) do
      PDataView(ShellEntryPtr)^.Buf2[ConfNum8Index] := 32;
    PositionTermUtil5;
  end;
  if (KeysFlag23Value<>0) then
  begin
    KeysFlag23Value := 0;
    LastKeyIndex := 0;
Branch:
    repeat
      if TermUtilCopyData(RegFFlag2Value) then
      begin
        PositionTermUtil4(RegFFlag2Value);
        goto Branch;
      end;
      while ((UILong2View(SwapBytesCount)=0) and (not GetMouseDrv3)) do
      begin
        StartClock(2);                                                  { Mark the start of the interval. }
        OpenWindow(1, ScreenRowsValue, ScreenColsValue, ScreenRowsValue, 0, 0, 0, 0, 0, '');
        RunWindows4;
        while ((UILong2View(SwapBytesCount)=0) and ((KeyReady=0) and (InfoFlag26Value>=ElapsedSecs(2)))) do
        begin
          MainFlag18Value := MainFlag9Value;
          WriteAt(1, 1, PadRight('Pause: sending ASCII #'+LongStr(SetuFlag16Value)+' in '+NumberField((InfoFlag26Value -
  ElapsedSecs(
  2)), 3)+' seconds, press any key to abort', ScreenColsValue));
          WaitTicks(100);
        end;
        CloseWindow;
        if ((KeyReady=0) and (UILong2View(SwapBytesCount)=0)) then
          UILongView(SwapBytesCount, SetuFlag16Value);
      end;
    until (KeyReady<>0);
    LastKeyIndex := ReadKeyCode;
    LastKeyIndex := 0;
    KeysFlag23Value := 0;
    StartClock(6);
  end;
  if (KeysFlagValue<>0) then
    LoginMacReadDate;
  if ((ElapsedSecs(7) mod 5)=4) then
    TermUtilReadDate;
  if (LastKeyIndex=301) then
  begin
    if GetApCom3(DialNum3Index, SwapBytesIndex) then
    begin
      ConfFlag20Value := 88;
      ConfNum7Index := ShowDialogs2('Carrier Detect is high', 'Exit', 'Don''t exit', 'Hangup & Exit', 2, 2);
      if (ConfNum7Index=1) then
        LastKeyWord := 65535
      else
      begin
        if (ConfNum7Index=3) then
        begin
          ReportDialogsCarrier2(0);
          LastKeyWord := 65535;
        end;
      end;
    end
    else
      ConfirmTermUtil;
  end;
end;
{ Read the configuration and enter the terminal. }
procedure StartSession;
begin
  StartupReadBlockCall;
  if (not StartupAssignFile) then
  begin
    ShowTermUtil('Error reading TERMINAT.DAT, please reinstall');
    ReadKeyCode;
    CloseWindow;
    RunStartup3;
    halt(0);
  end;
  if (DialFlag15Value=7) then
    InfoFlag6Value := 0
  else
    InfoFlag63Value := 1;
  if (InfoFlag6Value<>0) then
  begin
    KeysFlag9Value := 1;
    SetuFlag12Value := 1;
    SetuFlag13Value := 1;
    InfoFlag34Value := 0;
    InfoFlag35Value := 1;
    InfoFlag46Value := 0;
    InfoFlag59Value := 1;
    KeysFlag12Value := 0;
  end;
  randomize;
  if ((random(4)=2) and ((InfoFlag142Value=2) and (DialFlag15Value=7))) then
    StarFlagValue := 1;
  ConfNum7Index := 7;
  if ((ConfNum7Word + 6)<ElapsedSecs(1)) then
  begin
    StarNum8Index := 0;
    StarFlag20Value := (random(3) + 7);
  end;
  if (pos('/HOST', OverBufText)<>0) then
  begin
    OverBufValue := 0;
    RunHostMode;
  end
  else
  begin
    if (pos('/POINT', OverBufText)<>0) then
    begin
      WaitTicks(200);
      FlushInBuffer(DialNum3Index, SwapBytesIndex);
      OverBufValue := 0;
      RunFidoMail6(0, '', 0);
      LastKeyWord := 65535;
    end
    else
    begin
      if (pos('/BOSS', OverBufText)<>0) then
      begin
        ConfNum7Index := (pos('/BOSS', OverBufText) + 5);
        ConfNum8Index := 0;
        if ((OverBufBuffer[ConfNum7Index]=58) and (OverBufBuffer[(ConfNum7Index + 1)] in [48..56])) then
        begin
          ConfNum8Index := StrUtilParseNumber(OverBufBuffer2[(ConfNum7Index + 1)]);
          if ((ConfNum8Word<0) or (ConfNum8Word>8)) then
            ConfNum8Index := 1;
        end;
        if (ConfNum8Index=0) then
        begin
          ConfNum7Index := 0;
          for ConfNum7Index := 1 to 8 do
          begin
            if ((UserBuf34Buffer[ConfNum7Index].f<>0) and (FidoFlag10Buffer[ConfNum7Index].f<>0)) then
              inc(ConfNum7Index);
          end;
          if ((ConfNum7Index=0) or ((ConfNum7Index=1) and (KeysBuf2Value<>0))) then
            ConfNum8Index := 1;
        end;
        OverBufValue := 0;
        WaitTicks(200);
        FlushInBuffer(DialNum3Index, SwapBytesIndex);
        RunFidoMail6(1, '', ConfNum8Index);
        LastKeyWord := 65535;
      end
      else
      begin
        if (pos('/CALL:', OverBufText)<>0) then
        begin
          RunFidoMail6(1, ReplaceChars(TrimRight(copy(OverBufText, (pos('/CALL:', OverBufText) + 6), 255)), [32], 95), 0);
          OverBufValue := 0;
          LastKeyWord := 65535;
        end
        else
        begin
          if (pos('/DIAL:', OverBufText)<>0) then
          begin
            PhoneIOReadBlockPhonebook;
            if (StarFlag21Value<>0) then
            begin
              UpperPhoneBk(copy(OverBufText, (pos('/DIAL:', OverBufText) + 6), 3));
              ReportPhoneBkMemory(1);
            end;
          end
          else
          begin
            if (KeysFlag20Value=0) then
              ShowErrorMessage('Press Alt-Z for help', 0);
            if (InfoFlag38Value<>0) then
              ReportPhoneBkMemory((-1));
          end;
        end;
      end;
    end;
  end;
  repeat
    HandleTerminalKeys;
  until (LastKeyWord>=65534);
  if ((word(LastKeyIndex)=65534) and GetApCom3(DialNum3Index, SwapBytesIndex)) then
  begin
    ShowTermUtil('Inactivity, hanging up');
    ReportDialogsCarrier2(0);
    CloseWindow;
  end;
  RunStartup3;
end;
end.
