{ Start-up, configuration upgrade. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit Startup;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function GetStartup(Arg: string): longint;
procedure RunStartup;
function StartupAssignFile: boolean;
procedure StartupReadBlockCall;
procedure RunStartup3;
procedure StartupGetDirectoryInformation;
implementation
uses TermLogo, Config, Dialogs, TermUI, InfoText, SetupGen, TermUtil, FileMgr, ApUart, RegInfo, LoginMac, FileUtil,
  TermEmul, SoundQ, PhoneIO, CpuProbe, ApPort, StrCase, WinPick, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil, HexTools,
  Country, Calendar, OpCrt;
type
  TBlock190=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TBlock29=record case byte of 0: (f: byte); 1: (x: array[1..29] of byte) end;
  TBlock3=record case byte of 0: (f: byte); 1: (x: array[1..3] of byte) end;
  TBlock4=record case byte of 0: (f: byte); 1: (x: array[1..4] of byte) end;
  TBlock42=record case byte of 0: (f: integer); 1: (x: array[1..4] of byte) end;
  TBlock56=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte);
    1: (Buf2: array[0..254] of byte) end;
  TVariantFieldRec=record case word of 0: (Val2: byte);
    1: (Buf3: array[1..9] of byte);
    2: (Filler: array[1..1] of byte; Total: longint);
    3: (Filler2: array[1..4] of byte; Val3: byte);
    4: (Filler3: array[1..5] of byte; Total2: longint) end;
  TVariantFieldRec2=record case word of 0: (Val4: byte);
    1: (Buf4: array[1..912] of byte);
    2: (Filler4: array[1..7] of byte; Val5: byte) end;
  TVariantFieldRec3=record case word of 0: (Temp: TByteArray192);
    1: (Val6: byte);
    2: (Buf5: array[1..192] of byte);
    3: (Buf6: array[0..63] of TBlock3);
    4: (Filler5: array[1..4] of byte; Buf7: array[1..62] of TBlock3);
    5: (Filler6: array[1..5] of byte; Buf8: array[1..62] of TBlock3) end;
  TVariantFieldRec4=record case word of 0: (Temp2: TByteArray192);
    1: (Buf9: array[1..192] of byte);
    2: (Buf10: array[0..63] of TBlock3);
    3: (Filler7: array[1..4] of byte; Buf11: array[1..62] of TBlock3);
    4: (Filler8: array[1..5] of byte; Buf12: array[1..62] of TBlock3) end;
  PString=^string;
  PDataView=^TDataView;
