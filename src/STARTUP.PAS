{ Start-up, configuration upgrade. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit Startup;
interface
uses TTypes;
function GetStartup2(Arg: string): longint;
procedure StartupReadKeyError(Arg: byte);
procedure StartupSetWindowError;
procedure StartupWriteLine;
procedure StartupReadBlockFax;
procedure RunStartup3;
procedure StartupGetDirectoryInformation;
function StartupAssignFile(Arg: byte): byte;
procedure StartupAssignFileDevice2;
implementation
uses Dos, Overlay, TermCnst, TermVars, Config, Dialogs, TermUI, InfoText, SetupGen, RegInfo, Version, PhoneIO, TermUtil,
  TermLogo, TermEng, TermEmul, SoundQ, CpuProbe, FileMgr, FileUtil, ApUart, WinPick, KeyInput, TaskEnv, Windows, MouseDrv,
  MenuFmt, StrUtil, HexTools, Country, ApPort, StrCase, Calendar, OpCrt;
type
  TDataFields=record case byte of 0: (z: array[1..192] of byte); 1: (v: longint) end;
var
  RegITotalPtr: pointer absolute RegITotal;
  AvtPrefixView: TStr80 absolute AvtPrefix;
  UIFlag5Word: word absolute UIFlag5;
  PortAddressesBuffer: array[0..1] of word absolute PortAddresses;
  PortIrqsBuffer: array[0..1] of byte absolute PortIrqs;
  PortControlsBuffer: array[0..1] of byte absolute PortControls;
  ConfigCharsView: ZSet absolute ConfigChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  Slot5: pointer absolute ExitProc;
  Slot100: longint absolute ErrorAddr;
  Slot29: longint absolute RandSeed;
  Slot27: byte absolute FileMode;
  StarAreaView: FByte absolute StarArea;
  CpuPPosnValue: byte absolute CpuPPosn;
  TaskFlagView: shortint absolute TaskFlag;
  StrUFlagView: TStr1 absolute StrUFlag;
  UserArea3Value: byte absolute UserArea3;
  UITotalPtr: pointer absolute UITotal;
  KeysFlag11Buffer: array[0..1] of byte absolute KeysFlag11;
  KeysFlag11Text: string absolute KeysFlag11;
  UserBufView: file absolute UserBuf;
  UtilFlag5Count: longint absolute UtilFlag5;
  Slot68: array[0..1] of record v: byte; f: array[1..55] of byte end absolute PhonFlag22;
  SetuFlag29Buffer: array[0..1] of TStr55 absolute SetuFlag29;
  Slot31: array[0..1] of record v: word; f: array[1..2] of byte end absolute UIFlag33;
  Slot32: array[0..1] of record v: byte; f: array[1..3] of byte end absolute InfoFlag24;
  Slot33: array[0..1] of record v: byte; f: array[1..3] of byte end absolute ImpoFlag;
  PhonBuf2Buffer: array[0..1] of TStr55 absolute PhonBuf2;
  MainFlag7Word: word absolute MainFlag7;
  DialFlag11View: TStr1 absolute DialFlag11;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  UIFlag34View: TStr1 absolute UIFlag34;
  InfoFlag41View: TStr1 absolute InfoFlag41;
  ModeFlag5Text: string absolute ModeFlag5;
  UtilFlag6View: TStr46 absolute UtilFlag6;
  SetuFlag96Text: string absolute SetuFlag96;
  InfoBuf8Buffer: array[0..1] of TStr28 absolute InfoBuf8;
  Slot20: array[0..1] of record v: byte; f: array[1..28] of byte end absolute ProtFlag33;
  Slot26: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf5;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  Slot73: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf8;
  UserBuf8Buffer: array[0..1] of TStr189 absolute UserBuf8;
  FidoBuf3View: TStr30 absolute FidoBuf3;
  StarArea2View: FByte absolute StarArea2;
  UIFlag39Buffer: array[0..1] of byte absolute UIFlag39;
  FileNum19Value: byte absolute FileNum19;
  StarFlag20View: TStr79 absolute StarFlag20;
  UtilArea11Value: byte absolute UtilArea11;
  EmsiNum2View: TByteArray12 absolute EmsiNum2;
  ImpoFlag7Text: string absolute ImpoFlag7;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag27Text: string absolute FidoFlag27;
  PhonNum5View: TByteArray6 absolute PhonNum5;
  ProgFlagView: TStr80 absolute ProgFlag;
  ConfTotal5Value: byte absolute ConfTotal5;
  StarArea3Buffer: array[0..1] of byte absolute StarArea3;
  StarArea3Value: byte absolute StarArea3;
  StarFlag25Word: word absolute StarFlag25;
  WindFlag34Word: word absolute WindFlag34;
  DosStatus: word absolute DosError;                              { DOS result code }
  Buf190: array[1..2] of word absolute $0040: $0000;
Num6: word absolute $0040: $0010;
{ Include one character in the running CRC. }
function UpdateCrc32(CurByte: byte; CurCrc: longint): longint; inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/
$03/$1E/>RegINum/$8B/$07/$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/$59/$31/$D8/$89/
$CB/$31/$DA);
{$F-}
procedure StartupWriteLineData; forward;
procedure StartupFindFileConfiguration; forward;
procedure StartupAssignFile2; forward;
{$F+}
{ Window for Runtime information. }
procedure StartupGetDirectoryInformation;
var
  Buf191: array[1..80] of byte;
  Temp: TStr79 absolute Buf191;