var
  UserBuf24Buffer: array[0..343] of TBlock190 absolute UserBuf24;
  UserNum2Buffer: array[0..343] of TBlock190 absolute UserNum2;
  PortIrqsBuffer: array[0..65519] of byte absolute PortIrqs;
  PortControlsBuffer: array[0..65519] of byte absolute PortControls;
  StarFlag6Buffer: array[0..65519] of byte absolute StarFlag6;
  UIFlag40Buffer: array[0..65519] of byte absolute UIFlag40;
  OverBufBuffer: array[0..65519] of byte absolute OverBuf;
  InfoBuf131Buffer2: array[0..2258] of TBlock29 absolute InfoBuf131;
  ConfFlag45Buffer: array[0..2258] of TBlock29 absolute ConfFlag45;
  PortAddressesBuffer: array[0..32759] of integer absolute PortAddresses;
  MonthAbbrevBuffer: array[0..16379] of TBlock4 absolute MonthAbbrev;
  InfoFlag15Buffer: array[0..16379] of TBlock4 absolute InfoFlag15;
  InfoBuf13Buffer2: array[0..16379] of TBlock4 absolute InfoBuf13;
  InfoFlag14Buffer: array[0..16379] of TBlock42 absolute InfoFlag14;
  PortFlag4Buffer3: array[0..1169] of TBlock56 absolute PortFlag4;
  StarFlag15Buffer: array[0..1169] of TBlock56 absolute StarFlag15;
  PhonBuf11Buffer: array[0..1169] of TBlock56 absolute PhonBuf11;
  StarFlagValue: byte absolute StarFlag;
  StarNumValue: byte absolute StarNum;
  StarNum2Value: byte absolute StarNum2;
  SetuFlagValue: byte absolute SetuFlag;
  KeysFlag2Value: byte absolute KeysFlag2;
  UartDefaultsValue: byte absolute UartDefaults;
  UIFlag9Value: byte absolute UIFlag9;
  WinPFlagValue: byte absolute WinPFlag;
  SetuFlag2Value: byte absolute SetuFlag2;
  InfoFlagValue: byte absolute InfoFlag;
  StarFlag2Value: byte absolute StarFlag2;
  SetuNum2Value: byte absolute SetuNum2;
  StarNum3Value: byte absolute StarNum3;
  StarFlag3Value: byte absolute StarFlag3;
  StarFlag4Value: byte absolute StarFlag4;
  PortFlag2Value: byte absolute PortFlag2;
  PortFlag3Value: byte absolute PortFlag3;
  StarFlag5Value: byte absolute StarFlag5;
  StarNum4Value: byte absolute StarNum4;
  Val7: byte absolute FileMode;
  FileBuf2Value: byte absolute FileBuf2;
  MainNumValue: byte absolute MainNum;
  DialFlag9Value: byte absolute DialFlag9;
  DialFlag10Value: byte absolute DialFlag10;
  UIFlag18Value: byte absolute UIFlag18;
  UINum14Value: byte absolute UINum14;
  DialFlag12Value: byte absolute DialFlag12;
  WindFlag9Value: byte absolute WindFlag9;
  StarFlag7Value: byte absolute StarFlag7;
  DialFlag13Value: byte absolute DialFlag13;
  DialFlag14Value: byte absolute DialFlag14;
  StarFlag8Value: byte absolute StarFlag8;
  UINum16Value: byte absolute UINum16;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  StarFlag9Value: byte absolute StarFlag9;
  StarFlag10Value: byte absolute StarFlag10;
  StarFlag11Value: byte absolute StarFlag11;
  StarBuf4Value: byte absolute StarBuf4;
  UIFlag28Value: byte absolute UIFlag28;
  StarFlag12Value: byte absolute StarFlag12;
  StarFlag13Value: byte absolute StarFlag13;
  SetuFlag5Value: byte absolute SetuFlag5;
  SetuFlag6Value: byte absolute SetuFlag6;
  SetuFlag7Value: byte absolute SetuFlag7;
  SetuFlag8Value: byte absolute SetuFlag8;
  SetuFlag9Value: byte absolute SetuFlag9;
  SetuNum3Value: byte absolute SetuNum3;
  SetuNum4Value: byte absolute SetuNum4;
  UserNumValue: byte absolute UserNum;
  DialFlag15Value: byte absolute DialFlag15;
  InfoFlag6Value: byte absolute InfoFlag6;
  StarLong5Value: byte absolute StarLong5;
  StarFlag14Value: byte absolute StarFlag14;
  UserFlagValue: byte absolute UserFlag;
  SetuFlag10Value: byte absolute SetuFlag10;
  SetuFlag11Value: byte absolute SetuFlag11;
  SetuFlag12Value: byte absolute SetuFlag12;
  SetuFlag13Value: byte absolute SetuFlag13;
  InfoFlag7Value: byte absolute InfoFlag7;
  InfoFlag8Value: byte absolute InfoFlag8;
  SetuFlag14Value: byte absolute SetuFlag14;
  StarFlag15Value: byte absolute StarFlag15;
  MainFlag8Value: byte absolute MainFlag8;
  MainFlag9Value: byte absolute MainFlag9;
  InfoFlag9Value: byte absolute InfoFlag9;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoBuf13Value: byte absolute InfoBuf13;
  InfoFlag25Value: byte absolute InfoFlag25;
  SetuFlag18Value: byte absolute SetuFlag18;
  SetuFlag23Value: byte absolute SetuFlag23;
  DialFlag23Value: byte absolute DialFlag23;
  DialFlag24Value: byte absolute DialFlag24;
  KeysFlag9Value: byte absolute KeysFlag9;
  DialFlag25Value: byte absolute DialFlag25;
  InfoFlag41Value: byte absolute InfoFlag41;
  InfoFlag44Value: byte absolute InfoFlag44;
  InfoFlag45Value: byte absolute InfoFlag45;
  InfoFlag46Value: byte absolute InfoFlag46;
  InfoFlag47Value: byte absolute InfoFlag47;
  MainFlag13Value: byte absolute MainFlag13;
  MainFlag14Value: byte absolute MainFlag14;
  InfoFlag49Value: byte absolute InfoFlag49;
  InfoFlag50Value: byte absolute InfoFlag50;
  UIFlag32Value: byte absolute UIFlag32;
  UIFlag33Value: byte absolute UIFlag33;
  UIFlag34Value: byte absolute UIFlag34;
  InfoFlag55Value: byte absolute InfoFlag55;
  InfoFlag59Value: byte absolute InfoFlag59;
  DialFlag27Value: byte absolute DialFlag27;
  SetuFlag25Value: byte absolute SetuFlag25;
  SetuFlag26Value: byte absolute SetuFlag26;
  InfoFlag63Value: byte absolute InfoFlag63;
  ModeFlag3Value: byte absolute ModeFlag3;
  ModeBuf20Value: byte absolute ModeBuf20;
  ModeFlag4Value: byte absolute ModeFlag4;
  InfoFlag95Value: byte absolute InfoFlag95;
  InfoBuf132Value: byte absolute InfoBuf132;
  KeysFlag12Value: byte absolute KeysFlag12;
  InfoFlag106Value: byte absolute InfoFlag106;
  HelpBuf8Value: byte absolute HelpBuf8;
  DialFlag33Value: byte absolute DialFlag33;
  MainNum2Value: byte absolute MainNum2;
  ConfNum7Value: byte absolute ConfNum7;
  UIBuf12Value: byte absolute UIBuf12;
  StarBuf6Value: byte absolute StarBuf6;
  ProgBufValue: byte absolute ProgBuf;
  StarFlag16Value: byte absolute StarFlag16;
  StarFlag17Value: byte absolute StarFlag17;
  InfoFlag169Value: byte absolute InfoFlag169;
  FileFlag15Value: byte absolute FileFlag15;
  StarFlag18Value: byte absolute StarFlag18;
  StarFlag19Value: byte absolute StarFlag19;
  UIFlag45Value: byte absolute UIFlag45;
  SetuNum11Value: byte absolute SetuNum11;
  KeysFlag15Value: byte absolute KeysFlag15;
  KeysFlag16Value: byte absolute KeysFlag16;
  KeysFlag17Value: byte absolute KeysFlag17;
  SetuFlag31Value: byte absolute SetuFlag31;
  KeysFlag18Value: byte absolute KeysFlag18;
  DialFlag37Value: byte absolute DialFlag37;
  KeysFlag19Value: byte absolute KeysFlag19;
  KeysFlag20Value: byte absolute KeysFlag20;
  DialFlag39Value: byte absolute DialFlag39;
  ProtFlag22Value: byte absolute ProtFlag22;
  DialFlag40Value: byte absolute DialFlag40;
  StarFlag20Value: byte absolute StarFlag20;
  StarFlag21Value: byte absolute StarFlag21;
  MainNum3Value: byte absolute MainNum3;
  DialFlag45Value: byte absolute DialFlag45;
  DialNum15Value: byte absolute DialNum15;
  StarFlag22Value: byte absolute StarFlag22;
  MainFlag16Value: byte absolute MainFlag16;
  ConfFlag54Value: byte absolute ConfFlag54;
  ConfLong2Value: byte absolute ConfLong2;
  StarFlag23Value: byte absolute StarFlag23;
  StarFlag24Value: byte absolute StarFlag24;
  OverBufValue: byte absolute OverBuf;
  MainFlag17Value: byte absolute MainFlag17;
  InfoFlag171Value: byte absolute InfoFlag171;
  SetuFlag32Value: byte absolute SetuFlag32;
  MainFlag18Value: byte absolute MainFlag18;
  ConfigCharsView: TSB absolute ConfigChars;
  StarBuf3View: file absolute StarBuf3;
  UserBuf7View: file absolute UserBuf7;
  StarBuf5View: file absolute StarBuf5;
  ConfBuf10View: file absolute ConfBuf10;
  StarBuf3View2: TDataFile absolute StarBuf3;
  StarBuf5View2: TDataFile absolute StarBuf5;
  UINum14View: shortint absolute UINum14;
  UIFlag5Index: integer absolute UIFlag5;
  LastKeyIndex: integer absolute LastKey;
  Idx: integer absolute ExitCode;
  VideoSegIndex: integer absolute VideoSeg;
  InfoNum5Index: integer absolute InfoNum5;
  StarNum6Index: integer absolute StarNum6;
  ConfNum5Index: integer absolute ConfNum5;
  SetuNum10Index: integer absolute SetuNum10;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UINum17Index: integer absolute UINum17;
  HostNum3Index: integer absolute HostNum3;
  StarNum7Index: integer absolute StarNum7;
  InfoNum24Index: integer absolute InfoNum24;
  InfoNum25Index: integer absolute InfoNum25;
  PhonNum9Index: integer absolute PhonNum9;
  InfoNum27Index: integer absolute InfoNum27;
  InfoNum28Index: integer absolute InfoNum28;
  InfoBuf214Index: integer absolute InfoBuf214;
  StarNum8Index: integer absolute StarNum8;
  StarFlag25Index: integer absolute StarFlag25;
  WindFlag21Index: integer absolute WindFlag21;
  DosStatus: integer absolute DosError;                           { DOS result code }
  StarLong3Count: longint absolute StarLong3;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  Branch: longint absolute ErrorAddr;
  Branch2: longint absolute RandSeed;
  SwapBytesCount: longint absolute SwapBytes;
  UserLongCount: longint absolute UserLong;
  StarLong5Count: longint absolute StarLong5;
  StarLong6Count: longint absolute StarLong6;
  HostNum2Count: longint absolute HostNum2;
  PhonLong17Count: longint absolute PhonLong17;
  StarLong7Count: longint absolute StarLong7;
  StarLong8Count: longint absolute StarLong8;
  StarLong9Count: longint absolute StarLong9;
  DialLong2Count: longint absolute DialLong2;
  HelpLong2Count: longint absolute HelpLong2;
  StarLong10Count: longint absolute StarLong10;
  ConfLong2Count: longint absolute ConfLong2;
  ConfLong3Count: longint absolute ConfLong3;
  StarLong11Count: longint absolute StarLong11;
  StarFlag5Flag: boolean absolute StarFlag5;
  SetuFlag4Flag: boolean absolute SetuFlag4;
  StarFlag18Flag: boolean absolute StarFlag18;
  StarFlag22Flag: boolean absolute StarFlag22;
  StarLongPtr: pointer absolute StarLong;
  Addr: pointer absolute ExitProc;
  ShellEntryPtr: pointer absolute ShellEntry;
  ShellExitPtr: pointer absolute ShellExit;
  WinPLong2Ptr: pointer absolute WinPLong2;
  StarLong4Ptr: pointer absolute StarLong4;
  UIBuf13View: TStr12 absolute UIBuf13;
  MenuNumView: TStr1 absolute MenuNum;
  MenuNum2View: TStr1 absolute MenuNum2;
  StrUNumView: TStr1 absolute StrUNum;
  StrUFlagView: TStr1 absolute StrUFlag;
  BlankFieldText: string absolute BlankField;
  FidoNum6View: TStr30 absolute FidoNum6;
  StarFlag6Text: string absolute StarFlag6;
  SetuBuf10View: TStr4 absolute SetuBuf10;
  SetuBuf11View: TStr4 absolute SetuBuf11;
  BlankFieldView: TStr5 absolute BlankField;
  InfoLong4Text: string absolute InfoLong4;
  UserBuf9Text: string absolute UserBuf9;
  UserBuf10Text: string absolute UserBuf10;
  DialFlag22Text: string absolute DialFlag22;
  InfoFlag29Text: string absolute InfoFlag29;
  UIFlag31Text: string absolute UIFlag31;
  InfoFlag30Text: string absolute InfoFlag30;
  ModeBuf20Text: string absolute ModeBuf20;
  InfoFlag71Text: string absolute InfoFlag71;
  StarBuf7View: TStr79 absolute StarBuf7;
  ShellDirectoryView: TStr79 absolute ShellDirectory;
  SetuBuf28Text: string absolute SetuBuf28;
  SetuBuf29Text: string absolute SetuBuf29;
  AvtPrefixView: TStr80 absolute AvtPrefix;
  UtilBuf18View: TStr8 absolute UtilBuf18;
  PhonBuf15View: TStr8 absolute PhonBuf15;
  InfoBuf185Text: string absolute InfoBuf185;
  UserBuf32Text: string absolute UserBuf32;
  StarBuf6Text: string absolute StarBuf6;
  StarBuf7Text: string absolute StarBuf7;
  ShellDirectoryText: string absolute ShellDirectory;
  ProgBufText: string absolute ProgBuf;
  FileFlag15Text: string absolute FileFlag15;
  FidoFlag14Text: string absolute FidoFlag14;
  ProgBuf2Text: string absolute ProgBuf2;
  OverBufText: string absolute OverBuf;
  MainBufFile: text absolute MainBuf;
  DialBuf39File: text absolute DialBuf39;
  MainBuf2File: text absolute MainBuf2;
  LastKeyWord: word absolute LastKey;
  StarNum5Word: word absolute StarNum5;
  InfoNum5Word: word absolute InfoNum5;
  StarNum6Word: word absolute StarNum6;
  SetuNum6Word: word absolute SetuNum6;
  SetuNum7Word: word absolute SetuNum7;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  EmsiNum3Word: word absolute EmsiNum3;
  EmsiNum4Word: word absolute EmsiNum4;
  EmsiNum5Word: word absolute EmsiNum5;
  EmsiNum6Word: word absolute EmsiNum6;
  EmsiNum7Word: word absolute EmsiNum7;
  StarNum7Word: word absolute StarNum7;
  InfoNum24Word: word absolute InfoNum24;
  InfoNum25Word: word absolute InfoNum25;
  PhonNum9Word: word absolute PhonNum9;
  InfoNum26Word: word absolute InfoNum26;
  EmsiNum3View: TByteArray12 absolute EmsiNum3;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
  InfoNum27View: TByteArray6 absolute InfoNum27;
var
  Buf13: array[1..4096] of integer absolute $40: $0;
  Idx2: integer absolute $40: $10;
  Num7: word absolute $40: $10;
{$F+}
{$F-}procedure StartupWriteLineData; forward; {$F+}
{$F-}procedure StartupFindFileConfiguration; forward; {$F+}
{$F-}procedure StartupAssignFile2; forward; {$F+}
procedure StartupAssignFileDevice; forward;
{ Include one character in the running CRC. }
function UpdateCrc32(b: byte; c: longint): longint;
inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/$03/$1E/>StarNum5Word/$8B/$07/
$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/
$59/$31/$D8/$89/$CB/$31/$DA);
{ Window for Runtime information. }
procedure StartupGetDirectoryInformation;
var Temp3: TStr79;
  Temp4: string absolute Temp3;
begin
  ConfNum7Index := WindFlag21Index;
  ConfNum8Index := StarFlag25Index;
  HostNum2Count := memavail;
  PhonLong17Count := maxavail;
  OpenWindow(1, 1, 80, 15, ConfFlag33Value, ConfFlag35Value, 3, 0, ConfFlag34Value, ' Runtime information ');
  RunWindows4;
  MainFlag18Value := ConfFlag33Value;
  WriteAt(0, 10, '√'+RepeatChar(196, 78)+'¥');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Free memory     '+LongStr(HostNum2Count));
  ColourRect(18, 1, 26, 1, ConfFlag36Value);
  WriteAt(32, 1, 'Largest block   '+LongStr(PhonLong17Count));
  ColourRect(48, 1, 56, 1, ConfFlag36Value);
  WriteAt(2, 2, 'Overlay');
  WriteAt(2, 3, 'Costs      '+PadRight(UserBuf32Text, 5)+PadRight(TrimChars(StrUtilDeleteText4(StarLong9Count), [32]),
  14)+'Start costs     '+
  PadRight(TrimChars(StrUtilDeleteText4(StarLong8Count), [32]), 9)+' Used today  '+TrimChars(StrUtilDeleteText4(
  StarLong6Count), [32]));
  ColourRect(18, 3, 26, 3, ConfFlag36Value);
  ColourRect(48, 3, 56, 3, ConfFlag36Value);
  ColourRect(70, 3, 77, 3, ConfFlag36Value);
  MainFlag18Value := ConfFlag36Value;
  if (StarFlag24Value<>0) then
    WriteAt(18, 2, 'In EMS')
  else
  begin
    if (StarFlag23Value<>0) then
      WriteAt(18, 2, 'In XMS')
    else
      WriteAt(18, 2, 'On disk');
  end;
  MainFlag18Value := ConfFlag35Value;
  HostNum2Count := ovrgetbuf;
  WriteAt(32, 2, 'Ovr Size        '+LongStr((HostNum2Count div 1024))+'k');
  if (HostNum2Count>StarLong11Count) then
    WriteAt(58, 2, '(Increased '+LongStr(((HostNum2Count - StarLong11Count) div 1024))+'k)');
  ColourRect(48, 2, 57, 2, ConfFlag36Value);
  WriteAt(2, 4, 'Configuration   '+StarBuf7Text);
  WriteAt(2, 5, 'Connect string  '+copy(StarBuf6Text, 1, 60));
  WriteAt(2, 6, 'Connect speed   '+LongStr(ConfLong3Count));
  WriteAt(2, 7, 'Device          '+PString(@StarFlag15Buffer[MainFlag16Value].f)^);
  getdir(0, Temp3);
  WriteAt(2, 8, 'Current path    '+copy(Temp4, 1, 60));
  WriteAt(2, 9, 'COMSPEC         '+copy(getenv('COMSPEC'), 1, 60));
  ColourRect(18, 4, 78, 9, ConfFlag36Value);
  WriteAt(2, 11, '⁄Last incoming⁄ '+copy(StarFlag6Text, 196, 60));
  WriteAt(2, 12, '≥             ¿>'+copy(StarFlag6Text, 136, 60));
  WriteAt(2, 13, '¿ƒƒƒƒƒƒƒƒƒƒHexƒ>');
  for ConfNum7Index := 0 to 29 do
    WriteAt(((ConfNum7Index*2) + 18), 13, HexOctet(StarFlag6Buffer[(ConfNum7Index + 226)]));
  while (KeyReady=0) do
    RunTaskEnv2;
  ScanWinPick;
  CloseWindow;
end;
{ Get startup. }
function GetStartup(Arg: string): longint;
var Total3: longint;
  Val8: byte;
  Temp5: TDataView absolute Arg;
begin
  if (Temp5.Val=0) then
    GetStartup := 0
  else
  begin
    Total3 := (-1);
    for Val8 := 1 to Temp5.Val do
      Total3 := UpdateCrc32(Temp5.Buf2[Val8], Total3);
    GetStartup := Total3;
  end;
end;
{$F-}
{ Write a line of text. }
procedure StartupWriteLineData;
var Val9: byte;
  Temp6: shortint absolute Val9;
  Idx3: integer;
  Val10: byte;
begin
  Val10 := 1;
  InfoFlag169Value := 0;
  for Val9 := 0 to 3 do
  begin
    Idx3 := PortAddressesBuffer[Temp6];
    if (UartTest1(Idx3) and UartTest2(Idx3)) then
    begin
      InfoFlag169Value := 1;
      Buf13[Val10] := Idx3;
      inc(Val10);
      if (Val10>4) then
        Val9 := 3;
    end;
  end;
  dec(Val10);
  Num7 := ((word(Idx2) and 61951) or word((Val10 shl 9)));
  if (InfoFlag169Value<>0) then
    writeln('Bios data area updated, ', Val10, ' serial ports')
  else
    writeln('No need to update bios data area');
end;
{$F+}
{ Check the file operation. }
function StartupAssignFile: boolean;
var Temp7: TVariantFieldRec;
  Temp8: TVariantFieldRec2;
  Buf14: array[1..80] of byte;
  Val11: byte absolute Buf14;
  Temp9: file;
  Temp10: TDataFile absolute Temp9;