begin
  FileNum19 := WindFlag34Word;
  SetuNum5 := StarFlag25Word;
  CallTotal3 := memavail;
  CallTotal4 := maxavail;
  OpenWindow(1, 1, 80, 15, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Runtime information ');
  RunWindows4;
  UserFlag51 := SetuFlag31;
  WriteAt(0, 10, '√'+RepeatChar(196, 78)+'¥');
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Free memory     '+LongStr(CallTotal3));
  ColourRect(18, 1, 26, 1, SetuFlag34);
  WriteAt(32, 1, 'Largest block   '+LongStr(CallTotal4));
  ColourRect(48, 1, 56, 1, SetuFlag34);
  WriteAt(2, 2, 'Overlay');
  WriteAt(2, 3, 'Costs      '+PadRight(CallArea, 5)+PadRight(TrimChars(StrUtilDeleteText4(DialTotal3), [32]), 14)+
'Start costs     '+PadRight(TrimChars(StrUtilDeleteText4(DialTotal2), [32]), 9)+' Used today  '+TrimChars(
  StrUtilDeleteText4(EngTotal2),
[32]));
  ColourRect(18, 3, 26, 3, SetuFlag34);
  ColourRect(48, 3, 56, 3, SetuFlag34);
  ColourRect(70, 3, 77, 3, SetuFlag34);
  UserFlag51 := SetuFlag34;
  if OverFlag2<>0 then begin
    WriteAt(18, 2, 'In EMS');
  end else begin
    if OverFlag<>0 then begin
      WriteAt(18, 2, 'In XMS');
    end else begin
      WriteAt(18, 2, 'On disk');
    end;
  end;
  UserFlag51 := SetuFlag33;
  CallTotal3 := ovrgetbuf;
  WriteAt(32, 2, 'Ovr Size        '+LongStr(CallTotal3 div 1024)+'k');
  if CallTotal3>OverTotal then begin
    WriteAt(58, 2, '(Increased '+LongStr((CallTotal3 - OverTotal) div 1024)+'k)');
  end;
  ColourRect(48, 2, 57, 2, SetuFlag34);
  WriteAt(2, 4, 'Configuration   ');
  if (UserFlag5<>4) and (UserArea3Value<>0) then begin
    WriteAt(18, 4, 'Locked');
  end else begin
    WriteAt(18, 4, UtilArea10);
  end;
  WriteAt(2, 5, 'Connect string  '+copy(StarFlag20View, 1, 60));
  WriteAt(2, 6, 'Connect speed   '+LongStr(DialTotal5));
  WriteAt(2, 7, 'Device          '+SetuFlag29Buffer[XferFlag22]);
  getdir(0, Temp);
  WriteAt(2, 8, 'Current path    '+copy(Temp, 1, 60));
  WriteAt(2, 9, 'COMSPEC         '+copy(getenv('COMSPEC'), 1, 60));
  ColourRect(18, 4, 78, 9, SetuFlag34);
  WriteAt(2, 11, '⁄Last incoming⁄ '+copy(KeysFlag11Text, 196, 60));
  WriteAt(2, 12, '≥             ¿>'+copy(KeysFlag11Text, 136, 60));
  WriteAt(2, 13, '¿ƒƒƒƒƒƒƒƒƒƒHexƒ>');
  for FileNum19 := 0 to 29 do begin
    WriteAt((FileNum19 shl 1) + 18, 13, HexOctet(KeysFlag11Buffer[FileNum19 + 226]));
  end;
  while KeyReady=0 do begin
    RunTaskEnv2;
  end;
  ScanWinPick2;
  CloseWindow;
end;
{ Get startup. }
function GetStartup2(Arg: string): longint;
var
  Buf192: array[1..4] of byte;
  Total8: longint absolute Buf192;
  Val: byte;
  Val2: byte absolute Val;
begin
  if (TOctetView5(Arg).v)=0 then begin
    GetStartup2 := 0;
  end else begin
    Total8 := -1;
    for Val2 := 1 to TOctetView5(Arg).v do begin
      Total8 := UpdateCrc32(TOctetView4(Arg).v[Val2], Total8);
    end;
    GetStartup2 := Total8;
  end;
end;
{ Read a normal or extended key. }
procedure StartupReadKeyError(Arg: byte);
begin
  if StartupAssignFile(Arg)=0 then begin
    ShowTermUtil('Error reading TERMINAT.DAT, please reinstall');
    ReadKeyCode;
    CloseWindows2;
    RunWindows3;
    halt;
  end;
  if StarFlag16=7 then begin
    SetuFlag3 := 0;
  end else begin
    StarFlag19 := 1;
  end;
  if SetuFlag3<>0 then begin
    EngFlag23 := 1;
    SetuFlag21 := 1;
    DialFlag12 := 0;
    SetuFlag52 := 1;
    SetuFlag63 := 0;
    SetuFlag79 := 1;
    KeysFlag18 := 0;
    if StarFlag5=1 then begin
      EngFlag6 := 0;
      StarFlag3 := 0;
    end else begin
      EngFlag6 := 1;
      StarFlag3 := 1;
    end;
  end;
end;
{$F-}
{ Write a line of text. }
procedure StartupWriteLineData;
var
  Val3: byte;
  Val4: byte absolute Val3;
  Temp2: shortint absolute Val3;
  Buf193: array[1..3] of byte;
  Num7: word absolute Buf193;
  Val5: byte;
  Val6: byte absolute Val5;
begin
  Val6 := 1;
  FidoFlag23 := 0;
  for Val4 := 0 to 3 do begin
    Num7 := PortAddressesBuffer[Temp2];
    if (UartTest1(Num7)<>0) and (UartTest2(Num7)<>0) then begin
      FidoFlag23 := 1;
      Buf190[Val6] := Num7;
      inc(Val6);
      if Val6>4 then begin
        Val4 := 3;
      end;
    end;
  end;
  dec(Val6);
  Num6 := (Num6 and 61951) or word(Val6 shl 9);
  if FidoFlag23<>0 then begin
    writeln(output, 'Bios data area updated, ', Val6, ' serial ports');
  end else begin
    writeln(output, 'No need to update bios data area');
  end;
end;
{$F+}
{ Check the file operation. }
function StartupAssignFile(Arg: byte): byte;
var
  Val7: byte;
  Buf194: array[1..2] of byte;
  Val5: byte;
  Total9: longint absolute Val5;
  Val8: byte;
  Val9: byte absolute Val8;
  Buf195: array[1..2] of byte;
  Val10: byte;
  Total10: longint absolute Val10;
  Val11: byte;
  Val12: byte absolute Val11;
  Buf196: array[1..8] of byte;
  Val13: byte absolute Buf196;
  Buf197: array[1..874] of byte;
  Val14: byte;
  Temp3: string absolute Val14;
  Val15: byte;
  Buf198: array[1..20] of byte;
  Val16: byte;
  Val17: byte absolute Val16;
  Val18: byte;
  Val19: byte absolute Val18;
  Buf199: array[1..6] of byte;
  Val20: byte absolute Buf199;
  Buf200: array[1..80] of byte;
  Val21: byte absolute Buf200;
  Buf201: array[1..128] of byte;
  Temp4: file absolute Buf201;
  Temp5: FByte absolute Buf201;
begin
  assign(Temp4, ProgFlagView+GetStrUtil14('X¿H‰Õ”I0J´Ö˘', 79760, -1161949895));
  reset(Temp4, 1001);
  read(Temp5, Val21);
  close(Temp4);
  if ioresult=0 then begin
    StartupAssignFile := 1;
    Slot29 := Total9;
    for FileNum19 := ofs(Val20) to ofs(Val9) do begin
      mem[sseg: FileNum19] := (mem[sseg: FileNum19]) xor random(256);
    end;
    CallTotal3 := -1;
    for FileNum19 := ofs(Val20) to ofs(Val12) do begin
      CallTotal3 := UpdateCrc32(mem[sseg: FileNum19], CallTotal3);
    end;
    if (CallTotal3<>Total10) or (Val19<>0) or (Val13<>0) then begin
      StartupAssignFile := 0;
    end else begin
      SetuFlag3 := Val17;
    end;
    StarFlag5 := Val13;
    if Temp3=GetStrUtil14('QÌÖÿL8ŸT†qƒE}', 44273, -1161951319) then begin
      halt;
    end;
  end else begin
    StartupAssignFile := 0;
  end;
end;
{$F-}
{ Confirm Possible date conflict. }
procedure StartupFindFileConfiguration;
begin
  findfirst(UtilArea10, 32, SearchRec(ConfBuf9View));
  if (DosStatus<>0) or (HostTotal<>16777) then begin
    ImpoFlag7Text := StrCaseCopyText5(UtilArea10)+'\'+StrCaseCopyText4(UtilArea10)+'.CBK';
    findfirst(ImpoFlag7Text, 32, SearchRec(ConfBuf9View));
    if HostTotal<>16777 then begin
      ShowErrorMessage('Configuration backup size was not correct', 1);
    end else begin
      if (DosStatus=0) and (HostTotal=16777) then begin
        TimeTermUtil4('Backup found: '+ImpoFlag7Text, 40, 1);
        unpacktime(DialTotal4, DateTime(EmsiNum2View));
        TimeTermUtil4('The backup configuration file was created: '+NumberField(EmsiNum3, 2)+'-'+MonthAbbrevBuffer[HostNum]+
  '-'+
LongStr(EmsiNum2)+' '+NumberField(EmsiNum4, 2)+':'+ZeroPad(EmsiNum5, 2)+'.'+ZeroPad(EmsiNum6, 2), 40, 1);
        FileNum19 := ShowDialogs2('Configuration was bad or missing, load backup (.CBK) instead', 'Yes',
'No, create new configuration', 'Exit to DOS', 0, 3);
        if (FileNum19=0) or (FileNum19=3) then begin
          RunWindows3;
          halt;
        end else begin
          if FileNum19=1 then begin
            assign(StarArea2, ImpoFlag7Text);
          end;
        end;
      end;
    end;
  end;
  reset(StarArea2, 16777);
  if ioresult=0 then begin
    read(StarArea2View, UtilFlag5);
    findfirst(UtilArea10, 32, SearchRec(ConfBuf9View));                 { Start the directory search. }
    if (ioresult<>0) or (HostTotal<>16777) then begin
      TermUIWriteLine('Error reading configuration file', 1);
    end;
    close(StarArea2);
    FidoNum3 := ioresult;
    assign(StarArea2, UtilArea10);
    if InfoArea9<>'BBC' then begin
      TermUIWriteLine('Not a Terminate configuration', 1);
    end;
    CallTotal3 := -1;
    for FileNum19 := 4 to 16776 do begin
      CallTotal3 := UpdateCrc32(mem[dseg: ofs(UtilFlag5)+FileNum19], CallTotal3);
    end;
    if SetuFlag29<>0 then begin
      WindowsCallDos6(1);
    end;
    if (CallTotal3<>UtilFlag5Count) and (ConfirmChoice('Checksum failure in config, load anyway ?', 0, 0)=0) then begin
      TermUIWriteLine('Somebody have patched the .CFG file or possible disk error', 1);
    end;
    if UserFlag6<>0 then begin
      FidoFlag23 := 0;
      for FileNum19 := 1 to 10 do begin
        if Slot73[FileNum19].v<>0 then begin
          FidoFlag23 := 1;
        end;
      end;
      if FidoFlag23<>0 then begin
        FidoFlag23 := 0;
        ImpoFlag7Text := ShowDialogsPassword('Password');
        if (LastKey=13) and (ImpoFlag7<>0) then begin
          if StarFlag17<>0 then begin
            ProcessTermUtil3;
          end;
          FidoFlag23 := 0;
          for FileNum19 := 1 to 10 do begin
            if ImpoFlag7Text=UpperString(UserBuf8Buffer[FileNum19]) then begin
              FidoFlag23 := 1;
            end;
          end;
        end;
        if FidoFlag23=0 then begin
          if StarFlag17<>0 then begin
            ProcessTermUtil3;
          end;
          ShowTermUtil('Password error, program Terminated');
          SetCursorPos(StarFlag11, StarFlag12);
          StarFlag25Word := 0;
          InitVideo;
          MoveCursor(1, 20);
          halt(253);
        end;
      end;
    end else begin
      if StarFlag17<>0 then begin
        ProcessTermUtil3;
      end;
    end;
    if pos('/FIX ', StarArea3)<>0 then begin
      StartupWriteLineData;
    end;
    getdate(CallNum, CallNum2, StarNum2, PhonNum4);                     { Read the system date. }
    PhonNum5 := CallNum;
    PhonNum6 := CallNum2;
    PhonNum7 := StarNum2;
    UtilNum3 := DateToDays(PhonNum5View);
    if UtilNum>UtilNum3 then begin
      UtilNum := UtilNum3;
    end;
    if UtilNum3<>StarNum then begin
      EngTotal2 := 0;
    end;
    if (((UtilNum3 - 30)>StarNum) or ((UtilNum3 + 30)<StarNum)) and (ConfirmChoice('Possible date conflict '+
  MenuFmtReadDate+
', enter new date ?', 1, 0)<>0) then begin
      ImpoFlag7Text := LongStr(CallNum);
      SetuNum5 := ShowTermUtil2(ImpoFlag7Text, 'Year', 6, ConfigCharsView);
      CallNum := LeadingNumber(ImpoFlag7Text);
      ImpoFlag7Text := LongStr(CallNum2);
      if SetuNum5<>27 then begin
        SetuNum5 := ShowTermUtil2(ImpoFlag7Text, 'Month', 6, ConfigCharsView);
      end;
      CallNum2 := LeadingNumber(ImpoFlag7Text);
      ImpoFlag7Text := LongStr(StarNum2);
      if SetuNum5<>27 then begin
        SetuNum5 := ShowTermUtil2(ImpoFlag7Text, 'Day', 6, ConfigCharsView);
      end;
      StarNum2 := LeadingNumber(ImpoFlag7Text);
      if SetuNum5<>27 then begin
        setdate(CallNum, CallNum2, StarNum2);
      end;
    end;
    randomize;
    if (random(4)=2) and (GetStrUtil13(InfoArea170, 666)='') then begin
      FileNum19 := 1;
      while (FileNum19<11) and (Slot26[FileNum19].v=0) do begin
        inc(FileNum19);
      end;
      if FileNum19<11 then begin
        FidoBuf3View := GetStrUtil13(UserBuf5Buffer[FileNum19], 666);
      end;
    end;
  end else begin
    InfoTextFindFileName2(0);
  end;
end;
{$F+}
{ Write a line of text. }
procedure StartupWriteLine;
begin
  ClearWindow;
  UserFlag51 := 143;
  {$I+}writeln(output, GetStrUtil14(
'„⁄'#12'Å'#16'Ÿ°êk”'#21'Ín9„É&'#127'm&'#5#2'8='#255'L·'#16'0a%ÿ¥@Õ'#19'å'#7'ë∫º¡'#21':Qsé7’é5'#0';É'#12'HU8', 29510,
-1161915986)); {$I-}
  for FileNum19 := 1 to 5 do begin
    ShowTermUtilTransfer(3);
  end;
  RunWindows3;
  halt(252);
end;
{$F-}
{ Save the screen for the dialogue. }
procedure StartupAssignFile2;
var
  Val3: byte;
  Val4: byte absolute Val3;
  Temp2: shortint absolute Val3;
begin
  Slot27 := 194;
  getdir(0, ShellDirectory);
  if StarFlag23=0 then begin
    chdir(copy(UtilArea11, 1, UtilArea11Value - 10));
    FidoNum3 := ioresult;
  end else begin
    OpenWindow(1, 1, ScreenCols, ScreenRows, 7, 7, 0, 0, 7, '');
  end;
  UIFlag42 := 0;
  StarFlag20 := 0;
  setcbreak(boolean(0));
  MainFlag11 := 0;
  EngFlag24 := 0;
  KeysFlag19 := 0;
  SetuFlag109 := 0;
  DispatchInfoText2(7);
  UserFlag51 := 7;
  PositionWindows2;
  if UserFlag5<>4 then begin
    UserArea := TrimRight(GetStrUtil13(UserArea, 56363));
    ImpoFlag7Text := UtilArea11+GetStrUtil14('SÑ'#255, 66019, -1161944496);
    CanonicalPath(ImpoFlag7Text);
    if UserArea<>ImpoFlag7Text then begin
      StartupWriteLine;
    end;
  end;
  InitRegInfo;
  if StarFlag16=7 then begin
    StarFlag2 := 1;
  end;
  StartupFindFileConfiguration;
  UpdateDistributionFile(0);
  if SetuFlag29<>0 then begin
    WindowsCallDos6(1);
  end;
  if SetuFlag28<>0 then begin
    DispatchWindows2(850);
  end;
  if (SetuFlag18<>0) and (SetuFlag19<>0) then begin
    if WindFlag22<>0 then begin
      DispatchInfoText2(SetuFlag19);
    end else begin
      DispatchInfoText2(SetuFlag18);
    end;
  end;
  SetuFlag12 := SetuFlag33;
  SetuFlag13 := SetuFlag34;
  SetuFlag14 := FileFlag16;
  SetuFlag15 := SetuFlag31;
  SetuFlag16 := SetuFlag32;
  SetuFlag17 := SetuFlag36;
  StarFlag22 := UserFlag9;
  MenuFlag := SetuFlag39;
  EmsiFlag6 := 0;
  DirectVideo := 0;
  SetuFlag112 := 0;
  if SetuFlag22=0 then begin
    DirectVideo := 1;
    SetuFlag112 := 1;
  end else begin
    if SetuFlag22=1 then begin
      DirectVideo := 1;
    end;
  end;
  CheckSnow := SetuFlag23;
  WinPFlag := SetuFlag41;
  SetuFlag := SetuFlag36;
  UIArea3 := SetuFlag96Text;
  TermEngReadBlock3;
  UIArea2 := SetuArea10;
  DialTotal3 := 0;
  DialTotal2 := 0;
  UtilTotal := 0;
  KeysFlag24 := KeysFlag18;
  EngFlag33 := SetuFlag58;
  ExtPFlag := ProtFlag32;
  KeysFlag25 := Slot20[StarFlag22].v;
  for Val4 := 0 to 7 do begin
    PortAddressesBuffer[Temp2] := Slot31[Temp2 + 1].v;
    PortIrqsBuffer[Temp2] := Slot32[Temp2 + 1].v;
    PortControlsBuffer[Temp2] := Slot33[Temp2 + 1].v;
  end;
  KeysFlag23 := SetuFlag75;
  KeysFlag := 0;
  if EngFlag23<>0 then begin
    KeysFlag := KeysFlag or 1;
  end;
  if KeysFlag2<>0 then begin
    KeysFlag := KeysFlag or 2;
  end;
  DialFlag5 := byte(SetuFlag21<>0);
  if SetuFlag21=2 then begin
    SetuNum := 4;
  end else begin
    SetuNum := 1;
  end;
  EngFlag6 := SetuFlag20;
  StarFlag3 := SetuFlag79;
  InfoFlag3 := SetuFlag81;
  XferFlag8 := SetuFlag81;
  LastKey := 0;
  StartClock(1);                                                        { Mark the start of the interval. }
  AvtPrefixView := 'AVT1, Terminate, (C) 1992-94 by Strathrory';
  KeysFlag21 := 0;
  StarFlag21 := GetWinPick7;
  SetWinPick3(0);
  ImpoFlag7Text := GetCountry6(InfoNum7);
  MenuArea := DialFlag11View;
  MenuArea2 := ZoneFlagView;
  StrUArea := InfoFlag41View;
  StrUFlagView := UIFlag34View;
  WinPFlag16 := UserFlag28;
  EngFlag30 := SetuFlag71;
  EngFlag31 := SetuFlag72;
  EngFlag32 := SetuFlag73;
  KeysFlag12 := SetuFlag47;
  KeysFlag13 := SetuFlag49;
  EngArea2 := '^'+LongStr(InfoFlag17);
  EngArea3 := '^'+LongStr(InfoFlag16);
  EmsiFlag6 := 0;
  EmsiFlag7 := 0;
  SetuFlag4 := byte((ExtendedKeyboard<>0) and (SetuFlag61<>0));
  UartFlag7 := 3;
  EngTotal := 0;
  UIAddr := @RunTermEng8;
  if StarFlag16=3 then begin
    SetuFlag83 := 0;
    SetuFlag84 := 0;
  end;
  assign(UserBufView, ExpandEnv(GetStrUtil13(UserArea4, 83312654)));
  UserTotal := GetStartup2(UserArea5);
  if SetuNum2>0 then begin
    DialogsReadBlockFile;
  end;
  RunTermEng3('Start');
end;
{$F+}
{ Allow for the width of the current screen. }
procedure StartupSetWindowError;
var
  Buf202: array[1..2] of byte;
  Val22: byte absolute Buf202;
  Buf193: array[1..2] of byte;
  Val23: byte absolute Buf193;
begin
  StrUtilCopyData2(Slot100, Val22, Val23);
  ExitAddress := StarTotal3;
  if Slot100<>0 then begin
    VersionAssignFileError;
    SetWindow(1, 1, ScreenCols, ScreenRows);
    UserFlag51 := 7;
    PositionWindows2;
    {$I+}writeln(output, 'A runtime error occured, check ERRORS.LOG for details'); {$I-}
    SetCursorPos(StarFlag11, StarFlag12);
    if FidoNum3=0 then begin
      close(FidoStream);
    end;
    FidoNum3 := ioresult;
    Slot100 := 0;
  end;
end;
{ Locate the text in the string. }
procedure StartupAssignFileDevice2;
begin
  if pos('/C:', StarArea3)<>0 then begin
    FileNum19 := pos('/C:', StarArea3) + 3;
    SetuNum5 := 0;
    while ((StarArea3Buffer[FileNum19 + SetuNum5])<>32) and ((FileNum19 + SetuNum5)<StarArea3Value) do begin
      inc(SetuNum5);
    end;
    ImpoFlag7Text := copy(StarArea3, FileNum19, SetuNum5);
    if (pos(':', ImpoFlag7Text)<>0) or (pos('\', ImpoFlag7Text)<>0) then begin
      UtilArea10 := ExpandEnv(ImpoFlag7Text);
    end else begin
      UtilArea10 := ProgFlagView+ExpandEnv(ImpoFlag7Text);
    end;
  end else begin
    UtilArea10 := UtilArea11+'CFG';
  end;
  if UserFlag5<>4 then begin
    ImpoFlag7Text := TrimRight(GetStrUtil13(PadRight(UserArea3, 69), 3421));
    if ImpoFlag7<>0 then begin
      UtilArea10 := ImpoFlag7Text;
    end;
  end;
  assign(StarArea2, UtilArea10);
  if pos('/MODE:', StarArea3)<>0 then begin
    WindFlag13 := word(LeadingNumber(copy(StarArea3, pos('/MODE:', StarArea3) + 6, 1)));
    SetWindows2(WindFlag13);
    {$I+}writeln(output, 'Assuming videomode'); {$I-}
  end else begin
    SetWindows2(65535);
  end;
  if pos('/F ', StarArea3)<>0 then begin
    StarFlag23 := 1;
  end else begin
    StarFlag23 := 0;
  end;
  HostFlag2 := byte(pos('/LOGIN ', StarArea3)<>0);
  if pos('/CONFIG ', StarArea3)<>0 then begin
    PortFlag2 := 1;
  end;
  if pos('/SKIP ', StarArea3)=0 then begin
    CpuProbeCallDos3;
    StarFlag24 := IsPS2;
  end else begin
    PortFlag := 1;
    StarFlag24 := 0;
  end;
  if pos('/SCRLEN:', StarArea3)<>0 then begin
    WindFlag27 := word(LeadingNumber(copy(StarArea3, pos('/SCRLEN:', StarArea3) + 8, 3)));
    StarFlag14 := WindFlag27;
    WindowsCallDos;
  end;
  if pos('/SCRCOL:', StarArea3)<>0 then begin
    WindFlag28 := word(LeadingNumber(copy(StarArea3, pos('/SCRCOL:', StarArea3) + 8, 3)));
    StarFlag15 := WindFlag28;
    WindowsCallDos;
  end;
  if pos('/TASK:', StarArea3)<>0 then begin
    TaskFlag := word(LeadingNumber(copy(StarArea3, pos('/TASK:', StarArea3) + 6, 1)));
    if TaskFlagView>7 then begin
      TaskFlag := 0;
    end;
    if TaskFlagView>=0 then begin
      {$I+}writeln(output, 'Forcing: '+GetTaskEnv(TaskFlagView)); {$I-}
    end;
  end else begin
    if pos('/SKIP ', StarArea3)=0 then begin
      TaskEnvCallDos;
    end;
  end;
  if pos('/DEVICE:', StarArea3)<>0 then begin
    StarFlag7 := word(LeadingNumber(copy(StarArea3, pos('/DEVICE:', StarArea3) + 8, 2)));
    if StarFlag7>10 then begin
      StarFlag7 := 255;
    end else begin
      {$I+}writeln(output, 'Forcing: Device ', StarFlag7); {$I-}
    end;
  end;
  if pos('/PORT:', StarArea3)<>0 then begin
    StarFlag8 := word(LeadingNumber(copy(StarArea3, pos('/PORT:', StarArea3) + 6, 1)));
    if (StarFlag8<1) or (StarFlag8>8) then begin
      StarFlag8 := 255;
    end else begin
      {$I+}writeln(output, 'Forcing: COM', StarFlag8); {$I-}
    end;
  end;
  if pos('/BAUD:', StarArea3)<>0 then begin
    StarTotal2 := LeadingNumber(WordAt(copy(StarArea3, pos('/BAUD:', StarArea3) + 6, 255), 1));
  end;
  if pos('/V', StarArea3)<>0 then begin
    KeysNum := 303;
  end;
end;
{ Mark the start of the interval. }
procedure StartupReadBlockFax;
begin
  UtilArea := GetStrUtil14('≥Æ†íN', 37623, -1161941582);
  RunVersion;
  if (pos('/CONVERT ', StarArea3)<>0) or (pos('/PRINT ', StarArea3)<>0) then begin
    StarFlag := 1;
  end;
  if StarFlag9<>0 then begin
    ClearWindow;
    if pos('/FAX', StarArea3)<>0 then begin
      {$I+}writeln(output, 'Fax command line switches:'#10); {$I-}
      {$I+}writeln(output, '/FAX /SEND filename(TXT,PCX,TIFF,APF) number-to-dial to-user(blanks=underscores)'); {$I-}
      {$I+}writeln(output, '/FAX /SEND C:\AUTOEXEC.BAT 4264xxxx'); {$I-}
      {$I+}writeln(output, '/FAX /SEND C:\AUTOEXEC.BAT 4264xxxx Bo_Bendtsen'#10); {$I-}
      {$I+}writeln(output, '/FAX /RECEIVE (Go into faxreceive mode)'#10); {$I-}
      {$I+}writeln(output, '/FAX /MULTI filename file-with-numbers /RESET(to reset file)'); {$I-}
      {$I+}writeln(output, '/FAX /MULTI MULTIFAX.TXT MULTI.LST /RESET'); {$I-}
      {$I+}writeln(output, '/FAX /MULTI INFO1094.TXT MULTI.LST'#10); {$I-}
      {$I+}writeln(output, '/CONVERT filename [From APF to PCX only: /HALF /DCX]'); {$I-}
      {$I+}writeln(output, '/CONVERT C:\AUTOEXEC.BAT  (TXT,PCX,TIFF. Will create C:\AUTOEXEC.APF)'); {$I-}
      {$I+}writeln(output, '/CONVERT C:\AUTOEXEC.APF  (Will create C:\AUTOEXEC.PCX)'#10); {$I-}
      {$I+}writeln(output, '/CONVERT C:\AUTOEXEC.APF  (Will create C:\AUTOEXEC.PCX)'#10); {$I-}
      {$I+}writeln(output, '/CONVERT C:\AUTOEXEC.APF /DCX /HALF (Will create C:\AUTOEXEC.DCX)'#10); {$I-}
      {$I+}writeln(output, '/PRINT filename (Will convert/print file if not APF)'#10); {$I-}
    end else begin
      if pos('/EXAMPLES', StarArea3)<>0 then begin
        {$I+}writeln(output, 'Example command lines:'#10); {$I-}
        {$I+}writeln(output, 'Use other configuration, overlay on disk, increase overlay buffer, mono-mode.'); {$I-}
        {$I+}writeln(output, 'TERMINAT /C:TERM1.CFG /DISK /BUF:64 /MODE:0'#10); {$I-}
        {$I+}writeln(output, 'Human caller at mailer. Start host mode and exit back to mailer from batchfile.'); {$I-}
        {$I+}writeln(output, 'TERMINAT /HOST /LOGIN /PORT:%1 /BAUD:%2'#10); {$I-}
        {$I+}writeln(output, 'Call mailboss, send and recieve mail/files automatic.'); {$I-}
        {$I+}writeln(output, 'TERMINAT /BOSS'#10); {$I-}
        {$I+}writeln(output, 'Edit a configuration without initialising any devices.'); {$I-}
        {$I+}writeln(output, 'TERMINAT /CONFIG /C:TEST.CFG'#10); {$I-}
        {$I+}writeln(output, 'Dial a certain entry in the phonebook at startup using COM2.'); {$I-}
        {$I+}writeln(output, 'TERMINAT /DIAL:5 /COM:2'#10); {$I-}
        {$I+}writeln(output, 'Using two Terminate''s on two different computers in the same directory'); {$I-}
        {$I+}writeln(output, 'AUTOEXEC.BAT: Computer 1 : SET NET=1 & Computer 2 : SET NET=2'); {$I-}
        {$I+}writeln(output, 'Both computers can now be started with: TERMINAT /C:TERM%NET%.CFG'); {$I-}
        {$I+}writeln(output, 'and will use TERM1.CFG and TERM2.CFG as configuration file.'); {$I-}
        {$I+}writeln(output); {$I-}
      end else begin
        {$I+}writeln(output, '/F /POINT /V     Startup directly in filemanager / pointsystem / VISIBLE FAST'); {$I-}
        {$I+}writeln(output, '/HOST /LOGIN     Start hostmode, /LOGIN will log in at once and exit afterwards'); {$I-}
        {$I+}writeln(output, '/CONFIG          Only configure then exit'); {$I-}
        {$I+}writeln(output, '/C:filename.ext  Use alternate configuration file (Network:/C:TERMINA%NET%.CFG)'); {$I-}
        {$I+}writeln(output, '/NOCARD /YESCARD Do not test or use any soundcards / Force test on old XT''s'); {$I-}
        {$I+}writeln(output, '/SKIP            Skip systeminfo tests,PS/2 test'); {$I-}
        {$I+}writeln(output, '/DISK  /BUF:xxx  Do not load overlays memory/Increase overlay buffer with x kb'); {$I-}
        {$I+}writeln(output, '/NOXMS           Do not use XMS for overlays, try EMS first'); {$I-}
        {$I+}writeln(output, '/DIAL:xxx        After startup dial this number from phonebook'); {$I-}
        {$I+}writeln(output, '/BOSS[:x]        Call Boss x and send/receive mail/files, /BOSS = Autodial'); {$I-}
        {$I+}writeln(output, '/CALL:node/name  Call Nodenumber or search nodelist for string'); {$I-}
        {$I+}writeln(output, '/FIX             Search/Update BIOS data area for serial ports'); {$I-}
        {$I+}writeln(output, '/SCRLEN:xxx      Force screen length used with custom video'); {$I-}
        {$I+}writeln(output, '/SCRCOL:xxx      Force screen columns used with custom video'); {$I-}
        {$I+}writeln(output, '/DEVICE:x        Force device 1-8 to be used at startup'); {$I-}
        {$I+}writeln(output, '/PORT:x          Force COM-port 1-8 to be used at startup'); {$I-}
        {$I+}writeln(output, '/TASK:x          Force multitasker 1=OS/2,2=WIN,3=DV,4=TV,5=TP,6=DD,7=Virtual'); {$I-}
        {$I+}writeln(output, '/MODE:x          Force videomode 0=Mono,1=CGA,2=EGA,3=MCGA,4=VGA'); {$I-}
        {$I+}writeln(output, '/BAUD:x          Force baudrate at startup'); {$I-}
        {$I+}writeln(output, '/NOIMPORT        If you do not want to autoimport from other configurations'); {$I-}
        {$I+}writeln(output, '/FAX ?           Help and examples on fax command lines'); {$I-}
        {$I+}writeln(output, '/EXAMPLES ?      Show example command lines'); {$I-}
      end;
    end;
    halt;
  end;
  if pos('/UPG ', StarArea3)<>0 then begin
    InfoTextFindFileName2(1);
    halt;
  end;
  if RunCpuProbe4<20 then begin
    {$I+}writeln(output, 'Please put FILES=20 in CONFIG.SYS. (Current = '+LongStr(RunCpuProbe4)+')'); {$I-}
    WaitTicks(100);
  end;
  RunWindows4;
  StarAddr := @StartupGetDirectoryInformation;
  StartupAssignFileDevice2;
  StartupAssignFile2;
  if StarFlag18<>0 then begin
    DialogsAssignFile2(0);
  end;
  if StarFlag23<>0 then begin
    StartupReadKeyError(0);
    DialogsCallDos;
    UserFlag51 := StarFlag13;
    PositionWindows2;
    FileMgrClearBuffer(1);
    DialogsCallDos3;
    if SetuFlag62<>0 then begin
      TermUtilAssignFile3(0);
    end;
    if StarFlag18<>0 then begin
      DialogsAssignFile4;
    end;
    CloseWindow;
    if ScreenRows=StarFlag14 then begin
      SetCursorPos(StarFlag11, StarFlag12);
    end else begin
      RunWindows3;
    end;
    SetWinPick3(StarFlag21);
    StartupSetWindowError;
    if StarFlag10>=ScreenRows then begin
      StarFlag10 := ScreenRows - 1;
    end;
    WriteAt(1, StarFlag10, RepeatChar(32, ScreenCols));
    MoveCursor(WindFlag15, StarFlag10);
    if StarFlag4<>0 then begin
      TermUtilReadDate2;
    end;
    meml[64: 240] := 0;
    halt;
  end else begin
    if SetuFlag29<>0 then begin
      WindowsCallDos6(1);
    end;
    if (((SetuFlag64<>0) and (StarFlag16=7)) or (StarFlag16=3)) and (StarFlag=0) then begin
      DrawInfoText;
    end;
    randomize;
    StarNum3 := RunStrUtil(2);
    if StarNum3<>0 then begin
      StarNum3 := RunStrUtil(600);
    end;
    UtilFlag17 := random(4);
    SetTermUtil11;
    StartClock(6);                                                      { Mark the start of the interval. }
    if PortFlag2=0 then begin
      if (SetuFlag84<>0) and (StarFlag7=255) then begin
        ShowConfigDevice(CentreCol - 12, ImpoFlag);
      end;
      if StarFlag7=255 then begin
        XferFlag22 := ImpoFlag;
      end else begin
        XferFlag22 := StarFlag7;
      end;
      PhonArea4 := PhonBuf2Buffer[XferFlag22];
      SetTermEng9(XferFlag22);
      if StarFlag8<>255 then begin
        ConfFlag33 := StarFlag8;
      end;
      if StarTotal2<>(-1) then begin
        ConfTotal5 := StarTotal2;
        DispatchConfig(Slot68[XferFlag22].v, ConfTotal5Value);
        {$I+}writeln(output, 'Forcing: Baud ', ConfTotal5); {$I-}
      end;
      ReportTermEngAddress(1);
      TermEngClearBuffer;
    end;
    ConfigAllocBufferMemory;
    if MainFlag9<>0 then begin
      DialogsReadBlock2;
    end;
    fillchar(FileFlag2, 1477, 0);
    assign(StarArea, ProgFlagView+'TERMINAT.TBK');
    if SetuFlag68<>0 then begin
      reset(StarArea, 1477);
      if ioresult=0 then begin
        read(StarAreaView, FileFlag2);
        close(StarArea);
        if ioresult<>0 then begin
          fillchar(FileFlag2, 1477, 0);
        end;
      end;
    end;
    TermEmulAllocBuffer2;
    SoundQSetVector2(1);
    DialogsCallDos;
    if (not (CpuPPosnValue in [0..5])) or (pos('/YESCARD ', StarArea3)<>0) then begin
      if pos('/NOCARD ', StarArea3)<>0 then begin
        {$I+}writeln(output, 'Sound cards check disabled'); {$I-}
      end else begin
        SetSoundQ4;
        RunCpuProbe8;
      end;
    end;
    if (StarFlag16=7) and (KeyReady=0) then begin
      ReportTermUtil(1);
      ImpoFlag7Text := 'TERMINAT.LGO';
      if TermUtilFindFile(ImpoFlag7Text)<>0 then begin
        ImpoFlag7Text := UtilFlag6View+ImpoFlag7Text;
      end else begin
        ImpoFlag7Text := ProgFlagView+ImpoFlag7Text;
      end;
      findfirst(ImpoFlag7Text, 32, SearchRec(ConfBuf9View));            { Start the directory search. }
      if DosStatus=0 then begin
        FidoFlag23 := 0;
        UserFlag51 := SetuFlag30;
        PositionWindows2;
        assign(ImpoArea5, ImpoFlag7Text);
        reset(ImpoArea5, 1);
        if ioresult=0 then begin
          repeat
            {$I+}blockread(ImpoArea5, UIFlag40, 4096, SetuNum5); {$I-}
            for FileNum19 := 1 to SetuNum5 do begin
              if (GetTermEmul=0) and (UIFlag39Buffer[FileNum19]=1) then begin
                FidoFlag23 := 1;
              end else begin
                PositionTermEng4(UIFlag39Buffer[FileNum19]);
              end;
            end;
          until (SetuNum5<>4096) or (SetuNum5=0);
          close(ImpoArea5);
          FidoNum3 := ioresult;
          if (FidoFlag23<>0) and (KeyReady=0) then begin
            WriteColourAt(1, ScreenRows, InfoFlag16, PadRight(CentreText('Press any key to start Terminate', ScreenCols
  shr 1),
ScreenCols));
            while KeyReady=0 do begin
              RunTaskEnv2;
            end;
          end else begin
            StartClock(8);                                              { Mark the start of the interval. }
            while (KeyReady=0) and (ElapsedSecs(8)<5) do begin
              RunTaskEnv2;
            end;
          end;
          ScanWinPick2;
          PositionTermUtil5;
        end;
      end;
    end else begin
      if KeyReady<>0 then begin
        ScanWinPick2;
      end;
    end;
    ReportTermUtil(StarFlag22);
    TermUtilAssignFile4(InfoBuf8Buffer[StarFlag22]);
  end;
  LastKey := 0;
  if PortFlag2<>0 then begin
    ShowSetupGen2;
    LastKey := 65535;
  end else begin
    if StarFlag=0 then begin
      SetDialogs4;
      PositionTermUtil5;
      RunTermEng6(DialFlag17, DialFlag18);
      WinPFlag6 := SetuFlag53;
      if SetuFlag53<>0 then begin
        SetMousePos(ScreenCols, ScreenRows);
        RunMouseDrv15;
      end;
      RunWindows3;
      KeysFlag14 := 1;
      if HostFlag2=0 then begin
        ReportDialogsCarrier3(ModeFlag4, ModeFlag9);
      end;
      KeysFlag14 := 0;
    end;
  end;
  StartupReadKeyError(1);
  findfirst(ExpandEnv(SetuArea5+SetuArea6), 32, SearchRec(ConfBuf9View));
  if DosStatus=0 then begin
    StarTotal := DialTotal4;
  end;
end;
{ Run startup. }
procedure RunStartup3;
var Buf203: array[1..190] of byte; Buf204: array[0..1] of record v: byte; f: array[1..2] of byte end absolute Buf203;
  Val24: byte; Buf205: array[0..1] of record v: byte; f: array[1..2] of byte end absolute Val24; Val25: byte;
  Buf206: array[0..1] of record v: byte; f: array[1..2] of byte end absolute Val25; Total11: longint absolute Val25;
  Temp6: TByteArray192 absolute Val25; Buf207: array[1..190] of byte; Buf208: array[0..1] of record v: byte; f:
  array[1..2] of
byte end absolute Buf207; Val26: byte; Buf209: array[0..1] of record v: byte; f: array[1..2] of byte end absolute Val26;
 Val27: byte; Buf210: array[0..1] of record v: byte; f: array[1..2] of byte end absolute Val27; Temp7: TByteArray192
absolute Val27;
{$F-}
  { Run startup. }
  procedure RunStartup2(Temp8: TByteArray192);
  begin
    WaitMillis(10);
    WaitRetrace;
    asm
      mov bx,0
      mov cx,$40
      mov ax,ss
      mov es,ax
      lea dx,TDataFields(Temp8).v
      mov ax,$1012
      int $10
    end;
  end;
{$F+}
{$F-}
  { Scan startup. }
  procedure ScanStartup;
  begin
    Temp7 := Temp6;
    FidoFlag23 := 0;
    while FidoFlag23=0 do begin
      FidoFlag23 := 1;
      for FileNum19 := 0 to 63 do begin
        if Buf210[FileNum19].v>1 then begin
          dec(Buf210[FileNum19].v, 2);
          FidoFlag23 := 0;
        end;
        if Buf209[FileNum19].v>1 then begin
          dec(Buf209[FileNum19].v, 2);
          FidoFlag23 := 0;
        end;
        if Buf208[FileNum19].v>1 then begin
          dec(Buf208[FileNum19].v, 2);
          FidoFlag23 := 0;
        end;
      end;
      RunStartup2(Temp7);
      WaitMillis(1);
    end;
  end;
{$F+}
{$F-}
  { Return the work area to the heap. }
  procedure StartupFreeBufferPhonebook;
  begin
    FidoFlag23 := 0;
    while FidoFlag23=0 do begin
      FidoFlag23 := 1;
      for FileNum19 := 0 to 63 do begin
        if Buf210[FileNum19].v<Buf206[FileNum19].v then begin
          inc(Buf210[FileNum19].v);
          FidoFlag23 := 0;
        end;
        if Buf209[FileNum19].v<Buf205[FileNum19].v then begin
          inc(Buf209[FileNum19].v);
          FidoFlag23 := 0;
        end;
        if Buf208[FileNum19].v<Buf204[FileNum19].v then begin
          inc(Buf208[FileNum19].v);
          FidoFlag23 := 0;
        end;
      end;
      RunStartup2(Temp7);
      WaitMillis(1);
    end;
  end;
{$F+}
begin
  if StarFlag4<>0 then begin
    TermUtilReadDate2;
  end;
  meml[64: 240] := 0;
  if SetuFlag62<>0 then begin
    TermUtilAssignFile3(0);
  end;
  if StarFlag18<>0 then begin
    DialogsAssignFile4;
  end;
  if KeysFlag22<>0 then begin
    ShowTermUIScreen(0);
  end;
  ShowTermUtil('Shutting down');
  if (WindFlag13>=3) and (SetuFlag25<>0) and (TaskFlag=255) then begin
    asm
      mov ax,ss
      mov es,ax
      lea dx,Total11
      mov cx,$40
      xor bx,bx
      mov ax,$1017
      int $10
    end;
    ScanStartup;
  end;
  if MainFlag9<>0 then begin
    DialogsWriteBlock;
  end;
  freemem(UITotalPtr, MainFlag7Word);                                   { Return the work area to the heap. }
  freemem(DialAddr, MainFlag7Word);
  if SetuFlag68<>0 then begin
    rewrite(StarArea, 1477);
    if ioresult=0 then begin
      write(StarAreaView, FileFlag2);
      close(StarArea);
    end;
  end;
  if ModeFlag5<>0 then begin
    UpperTermEngDial(ModeFlag5Text, 0);
  end;
  RunTermEng7;
  RunTermEng3('End');
  if MainFlag5<>0 then begin
    close(EngStream);
  end;
  FidoNum3 := ioresult;
  if EngFlag24<>0 then begin
    {$I+}writeln(UIStream, #13#10+RepeatChar(CallFlag2, 79)+#13#10); {$I-}
    close(UIStream);
    FidoNum3 := ioresult;
  end;
  SoundQSetVector2(0);
  RunSoundQ6;
  CloseWindows2;
  DialogsCallDos3;
  if StarFlag16=7 then begin
    freemem(RegITotalPtr, 3905);                                        { Return the work area to the heap. }
  end;
  RunMouseDrv16;
  UserFlag51 := StarFlag13;
  PositionWindows2;
  if StarFlag19<>0 then begin
    WindFlag24 := 0;
    ColourRect(1, 1, ScreenCols, 9, 7);
    DrawLogo(1);
    if WindFlag13=0 then begin
      ColourRect(1, 1, ScreenCols, ScreenRows, 7);
    end;
    DrawWindows(1, 9, ScreenCols, 20, 112, 6, 1);
    SetWindow(2, 10, ScreenCols - 2, 19);
    UserFlag51 := 112;
    ImpoFlag7 := 0;
    if SetuFlag3=1 then begin
      ImpoFlag7Text := GetStrUtil14('"ü~‘*', 15976, -1161944972);
    end else begin
      if SetuFlag3=2 then begin
        ImpoFlag7Text := GetStrUtil14(#8'wx'#16'°', 82110, -1161944792);
      end;
    end;
    if StarFlag16=7 then begin
      ImpoFlag7Text := GetStrUtil14('óD'#24'≤õ™íÛ≥¡/Ÿ~', 86422, -1161939751);
    end;
    {$I+}writeln(output, GetStrUtil14(#11'ÒÃZ»¢/D'#20'w•G', 27716, -1161940741)+ImpoFlag7Text+GetStrUtil14(
  'e^fØx'#30'a'#5,
27960, -1161937444)+UtilArea); {$I-}
    {$I+}writeln(output, GetStrUtil14('Å7‹@Õ§∞◊'#3'ôcoÛ•ΩjÃV3TË'#8'´˜êTΩ\', 62003, -1161924459)); {$I-}
    {$I+}writeln(output, GetStrUtil14('£¨,lD'#2'‡´iy©˝@!'#14'K¶ë>@¢ú’'#13#2'Ö◊¨v98›˝* /*≠˙BçëE˘◊5¡''', 99216,
-1161912033)); {$I-}
    {$I+}writeln(output, GetStrUtil14('…‹£p ¢(°ó'#13'WU·äıÊUY'#21'6=ïææ'#27'•'#1'#JIh'#9#5'¢E', 53006, -1161935254));
  {$I-}
  end;
  if RegIFlag<>0 then begin
    UserFlag51 := 240;
    {$I+}writeln(output, GetStrUtil14('íÏı'#25'ø¯ù)]O"'#16'æöØ¶'#26'yÄ[Ängﬁ'#28'©Ù∆'#12'TÈ O¸`·˝É&‹ËFï'#1, 61610,
-1161930895)); {$I-}
    UserFlag51 := 112;
  end;
  if FidoFlag26<>0 then begin
    randomize;
    if SetuFlag63<>0 then begin
      {$I+}writeln(output, '˛ Encrypting/Writing phonebook, (Method '+LongStr(RunStrUtil(16) + 1)+')'); {$I-}
    end else begin
      {$I+}writeln(output, '˛ Writing phonebook'); {$I-}
    end;
    PhoneIOWriteBlockPhonebook(0);
  end;
  if StarFlag6<>0 then begin
    UserFlag51 := 240;
    {$I+}writeln(output, GetStrUtil13(
'≈Á'#21'ä'#8'”'#30'Õ}˙º'#11'¥Ä#%∆L'#1'O'#127'$áI†'#255'Æ◊¿'#9'ÕñﬁÍÛ/&c˝ Oî}•qâ”¿'#17#31#28'3ûßÿ÷¯'#23'ò'+
#6'‘WÓU¸;´Ëì‡{Ì'#24'Út', 999)); {$I-}
    {$I+}writeln(output, GetStrUtil13(
'ÃBñû'#14'k∂f'#3'˜hì∆∏'#25'∞'#3'q®'#27'ÊÍŸ'#19'T ˚ Í'#3'ì{∑€)'#14'8±pÑﬁÕâ'#9#25'NàΩ3¶C›ÈöU!€ÿ;>òDΩ=1'#127+
#6'U«ïÒπ”ç«lì*'#24, 998)); {$I-}
    randomize;
    {$I+}writeln(output, '('+HexWord(random(32768))+'h)'); {$I-}
  end else begin
    chdir(ShellDirectory);
    FidoNum3 := ioresult;
    if (UIFlag5Word<>0) and (SetuFlag66<>0) then begin
      if StarFlag19<>0 then begin
        {$I+}writeln(output, '˛ Flushing Disk Cache'); {$I-}
      end;
      CpuProbeCallDos2;
    end;
    if (StarFlag19<>0) and (HostFlag<>0) then begin
      UserFlag51 := 240;
      case HostFlag of
        249: begin
          {$I+}writeln(output, '˛ Semaphore exit '+SetuArea6+' changed'); {$I-}
        end;
        250: begin
          {$I+}writeln(output, '˛ Due to inactivity, Terminate was terminated after '+LongStr(UINum3 div 60)+
' minute(s) '+LongStr(UINum3 mod 60)+' seconds'); {$I-}
        end;
        251: begin
          {$I+}writeln(output, '˛ Out of diskspace'); {$I-}
        end;
      end;
      UserFlag51 := 112;
      {$I+}writeln(output, '˛ Errorlevel ', HostFlag); {$I-}
    end;
    if (StarFlag16<>7) and (SetuFlag3=0) and (StarFlag19<>0) then begin
      if (UtilNum + 21)<UtilNum3 then begin
        UserFlag51 := 240;
        {$I+}writeln(output, '˛ '+GetStrUtil14(#127#23'*…·'#13'áÈFür¿'#255#21'ƒŒ– z72'#20'¥YæC'#8'÷', 84449, -1161921998)+
LongStr(UtilNum3 - UtilNum)+GetStrUtil14(#12'¿„%D‰', 10046, -1161937941)); {$I-}
        UserFlag51 := 112;
        {$I+}writeln(output, '˛ '+GetStrUtil14(
'oY√'#20'VüÔƒ Œ≥G'#17'{nó'#1'˛ng '#13't<2m'#4#19'·ÿ zAØûÌ’Ø˝>‰V2Ib"$Œ÷‹ië„„É÷gâŸ'#14'ÿ', 63165, -1161914838)); {$I-}
        {$I+}writeln(output, '˛ '+GetStrUtil14(
#0'E{º∏Ke¸†°]I∆˚_!r'#28'ıÒùFmy'#21'÷;_y<˛¿j'#31'”6Yª'#18'Ë«≈'#9'¶]@wﬂCáÖœ•', 41975, -1161907003)); {$I-}
        if (ChangeDirectory(ProgFlagView+GetStrUtil14('J˜¸ÿæ¸'#28'''', 75549, -1161938729)))<>0 then begin
          UserFlag51 := StarFlag13;
          DrawWindows(ScreenCols - 13, 1, ScreenCols, 24, 7, 1, 1);
          findfirst('*.REG', 32, SearchRec(ConfBuf9View));              { Start the directory search. }
          FileNum19 := 2;
          while (DosStatus=0) and (FileNum19<24) do begin
            if FidoFlag27Text='README.REG' then begin
              UserFlag51 := 143;
            end else begin
              UserFlag51 := 15;
            end;
            WriteAt(ScreenCols - 12, FileNum19Value, FidoFlag27Text);
            findnext(SearchRec(ConfBuf9View));
            inc(FileNum19);
          end;
        end else begin
          UserFlag51 := 143;
          {$I+}writeln(output, '˛ '+GetStrUtil14('4qËHí'#0'zM<C≥'#25#27'hﬂËTk¡ñ5é&ç≥m('#7'Z.'#1'''Œ—'#30'+eIŸ?'#2'´:',
42610, -1161905416)); {$I-}
        end;
      end else begin
        {$I+}writeln(output, GetStrUtil13('wÀ'#10'Af©Æöﬁtq', 888)+LongStr((UtilNum + 21) - UtilNum3)+GetStrUtil13(
#30'©Ê'#0'Ê(H·'#5'ßá¸0'#18'E∆S¿e'#4#6#0#23'∆Ωq€'#30'PuSÄìÒ9'#29'\', 789)); {$I-}
      end;
    end;
  end;
  UserFlag51 := StarFlag13;
  if (WindFlag13>=3) and (SetuFlag25<>0) and (TaskFlag=255) then begin
    RunWindows4;
    StartupFreeBufferPhonebook;
  end;
  if ScreenRows=StarFlag14 then begin
    SetCursorPos(StarFlag11, StarFlag12);
  end else begin
    RunWindows3;
  end;
  SetWinPick3(StarFlag21);
  StartupSetWindowError;
  SetWindow(1, 1, ScreenCols, ScreenRows);
  MoveCursor(1, ScreenRows - 2);
end;
begin
  StarTotal3 := ExitAddress;
  Slot5 := @StartupSetWindowError;
end.