begin
  assign(Temp9, GetStrUtil14('X¿H‰Õ”I0J´Ö˘', 79760, (-1161949895)));
  reset(Temp9, 1001);
  read(Temp10, Val11);
  close(Temp9);
  if (ioresult=0) then
  begin
    StartupAssignFile := true;
    Branch2 := Temp7.Total2;
    for ConfNum7Word := ofs(Temp8.Val4) to ofs(Temp7.Val3) do
      mem[sseg: ConfNum7Index] := (mem[sseg: ConfNum7Index] xor random(256));
    HostNum2Count := (-1);
    for ConfNum7Word := ofs(Temp8.Val4) to ofs(Temp7.Val2) do
      HostNum2Count := UpdateCrc32(mem[sseg: ConfNum7Index], HostNum2Count);
    if (HostNum2Count<>Temp7.Total) then
      StartupAssignFile := false;
    InfoFlag6Value := Temp8.Val5;
  end
  else
    StartupAssignFile := false;
end;
{$F-}
{ Confirm Possible date conflict. }
procedure StartupFindFileConfiguration;
begin
  findfirst(StarBuf7Text, 32, SearchRec(ConfBuf11View));
  if ((DosStatus<>0) or (HelpLong2Count<>15702)) then
  begin
    FileFlag15Text := StrCaseCopyText5(StarBuf7Text)+'\'+StrCaseCopyText4(StarBuf7Text)+'.CBK';
    findfirst(FileFlag15Text, 32, SearchRec(ConfBuf11View));
    if (HelpLong2Count<>15702) then
      ShowErrorMessage('Configuration backup size was not correct', 1)
    else
    begin
      if ((DosStatus=0) and (HelpLong2Count=15702)) then
      begin
        TimeTermUtil('Backup found: '+FileFlag15Text, 40, 1);
        unpacktime(DialLong2Count, DateTime(EmsiNum3View));
        TimeTermUtil('The backup configuration file was created: '+NumberField(EmsiNum4Word, 2)+'-'+PString(
  @MonthAbbrevBuffer[HostNum3Index].f)^+'-'+
  LongStr(EmsiNum3Word)+' '+NumberField(EmsiNum5Word, 2)+':'+ZeroPad(EmsiNum6Word, 2)+'.'+ZeroPad(EmsiNum7Word, 2), 40,
  1);
        ConfNum7Index := ShowDialogs2('Configuration was bad or missing, load backup (.CBK) instead', 'Yes',
  'No, create new configuration', 'Exit to DOS', 0, 3);
        if ((ConfNum7Index=0) or (ConfNum7Index=3)) then
        begin
          RunWindows3;
          halt(0);
        end
        else
        begin
          if (ConfNum7Index=1) then
            assign(StarBuf5View, FileFlag15Text);
        end;
      end;
    end;
  end;
  reset(StarBuf5View, 15702);
  if (ioresult=0) then
  begin
    read(StarBuf5View2, StarLong5Value);
    findfirst(StarBuf7Text, 32, SearchRec(ConfBuf11View));              { Start the directory search. }
    if ((ioresult<>0) or (HelpLong2Count<>15702)) then
      TermUIWriteLine('Error reading configuration file', 1);
    close(StarBuf5View);
    UINum17Index := ioresult;
    assign(StarBuf5View, StarBuf7Text);
    if (InfoLong4Text<>'BBC') then
      TermUIWriteLine('Not a Terminate configuration', 1);
    HostNum2Count := (-1);
    for ConfNum7Index := 4 to 15701 do
      HostNum2Count := UpdateCrc32(mem[dseg: ofs(StarLong5Value)+ConfNum7Word], HostNum2Count);
    if ((HostNum2Count<>StarLong5Count) and (ConfirmChoice('Checksum failure in config, load anyway ?', 0, 0)=0)) then
      TermUIWriteLine('Somebody have patched the .CFG file or possible disk error', 1);
    if (UserFlagValue<>0) then
    begin
      InfoFlag169Value := 0;
      for ConfNum7Index := 1 to 10 do
      begin
        if (UserNum2Buffer[ConfNum7Index].f<>0) then
          InfoFlag169Value := 1;
      end;
      if (InfoFlag169Value<>0) then
      begin
        InfoFlag169Value := 0;
        FileFlag15Text := ShowDialogsPassword('Password');
        if ((LastKeyIndex=13) and (FileFlag15Value<>0)) then
        begin
          if (StarFlag14Value<>0) then
            ProcessTermUtil3;
          InfoFlag169Value := 0;
          for ConfNum7Index := 1 to 10 do
          begin
            if (FileFlag15Text=UpperString(PString(@UserNum2Buffer[ConfNum7Index].f)^)) then
              InfoFlag169Value := 1;
          end;
        end;
        if (InfoFlag169Value=0) then
        begin
          if (StarFlag14Value<>0) then
            ProcessTermUtil3;
          ShowTermUtil('Password error, program Terminated');
          SetCursorPos(StarFlag11Value, StarBuf4Value);
          StarFlag25Index := 0;
          InitVideo;
          MoveCursor(1, 20);
          halt(255);
        end;
      end;
    end
    else
    begin
      if (StarFlag14Value<>0) then
        ProcessTermUtil3;
    end;
    if (pos('/FIX ', OverBufText)<>0) then
      StartupWriteLineData;
    getdate(InfoNum24Word, PhonNum9Word, InfoNum25Word, InfoNum26Word); { Read the system date. }
    InfoNum27Index := InfoNum24Index;
    InfoNum28Index := PhonNum9Index;
    InfoBuf214Index := InfoNum25Index;
    StarNum7Word := DateToDays(InfoNum27View);
    if (InfoNum5Word>StarNum7Word) then
      InfoNum5Index := StarNum7Index;
    if (StarNum7Index<>StarNum6Index) then
      StarLong6Count := 0;
    if ((((StarNum7Word - 30)>StarNum6Word) or ((StarNum7Word + 30)<StarNum6Word)) and (ConfirmChoice(
  'Possible date conflict '+MenuFmtReadDate+
  ', enter new date ?', 1, 0)<>0)) then
    begin
      FileFlag15Text := LongStr(InfoNum24Word);
      ConfNum8Index := ShowTermUtil2(FileFlag15Value, 'Year', 6, ConfigCharsView);
      InfoNum24Index := StrUtilParseNumber(FileFlag15Text);
      FileFlag15Text := LongStr(PhonNum9Word);
      if (ConfNum8Index<>27) then
        ConfNum8Index := ShowTermUtil2(FileFlag15Value, 'Month', 6, ConfigCharsView);
      PhonNum9Index := StrUtilParseNumber(FileFlag15Text);
      FileFlag15Text := LongStr(InfoNum25Word);
      if (ConfNum8Index<>27) then
        ConfNum8Index := ShowTermUtil2(FileFlag15Value, 'Day', 6, ConfigCharsView);
      InfoNum25Index := StrUtilParseNumber(FileFlag15Text);
      if (ConfNum8Index<>27) then
        setdate(InfoNum24Index, PhonNum9Index, InfoNum25Index);
    end;
    randomize;
    if ((random(4)=2) and (GetStrUtil13(InfoBuf185Text, 666)='')) then
    begin
      ConfNum7Index := 1;
      while ((ConfNum7Word<11) and (UserBuf24Buffer[ConfNum7Index].f=0)) do
        inc(ConfNum7Index);
      if (ConfNum7Word<11) then
        FidoNum6View := GetStrUtil13(PString(@UserBuf24Buffer[ConfNum7Index].f)^, 666);
    end;
  end
  else
    InfoTextFindFileName(0);
end;
{$F+}
{$F-}
{ Save the screen for the dialogue. }
procedure StartupAssignFile2;
var Val9: byte;
  Temp6: shortint absolute Val9;
begin
  Val7 := 194;
  getdir(0, ShellDirectoryView);
  if (MainNum3Value=0) then
  begin
    chdir(copy(ProgBufText, 1, (ProgBufValue - 10)));
    UINum17Index := ioresult;
  end
  else
    OpenWindow(1, 1, ScreenColsValue, ScreenRowsValue, 7, 7, 0, 0, 7, '');
  UIBuf12Value := 0;
  StarBuf6Value := 0;
  setcbreak(false);
  MainFlag17Value := 0;
  MainNum2Value := 0;
  DialFlag33Value := 0;
  SetuNum11Value := 0;
  DispatchInfoText(7);
  MainFlag18Value := 7;
  PositionWindows2;
  InitRegInfo;
  if (DialFlag15Value=7) then
    StarNumValue := 1;
  StartupFindFileConfiguration;
  UpdateDistributionFile(0);
  if (StarFlag15Value<>0) then
    DispatchWindows2(850);
  if ((SetuFlag10Value<>0) and (SetuFlag11Value<>0)) then
  begin
    if (StarFlag8Value<>0) then
      DispatchInfoText(SetuFlag11Value)
    else
      DispatchInfoText(SetuFlag10Value);
  end;
  SetuFlag5Value := ConfFlag35Value;
  SetuFlag6Value := ConfFlag36Value;
  SetuFlag7Value := ConfFlag37Value;
  SetuFlag8Value := ConfFlag33Value;
  SetuFlag9Value := ConfFlag34Value;
  SetuNum3Value := ConfFlag39Value;
  DialFlag40Value := InfoBuf132Value;
  SetuNum4Value := InfoFlag25Value;
  DialFlag45Value := 0;
  InfoFlag171Value := 0;
  SetuFlag31Value := 0;
  if (InfoFlag7Value=0) then
  begin
    InfoFlag171Value := 1;
    SetuFlag31Value := 1;
  end
  else
  begin
    if (InfoFlag7Value=1) then
      InfoFlag171Value := 1;
  end;
  SetuFlag32Value := InfoFlag8Value;
  WinPFlagValue := SetuFlag18Value;
  SetuFlag2Value := ConfFlag39Value;
  UIBuf13View := SetuBuf29Text;
  TermUtilReadBlock;
  UtilBuf18View := SetuBuf28Text;
  StarLong9Count := 0;
  StarLong8Count := 0;
  StarLong7Count := 0;
  DialFlag37Value := KeysFlag12Value;
  KeysFlag19Value := InfoFlag41Value;
  ProtFlag22Value := InfoFlag95Value;
  KeysFlag20Value := ConfFlag45Buffer[DialFlag40Value].f;
  for Val9 := 0 to 7 do
  begin
    PortAddressesBuffer[Temp6] := InfoFlag14Buffer[(Temp6 + 1)].f;
    PortIrqsBuffer[Temp6] := InfoFlag15Buffer[(Temp6 + 1)].f;
    PortControlsBuffer[Temp6] := InfoBuf13Buffer2[(Temp6 + 1)].f;
  end;
  KeysFlag18Value := InfoFlag55Value;
  DialFlag39Value := 1;
  SetuFlagValue := 0;
  if (KeysFlag9Value<>0) then
    SetuFlagValue := (SetuFlagValue or 1);
  if (KeysFlag2Value<>0) then
    SetuFlagValue := (SetuFlagValue or 2);
  DialFlag14Value := SetuFlag13Value;
  DialFlag13Value := SetuFlag12Value;
  StarFlag2Value := InfoFlag59Value;
  SetuNum2Value := DialFlag27Value;
  UIFlag9Value := DialFlag27Value;
  LastKeyIndex := 0;
  StartClock(1);                                                        { Mark the start of the interval. }
  AvtPrefixView := 'AVT1, Terminate, (C) 1992-94 by Bo Bendtsen';
  StarFlag19Value := 0;
  StarFlag18Flag := GetWinPick7;
  SetWinPick3(0);
  FileFlag15Text := GetCountry6(SetuNum10Index);
  MenuNumView := DialFlag22Text;
  MenuNum2View := InfoFlag29Text;
  StrUNumView := InfoFlag30Text;
  StrUFlagView := UIFlag31Text;
  UserNumValue := InfoFlag106Value;
  KeysFlag15Value := UIFlag32Value;
  KeysFlag16Value := UIFlag33Value;
  KeysFlag17Value := UIFlag34Value;
  DialFlag9Value := DialFlag23Value;
  DialFlag10Value := DialFlag24Value;
  SetuBuf10View := '^'+LongStr(InfoFlag9Value);
  SetuBuf11View := '^'+LongStr(MainFlag9Value);
  DialFlag45Value := 0;
  DialNum15Value := 0;
  SetuFlag4Flag := (ExtendedKeyboard and (InfoFlag44Value<>0));
  UartDefaultsValue := 3;
  SwapBytesCount := 0;
  WinPLong2Ptr := @RunTermUtil7;
  if (DialFlag15Value=3) then
  begin
    SetuFlag25Value := 0;
    SetuFlag26Value := 0;
  end;
  assign(UserBuf7View, ExpandEnv(GetStrUtil13(UserBuf9Text, 83312654)));
  UserLongCount := GetStartup(UserBuf10Text);
  if (SetuNum6Word>0) then
    DialogsReadBlockFile;
  RunTermUtil2('Start');
end;
{$F+}
{ Run startup. }
procedure RunStartup;
var Idx4: integer;
  Val12: byte absolute Idx4;
  Idx3: integer;
  Val13: byte absolute Idx3;
{$F-}
  { Allow for the width of the current screen. }
  procedure StartupAssignFileError(Temp11: string);
  begin
    {$I+}writeln(Temp11); {$I-}
    if (UINum17Index=0) then
    begin
      {$I+}writeln(DialBuf39File, Temp11); {$I-}
    end;
  end;
{$F+}
begin
  StrUtilCopyData2(Branch, Val12, Val13);
  ExitAddress := StarLong10Count;
  if (Branch<>0) then
  begin
    assign(DialBuf39File, ProgBuf2Text+'ERRORS.LOG');
    rewrite(DialBuf39File);
    UINum17Index := ioresult;
    if (UINum17Index=0) then
    begin
      for ConfNum8Word := 0 to (ScreenRowsValue - 1) do
      begin
        FileFlag15Value := 0;
        for ConfNum7Word := 0 to (ScreenColsValue - 1) do
          FileFlag15Text := FileFlag15Text+char(mem[VideoSegIndex: (((ScreenColsValue * ConfNum8Index)*2) + (
  ConfNum7Index*2))]);
        {$I+}writeln(DialBuf39File, FileFlag15Text); {$I-}
      end;
    end;
    SetWindow(1, 1, ScreenColsValue, ScreenRowsValue);
    MainFlag18Value := 7;
    PositionWindows2;
    StartupAssignFileError(#10+MenuFmtReadDate+' '+MenuFmtReadTime2+' Version '+BlankFieldText+#10);
    StartupAssignFileError('Terminate has discovered a runtime error');
    StartupAssignFileError('Please make a note of the following error and address and what');
    StartupAssignFileError('you where doing when you got this error, screen has been saved in ERRORS.LOG');
    StartupAssignFileError('Error '+LongStr(Idx)+' ('+FormatDialogsError(Idx)+') Address '+HexWord(Idx4)+':'+HexWord(
  Idx3));
    SetCursorPos(StarFlag11Value, StarBuf4Value);
    if (UINum17Index=0) then
      close(DialBuf39File);
    UINum17Index := ioresult;
    Branch := 0;
  end;
end;
{ Locate the text in the string. }
procedure StartupAssignFileDevice;
begin
  if (pos('/C:', OverBufText)<>0) then
  begin
    ConfNum7Index := (pos('/C:', OverBufText) + 3);
    ConfNum8Index := 0;
    while ((OverBufBuffer[(ConfNum7Index + ConfNum8Index)]<>32) and ((ConfNum7Word + ConfNum8Word)<OverBufValue)) do
      inc(ConfNum8Index);
    FileFlag15Text := copy(OverBufText, ConfNum7Index, ConfNum8Index);
    if ((pos(':', FileFlag15Text)<>0) or (pos('\', FileFlag15Text)<>0)) then
      StarBuf7View := ExpandEnv(FileFlag15Text)
    else
      StarBuf7View := ProgBuf2Text+ExpandEnv(FileFlag15Text);
  end
  else
    StarBuf7View := ProgBufText+'CFG';
  assign(StarBuf5View, StarBuf7Text);
  if (pos('/MODE:', OverBufText)<>0) then
  begin
    DialFlag12Value := StrUtilParseNumber(copy(OverBufText, (pos('/MODE:', OverBufText) + 6), 1));
    SetWindows2(DialFlag12Value);
    {$I+}writeln('Assuming videomode'); {$I-}
  end
  else
    SetWindows2((-1));
  if (pos('/F ', OverBufText)<>0) then
    MainNum3Value := 1
  else
    MainNum3Value := 0;
  StarFlag5Flag := (pos('/LOGIN ', OverBufText)<>0);
  if (pos('/CONFIG ', OverBufText)<>0) then
    PortFlag3Value := 1;
  if (pos('/SKIP ', OverBufText)=0) then
  begin
    CpuProbeCallDos3;
    StarFlag22Flag := IsPS2;
  end
  else
  begin
    PortFlag2Value := 1;
    StarFlag22Value := 0;
  end;
  if (pos('/SCRLEN:', OverBufText)<>0) then
  begin
    StarFlag9Value := StrUtilParseNumber(copy(OverBufText, (pos('/SCRLEN:', OverBufText) + 8), 3));
    StarFlag12Value := StarFlag9Value;
    WindowsCallDos;
  end;
  if (pos('/SCRCOL:', OverBufText)<>0) then
  begin
    StarFlag10Value := StrUtilParseNumber(copy(OverBufText, (pos('/SCRCOL:', OverBufText) + 8), 3));
    StarFlag13Value := StarFlag10Value;
    WindowsCallDos;
  end;
  if (pos('/TASK:', OverBufText)<>0) then
  begin
    UINum14Value := StrUtilParseNumber(copy(OverBufText, (pos('/TASK:', OverBufText) + 6), 1));
    if (UINum14View>7) then
      UINum14Value := 0;
    if (UINum14View>=0) then
    begin
      {$I+}writeln('Forcing: '+GetTaskEnv(UINum14View)); {$I-}
    end;
  end
  else
  begin
    if (pos('/SKIP ', OverBufText)=0) then
      TaskEnvCallDos;
  end;
  if (pos('/DEVICE:', OverBufText)<>0) then
  begin
    StarFlag3Value := StrUtilParseNumber(copy(OverBufText, (pos('/DEVICE:', OverBufText) + 8), 2));
    if (StarFlag3Value>10) then
      StarFlag3Value := 255
    else
    begin
      {$I+}writeln('Forcing: Device ', StarFlag3Value); {$I-}
    end;
  end;
  if (pos('/PORT:', OverBufText)<>0) then
  begin
    StarFlag4Value := StrUtilParseNumber(copy(OverBufText, (pos('/PORT:', OverBufText) + 6), 1));
    if ((StarFlag4Value<1) or (StarFlag4Value>8)) then
      StarFlag4Value := 255
    else
    begin
      {$I+}writeln('Forcing: COM', StarFlag4Value); {$I-}
    end;
  end;
  if (pos('/BAUD:', OverBufText)<>0) then
    StarLong3Count := StrUtilParseNumber(WordAt(copy(OverBufText, (pos('/BAUD:', OverBufText) + 6), 255), 1));
end;
{ Mark the start of the interval. }
procedure StartupReadBlockCall;
begin
  BlankFieldView := GetStrUtil14('zâ4Î'#31, 52828, (-1161941580));
  if (StarNum4Value<>0) then
  begin
    ClearWindow;
    {$I+}writeln('/CONFIG          Only configure then exit'); {$I-}
    {$I+}writeln('/F /POINT        Startup in directly in filemanager / point system'); {$I-}
    {$I+}writeln('/HOST /LOGIN     Start hostmode, /LOGIN will log in at once and exit afterwards'); {$I-}
    {$I+}writeln('/C:filename.ext  Use alternate configuration file (Network:/C:TERMINA%NET%.CFG)'); {$I-}
    {$I+}writeln('/NOCARD          Do not test or use any soundcards'); {$I-}
    {$I+}writeln('/SKIP            Skip systeminfo tests,PS/2 test'); {$I-}
    {$I+}writeln('/DISK  /BUF:xxx  Do not load overlays memory/Increase overlay buffer with x kb'); {$I-}
    {$I+}writeln('/NOXMS           Do not use XMS for overlays, try EMS first'); {$I-}
    {$I+}writeln('/DIAL:xxx        After startup dial this number from phonebook'); {$I-}
    {$I+}writeln('/BOSS[:x]        Call Boss x and send/receive mail/files, /BOSS = Autodial'); {$I-}
    {$I+}writeln('/CALL:node/name  Call Nodenumber or search nodelist for string'); {$I-}
    {$I+}writeln('/FIX             Search/Update BIOS data area for serial ports'); {$I-}
    {$I+}writeln('/SCRLEN:xxx      Force screen length used with custom video'); {$I-}
    {$I+}writeln('/SCRCOL:xxx      Force screen columns used with custom video'); {$I-}
    {$I+}writeln('/DEVICE:x        Force device 1-8 to be used at startup'); {$I-}
    {$I+}writeln('/PORT:x          Force COM-port 1-8 to be used at startup'); {$I-}
    {$I+}writeln('/TASK:x          Force multitasker 1=OS/2,2=WIN,3=DV,4=TV,5=TP,6=DD,7=Virtual'); {$I-}
    {$I+}writeln('/MODE:x          Force videomode 0=Mono,1=CGA,2=EGA,3=MCGA,4=VGA'); {$I-}
    {$I+}writeln('/NORIP           If you do not want to autoimport from other configurations'); {$I-}
    {$I+}writeln('    Examples -=> TERMINAT /C:TERM1.CFG /DISK /BUF:64 /MODE:0'); {$I-}
    {$I+}writeln('             -=> TERMINAT /C:TERM%NET%.CFG (SET NET=1)'); {$I-}
    halt(0);
  end;
  if (pos('/UPG ', OverBufText)<>0) then
  begin
    InfoTextFindFileName(1);
    halt(0);
  end;
  if (word(RunCpuProbe4)<20) then
  begin
    {$I+}writeln('Please put FILES=20 in CONFIG.SYS. (Current = '+LongStr(word(RunCpuProbe4))+')'); {$I-}
    WaitTicks(100);
  end;
  RunWindows4;
  StarLong4Ptr := @StartupGetDirectoryInformation;
  StartupAssignFileDevice;
  StartupAssignFile2;
  if (InfoFlag50Value<>0) then
    DialogsAssignFile2(0);
  if (MainNum3Value<>0) then
  begin
    DialogsCallDos;
    MainFlag18Value := UIFlag28Value;
    PositionWindows2;
    FileMgrShowHelp(0);
    DialogsCallDos2;
    if (InfoFlag45Value<>0) then
      TermUtilAssignFile3(0);
    if (InfoFlag50Value<>0) then
      DialogsAssignFile3;
    CloseWindow;
    if (ScreenRowsValue=StarFlag12Value) then
      SetCursorPos(StarFlag11Value, StarBuf4Value)
    else
      RunWindows3;
    SetWinPick3(StarFlag18Value);
    RunStartup;
    if (StarFlag7Value>=ScreenRowsValue) then
      StarFlag7Value := (ScreenRowsValue - 1);
    WriteAt(1, StarFlag7Value, RepeatChar(32, ScreenColsValue));
    MoveCursor(WindFlag9Value, StarFlag7Value);
    if (StarNum3Value<>0) then
      LoginMacReadDate;
    meml[64: 240] := 0;
    halt(0);
  end
  else
  begin
    if (((InfoFlag47Value<>0) and (DialFlag15Value=7)) or (DialFlag15Value=3)) then
      DrawInfoText;
    randomize;
    StarNum8Index := RunStrUtil(2);
    if (StarNum8Index<>0) then
      StarNum8Index := RunStrUtil(600);
    StarFlag20Value := random(4);
    SetLoginMac2;
    StartClock(6);                                                      { Mark the start of the interval. }
    if (PortFlag3Value=0) then
    begin
      if ((SetuFlag26Value<>0) and (StarFlag3Value=255)) then
        ShowConfigDevice((CentreColValue - 12), InfoBuf13Value);
      if (StarFlag3Value=255) then
        MainFlag16Value := InfoBuf13Value
      else
        MainFlag16Value := StarFlag3Value;
      PhonBuf15View := PString(@PhonBuf11Buffer[MainFlag16Value].f)^;
      SetTermUtil9(MainFlag16Value);
      if (StarFlag4Value<>255) then
        ConfFlag54Value := StarFlag4Value;
      if (StarLong3Count<>(-1)) then
      begin
        ConfLong2Count := StarLong3Count;
        DispatchConfig(PortFlag4Buffer3[MainFlag16Value].f, ConfLong2Value);
        {$I+}writeln('Forcing: Baud ', ConfLong2Count); {$I-}
      end;
      ReportTermUtilAddress;
    end;
    ConfigAllocBufferMemory;
    if (MainFlag14Value<>0) then
      DialogsReadBlock;
    assign(StarBuf3View, ProgBuf2Text+'TERMINAT.TBK');
    if (InfoFlag49Value<>0) then
    begin
      reset(StarBuf3View, 1289);
      if (ioresult=0) then
      begin
        read(StarBuf3View2, FileBuf2Value);
        close(StarBuf3View);
      end;
    end;
    TermEmulAllocBuffer2;
    SoundQSetVector2(1);
    DialogsCallDos;
    if (pos('/NOCARD ', OverBufText)<>0) then
    begin
      {$I+}writeln('Sound cards check disabled'); {$I-}
    end
    else
    begin
      SetSoundQ4;
      SetCpuProbe2;
    end;
    if ((DialFlag15Value=7) and (KeyReady=0)) then
    begin
      ReportTermUtil(1);
      FileFlag15Text := 'TERMINAT.LGO';
      if TermUtilFindFile(FileFlag15Text) then
        FileFlag15Text := InfoFlag71Text+FileFlag15Text
      else
        FileFlag15Text := ProgBuf2Text+FileFlag15Text;
      findfirst(FileFlag15Text, 32, SearchRec(ConfBuf11View));          { Start the directory search. }
      if (DosStatus=0) then
      begin
        InfoFlag169Value := 0;
        MainFlag18Value := MainFlag8Value;
        PositionWindows2;
        assign(ConfBuf10View, FileFlag15Text);
        reset(ConfBuf10View, 1);
        if (ioresult=0) then
        begin
          repeat
            {$I+}blockread(ConfBuf10View, HelpBuf8Value, 4096, ConfNum8Word); {$I-}
            for ConfNum7Word := 1 to ConfNum8Word do
            begin
              if ((not GetTermEmul) and (UIFlag40Buffer[ConfNum7Index]=1)) then
                InfoFlag169Value := 1
              else
                PositionTermUtil4(UIFlag40Buffer[ConfNum7Index]);
            end;
          until ((ConfNum8Index<>4096) or (ConfNum8Index=0));
          close(ConfBuf10View);
          UINum17Index := ioresult;
          if ((InfoFlag169Value<>0) and (KeyReady=0)) then
          begin
            WriteColourAt(1, ScreenRowsValue, MainFlag9Value, PadRight(CentreText('Press any key to start Terminate', (
  word(ScreenColsValue) div 2)),
  ScreenColsValue));
            while (KeyReady=0) do
              RunTaskEnv2;
          end
          else
          begin
            StartClock(8);                                              { Mark the start of the interval. }
            while ((KeyReady=0) and (ElapsedSecs(8)<5)) do
              RunTaskEnv2;
          end;
          ScanWinPick;
          PositionTermUtil5;
        end;
      end;
    end
    else
    begin
      if (KeyReady<>0) then
        ScanWinPick;
    end;
    ReportTermUtil(DialFlag40Value);
    TermUtilAssignFile4(PString(@InfoBuf131Buffer2[DialFlag40Value].f)^);
  end;
  LastKeyIndex := 0;
  if (PortFlag3Value<>0) then
  begin
    ShowSetupGen2;
    LastKeyWord := 65535;
  end
  else
  begin
    SetDialogs3;
    PositionTermUtil5;
    RunTermUtil5(StarFlag16Value, StarFlag17Value);
    InfoFlagValue := DialFlag25Value;
    if (DialFlag25Value<>0) then
      RunMouseDrv;
    RunWindows3;
    UIFlag18Value := 1;
    if (StarFlag5Value=0) then
      ReportDialogsCarrier3(ModeFlag3Value, ModeFlag4Value);
    UIFlag18Value := 0;
  end;
end;
{ Run startup. }
procedure RunStartup3;
var Temp12: TVariantFieldRec3;
  Temp13: TVariantFieldRec4;
{$F-}
  { Run startup. }
  procedure RunStartup2(Temp11: TByteArray192);
  var Temp14: TDataView absolute Temp11;
  begin
    WaitMillis(10);
    WaitRetrace;
    asm
    mov bx,0
    mov cx,64
    mov ax,ss
    mov es,ax
    lea dx,[bp-192]
    mov ax,4114
    int 16
end;
  end;
{$F+}
{$F-}
  { Scan startup. }
  procedure ScanStartup;
  begin
    Temp13.Temp2 := Temp12.Temp;
    InfoFlag169Value := 0;
    while (InfoFlag169Value=0) do
    begin
      InfoFlag169Value := 1;
      for ConfNum7Index := 0 to 63 do
      begin
        if (Temp13.Buf10[ConfNum7Index].f>1) then
        begin
          dec(Temp13.Buf10[ConfNum7Index].f, 2);
          InfoFlag169Value := 0;
        end;
        if (Temp13.Buf11[ConfNum7Index].f>1) then
        begin
          dec(Temp13.Buf11[ConfNum7Index].f, 2);
          InfoFlag169Value := 0;
        end;
        if (Temp13.Buf12[ConfNum7Index].f>1) then
        begin
          dec(Temp13.Buf12[ConfNum7Index].f, 2);
          InfoFlag169Value := 0;
        end;
      end;
      RunStartup2(Temp13.Temp2);
      WaitMillis(1);
    end;
  end;
{$F+}
{$F-}
  { Return the work area to the heap. }
  procedure StartupFreeBufferPhonebook;
  begin
    InfoFlag169Value := 0;
    while (InfoFlag169Value=0) do
    begin
      InfoFlag169Value := 1;
      for ConfNum7Index := 0 to 63 do
      begin
        if (Temp13.Buf10[ConfNum7Index].f<Temp12.Buf6[ConfNum7Index].f) then
        begin
          inc(Temp13.Buf10[ConfNum7Index].f);
          InfoFlag169Value := 0;
        end;
        if (Temp13.Buf11[ConfNum7Index].f<Temp12.Buf7[ConfNum7Index].f) then
        begin
          inc(Temp13.Buf11[ConfNum7Index].f);
          InfoFlag169Value := 0;
        end;
        if (Temp13.Buf12[ConfNum7Index].f<Temp12.Buf8[ConfNum7Index].f) then
        begin
          inc(Temp13.Buf12[ConfNum7Index].f);
          InfoFlag169Value := 0;
        end;
      end;
      RunStartup2(Temp13.Temp2);
      WaitMillis(1);
    end;
  end;
{$F+}
begin
  if (StarNum3Value<>0) then
    LoginMacReadDate;
  meml[64: 240] := 0;
  if (InfoFlag45Value<>0) then
    TermUtilAssignFile3(0);
  if (InfoFlag50Value<>0) then
    DialogsAssignFile3;
  if (UIFlag45Value<>0) then
    ShowTermUIScreen(0);
  ShowTermUtil('Shutting down');
  if ((DialFlag12Value>=3) and ((SetuFlag14Value<>0) and (UINum14Value=255))) then
  begin
    asm
    mov ax,ss
    mov es,ax
    lea dx,Temp12.Val6
    mov cx,64
    xor bx,bx
    mov ax,4119
    int 16
end;
    ScanStartup;
  end;
  if (MainFlag14Value<>0) then
    DialogsWriteBlock;
  freemem(ShellEntryPtr, ConfNum5Index);                                { Return the work area to the heap. }
  freemem(ShellExitPtr, ConfNum5Index);
  if (InfoFlag49Value<>0) then
  begin
    rewrite(StarBuf3View, 1289);
    if (ioresult=0) then
    begin
      write(StarBuf3View2, FileBuf2Value);
      close(StarBuf3View);
    end;
  end;
  if (ModeBuf20Value<>0) then
    UpperTermUtilDial(ModeBuf20Text, 0);
  RunTermUtil6;
  RunTermUtil2('End');
  if (MainNumValue<>0) then
    close(MainBufFile);
  UINum17Index := ioresult;
  if (MainNum2Value<>0) then
  begin
    {$I+}writeln(MainBuf2File, #13#10+RepeatChar(SetuFlag23Value, 79)+#13#10); {$I-}
    close(MainBuf2File);
    UINum17Index := ioresult;
  end;
  SoundQSetVector2(0);
  RunSoundQ4;
  CloseWindows;
  DialogsCallDos2;
  if (DialFlag15Value=7) then
    freemem(StarLongPtr, 3905);                                         { Return the work area to the heap. }
  RunMouseDrv2;
  MainFlag18Value := UIFlag28Value;
  PositionWindows2;
  if (InfoFlag63Value<>0) then
  begin
    UINum16Value := 0;
    DrawLogo(1);
    if (DialFlag12Value=0) then
      ColourRect(1, 1, ScreenColsValue, ScreenRowsValue, 7);
    DrawWindows(1, 9, ScreenColsValue, 20, 112, 6, 1);
    SetWindow(2, 10, (ScreenColsValue - 2), 19);
    MainFlag18Value := 112;
    FileFlag15Value := 0;
    if (InfoFlag6Value<>0) then
      FileFlag15Text := GetStrUtil14('"ü~‘*', 15976, (-1161944972));
    if (DialFlag15Value=7) then
      FileFlag15Text := GetStrUtil14('óD'#24'≤õ™íÛ≥¡/Ÿ~', 86422, (-1161939751));
    {$I+}writeln(GetStrUtil14(#11'ÒÃZ»¢/D'#20'w•G', 27716, (-1161940741))+FileFlag15Text+GetStrUtil14('e^fØx'#30'a'#5,
  27960, (
  -1161937444))+BlankFieldText); {$I-}
    {$I+}writeln(GetStrUtil14('Å7‹@Õ§∞◊'#3'ôcoÛ•ΩjÃV3TË'#8'´˜êTΩ\', 62003, (-1161924459))); {$I-}
    {$I+}writeln(GetStrUtil14(#22'Âö'#13'-ˆnj®|îE'#11'SD›#◊ähô>ÏÜh˛}z—bwö∏ß'#9'¿tÙåZ.ó‚'#28'äf `ÎÍ◊B‰∏', 62316, (
  -1161907618))); {$I-}
  end;
  if (StarNum2Value<>0) then
  begin
    MainFlag18Value := 240;
    {$I+}writeln(GetStrUtil14('íÏı'#25'ø¯ù)]O"'#16'æöØ¶'#26'yÄ[Ängﬁ'#28'©Ù∆'#12'TÈ O¸`·˝É&‹ËFï'#1, 61610, (-1161930895)));
  {$I-}
    MainFlag18Value := 112;
  end;
  if (StarFlag21Value<>0) then
  begin
    randomize;
    if (InfoFlag46Value<>0) then
    begin
      {$I+}writeln('˛ Encrypting/Writing phonebook, (Method '+LongStr(word((RunStrUtil(16) + 1)))+')'); {$I-}
    end
    else
    begin
      {$I+}writeln('˛ Writing phonebook'); {$I-}
    end;
    PhoneIOWriteBlockPhonebook(0);
  end;
  if (StarFlagValue<>0) then
  begin
    MainFlag18Value := 240;
    {$I+}writeln(GetStrUtil13('≈Á'#21'ä'#8'”'#30'Õ}˙º'#11'¥Ä#%∆L'#1'O'#127'$áI†'#255'Æ◊¿'#9'ÕñﬁÍÛ/&c˝ Oî}•qâ”¿'#17#31#28+
  '3ûßÿ÷¯'#23'ò'#6'‘WÓU¸;´Ëì‡{Ì'#24'Út', 999)); {$I-}
    {$I+}writeln(GetStrUtil13('ÃBñû'#14'k∂f'#3'˜hì∆∏'#25'∞'#3'q®'#27'ÊÍŸ'#19'T ˚ Í'#3'ì{∑€)'#14'8±pÑﬁÕâ'#9#25'NàΩ3¶C›Èö'+
  'U!€ÿ;>òDΩ=1'#127#6'U«ïÒπ”ç«lì*'#24, 998)); {$I-}
    randomize;
    {$I+}writeln('('+HexWord(random(32768))+'h)'); {$I-}
  end
  else
  begin
    if ((UIFlag5Index<>0) and (MainFlag13Value<>0)) then
    begin
      if (InfoFlag63Value<>0) then
      begin
        {$I+}writeln('˛ Flushing Disk Cache'); {$I-}
      end;
      CpuProbeCallDos2;
    end;
    if ((word(LastKeyIndex)=65534) and (InfoFlag63Value<>0)) then
    begin
      MainFlag18Value := 240;
      {$I+}writeln('˛ Due to inactivity, Terminate was terminated after '+LongStr((SetuNum7Word div 60))+' minute(s) '+
  LongStr((SetuNum7Word mod 60))+' seconds'); {$I-}
    end
    else
    begin
      if ((DialFlag15Value<>7) and (InfoFlag6Value=0)) then
      begin
        if ((InfoNum5Word + 21)<StarNum7Word) then
        begin
          MainFlag18Value := 240;
          {$I+}writeln('˛ '+GetStrUtil14(#127#23'*…·'#13'áÈFür¿'#255#21'ƒŒ– z72'#20'¥YæC'#8'÷', 84449, (-1161921998))+
  LongStr((StarNum7Word - InfoNum5Word))+GetStrUtil14(#12'¿„%D‰', 10046, (-1161937941))); {$I-}
          MainFlag18Value := 112;
          {$I+}writeln('˛ '+GetStrUtil14(
  'oY√'#20'VüÔƒ Œ≥G'#17'{nó'#1'˛ng '#13't<2m'#4#19'·ÿ zAØûÌ’Ø˝>‰V2Ib"$Œ÷‹ië„„É÷gâŸ'#14'ÿ', 63165, (-1161914838))); {$I-}
          {$I+}writeln('˛ '+GetStrUtil14(#0'E{º∏Ke¸†°]I∆˚_!r'#28'ıÒùFmy'#21'÷;_y<˛¿j'#31'”6Yª'#18'Ë«≈'#9'¶]@wﬂCáÖœ•',
  41975, (-1161907003))); {$I-}
          if ChangeDirectory(ProgBuf2Text+GetStrUtil14('J˜¸ÿæ¸'#28'''', 75549, (-1161938729))) then
          begin
            MainFlag18Value := UIFlag28Value;
            DrawWindows((ScreenColsValue - 13), 1, ScreenColsValue, 24, 7, 1, 1);
            findfirst('*.REG', 32, SearchRec(ConfBuf11View));           { Start the directory search. }
            ConfNum7Index := 2;
            while ((DosStatus=0) and (ConfNum7Word<24)) do
            begin
              if (FidoFlag14Text='README.REG') then
                MainFlag18Value := 143
              else
                MainFlag18Value := 15;
              WriteAt((ScreenColsValue - 12), ConfNum7Value, FidoFlag14Text);
              findnext(SearchRec(ConfBuf11View));
              inc(ConfNum7Index);
            end;
          end
          else
          begin
            chdir(ShellDirectoryText);
            UINum17Index := ioresult;
            MainFlag18Value := 143;
            {$I+}writeln('˛ '+GetStrUtil14('4qËHí'#0'zM<C≥'#25#27'hﬂËTk¡ñ5é&ç≥m('#7'Z.'#1'''Œ—'#30'+eIŸ?'#2'´:', 42610, (
  -1161905416))); {$I-}
          end;
        end
        else
        begin
          {$I+}writeln(GetStrUtil13('wÀ'#10'Af©Æöﬁtq', 888)+LongStr(((InfoNum5Word + 21) - StarNum7Word))+GetStrUtil13(
  #30'©Ê'#0'Ê(H·'#5'ßá¸0'#18'E∆S¿e'#4#6#0#23'∆Ωq€'#30'PuSÄìÒ9'#29'\', 789)); {$I-}
          chdir(ShellDirectoryText);
          UINum17Index := ioresult;
        end;
      end;
    end;
  end;
  MainFlag18Value := UIFlag28Value;
  if ((DialFlag12Value>=3) and ((SetuFlag14Value<>0) and (UINum14Value=255))) then
  begin
    RunWindows4;
    StartupFreeBufferPhonebook;
  end;
  if (ScreenRowsValue=StarFlag12Value) then
    SetCursorPos(StarFlag11Value, StarBuf4Value)
  else
    RunWindows3;
  SetWinPick3(StarFlag18Value);
  RunStartup;
  SetWindow(1, 1, ScreenColsValue, ScreenRowsValue);
  MoveCursor(1, (ScreenRowsValue - 2));
end;
begin
  StarLong10Count := ExitAddress;
  Addr := @RunStartup;
end.
