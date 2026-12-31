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
uses Dos, Overlay, TermCnst, TermVars, Config, Dialogs, TermUI, InfoText, SetupGen, RegInfo, PhoneIO, TermUtil, TransEd,
  Version, TermLogo, TermEng, TermEmul, SoundQ, CpuProbe, FileMgr, FileUtil, ApUart, WinPick, KeyInput, TaskEnv, Windows,
  MouseDrv, MenuFmt, StrUtil, HexTools, Country, ApPort, StrCase, Calendar, OpCrt;
type
  TDataFields=record case byte of 0: (z: array[1..192] of byte); 1: (v: longint) end;
var
  StarTotalPtr: pointer absolute StarTotal;
  StarBufView: TStr80 absolute StarBuf;
  UIFlag5Word: word absolute UIFlag5;
  InfoBufBuffer: array[0..1] of word absolute InfoBuf;
  InfoBuf2Buffer: array[0..1] of byte absolute InfoBuf2;
  InfoBuf3Buffer: array[0..1] of byte absolute InfoBuf3;
  ConfBufView: ZSet absolute ConfBuf;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  Slot5: pointer absolute ExitProc;
  Slot100: longint absolute ErrorAddr;
  Slot65: longint absolute RandSeed;
  Slot28: byte absolute FileMode;
  CpuPPosnValue: byte absolute CpuPPosn;
  StarBuf2View: file absolute StarBuf2;
  StarBuf2View2: FByte absolute StarBuf2;
  TaskFlagView: shortint absolute TaskFlag;
  StrUFlagView: TStr1 absolute StrUFlag;
  UserArea3Value: byte absolute UserArea3;
  UITotalPtr: pointer absolute UITotal;
  KeysFlag10Buffer: array[0..1] of byte absolute KeysFlag10;
  KeysFlag10Text: string absolute KeysFlag10;
  UserBufView: file absolute UserBuf;
  UtilFlag12Count: longint absolute UtilFlag12;
  Slot68: array[0..1] of record v: byte; f: array[1..55] of byte end absolute PhonFlag16;
  HostFlag26Buffer: array[0..1] of TStr55 absolute HostFlag26;
  Slot9: array[0..1] of record v: word; f: array[1..2] of byte end absolute TranFlag13;
  Slot31: array[0..1] of record v: byte; f: array[1..3] of byte end absolute TranFlag15;
  Slot32: array[0..1] of record v: byte; f: array[1..3] of byte end absolute ImpoFlag;
  PhonBufBuffer: array[0..1] of TStr55 absolute PhonBuf;
  MainFlag6Word: word absolute MainFlag6;
  DialFlag12View: TStr1 absolute DialFlag12;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  UIFlag31View: TStr1 absolute UIFlag31;
  InfoFlag30View: TStr1 absolute InfoFlag30;
  ModeFlag5Text: string absolute ModeFlag5;
  UtilFlag13View: TStr46 absolute UtilFlag13;
  SetuFlag73Text: string absolute SetuFlag73;
  InfoBuf9Buffer: array[0..1] of TStr28 absolute InfoBuf9;
  Slot21: array[0..1] of record v: byte; f: array[1..28] of byte end absolute ProtFlag33;
  Slot27: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf5;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  Slot74: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf8;
  UserBuf8Buffer: array[0..1] of TStr189 absolute UserBuf8;
  FidoBuf3View: TStr30 absolute FidoBuf3;
  StarFlag22View: TStr16 absolute StarFlag22;
  FaxRArea3Value: byte absolute FaxRArea3;
  StarAreaView: FByte absolute StarArea;
  RegIFlag5Buffer: array[0..1] of byte absolute RegIFlag5;
  CallNumValue: byte absolute CallNum;
  StarFlag24View: TStr79 absolute StarFlag24;
  UtilArea11Value: byte absolute UtilArea11;
  EmsiNum2View: TByteArray12 absolute EmsiNum2;
  ImpoFlag8Text: string absolute ImpoFlag8;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag28Text: string absolute FidoFlag28;
  PhonNum5View: TByteArray6 absolute PhonNum5;
  ProgFlagView: TStr80 absolute ProgFlag;
  ConfTotal5Value: byte absolute ConfTotal5;
  StarArea2Buffer: array[0..1] of byte absolute StarArea2;
  StarArea2Value: byte absolute StarArea2;
  StarFlag29Word: word absolute StarFlag29;
  WindFlag34Word: word absolute WindFlag34;
  DosStatus: word absolute DosError;                              { DOS result code }
  Buf194: array[1..2] of word absolute $0040: $0000;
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
  Buf195: array[1..80] of byte;
  Temp: TStr79 absolute Buf195;
begin
  CallNum := WindFlag34Word;
  SetuNum4 := StarFlag29Word;
  CallTotal3 := memavail;
  CallTotal4 := maxavail;
  OpenWindow(1, 1, 80, 15, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Runtime information ');
  RunWindows4;
  UserFlag50 := ConfFlag30;
  WriteAt(0, 10, '√'+RepeatChar(196, 78)+'¥');
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'Free memory     '+LongStr(CallTotal3));
  ColourRect(18, 1, 26, 1, SetuFlag10);
  WriteAt(32, 1, 'Largest block   '+LongStr(CallTotal4));
  ColourRect(48, 1, 56, 1, SetuFlag10);
  WriteAt(2, 2, 'Overlay');
  WriteAt(2, 3, 'Costs      '+PadRight(CallArea, 5)+PadRight(TrimChars(StrUtilDeleteText4(DialTotal4), [32]), 14)+
'Start costs     '+PadRight(TrimChars(StrUtilDeleteText4(DialTotal2), [32]), 9)+' Used today  '+TrimChars(
  StrUtilDeleteText4(EngTotal2),
[32]));
  ColourRect(18, 3, 26, 3, SetuFlag10);
  ColourRect(48, 3, 56, 3, SetuFlag10);
  ColourRect(70, 3, 77, 3, SetuFlag10);
  UserFlag50 := SetuFlag10;
  if OverFlag2<>0 then begin
    WriteAt(18, 2, 'In EMS');
  end else begin
    if OverFlag<>0 then begin
      WriteAt(18, 2, 'In XMS');
    end else begin
      WriteAt(18, 2, 'On disk');
    end;
  end;
  UserFlag50 := UserFlag9;
  CallTotal3 := ovrgetbuf;
  WriteAt(32, 2, 'Ovr Size        '+LongStr(CallTotal3 div 1024)+'k');
  if CallTotal3>OverTotal then begin
    WriteAt(58, 2, '(Increased '+LongStr((CallTotal3 - OverTotal) div 1024)+'k)');
  end;
  ColourRect(48, 2, 57, 2, SetuFlag10);
  WriteAt(2, 4, 'Configuration   ');
  if (UserFlag5<>4) and (UserArea3Value<>0) then begin
    WriteAt(18, 4, 'Locked');
  end else begin
    WriteAt(18, 4, UtilArea10);
  end;
  WriteAt(2, 5, 'Connect string  '+copy(StarFlag24View, 1, 60));
  WriteAt(2, 6, 'Connect speed   '+LongStr(DialTotal6));
  WriteAt(2, 7, 'Device          '+HostFlag26Buffer[XferFlag22]);
  getdir(0, Temp);
  WriteAt(2, 8, 'Current path    '+copy(Temp, 1, 60));
  WriteAt(2, 9, 'COMSPEC         '+copy(getenv('COMSPEC'), 1, 60));
  ColourRect(18, 4, 78, 9, SetuFlag10);
  WriteAt(2, 11, '⁄Last incoming⁄ '+copy(KeysFlag10Text, 196, 60));
  WriteAt(2, 12, '≥             ¿>'+copy(KeysFlag10Text, 136, 60));
  WriteAt(2, 13, '¿ƒƒƒƒƒƒƒƒƒƒHexƒ>');
  for CallNum := 0 to 29 do begin
    WriteAt((CallNum shl 1) + 18, 13, HexOctet(KeysFlag10Buffer[CallNum + 226]));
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
  Buf196: array[1..4] of byte;
  Total8: longint absolute Buf196;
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
  if StarFlag17=7 then begin
    StarFlag5 := 0;
  end else begin
    StarFlag20 := 1;
  end;
  if StarFlag5<>0 then begin
    EngFlag23 := 1;
    HostFlag18 := 1;
    DialFlag13 := 0;
    SetuFlag27 := 1;
    SetuFlag38 := 0;
    KeysFlag17 := 0;
    if StarFlag6=1 then begin
      EngFlag6 := 0;
      StarFlag3 := 0;
    end else begin
      EngFlag6 := 1;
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
  Buf197: array[1..3] of byte;
  Num7: word absolute Buf197;
  Val5: byte;
  Val6: byte absolute Val5;
begin
  Val6 := 1;
  FidoFlag25 := 0;
  for Val4 := 0 to 3 do begin
    Num7 := InfoBufBuffer[Temp2];
    if (UartTest1(Num7)<>0) and (UartTest2(Num7)<>0) then begin
      FidoFlag25 := 1;
      Buf194[Val6] := Num7;
      inc(Val6);
      if Val6>4 then begin
        Val4 := 3;
      end;
    end;
  end;
  dec(Val6);
  Num6 := (Num6 and 61951) or word(Val6 shl 9);
  if FidoFlag25<>0 then begin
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
  Buf198: array[1..2] of byte;
  Val5: byte;
  Total9: longint absolute Val5;
  Val8: byte;
  Val9: byte absolute Val8;
  Buf199: array[1..2] of byte;
  Val10: byte;
  Total10: longint absolute Val10;
  Val11: byte;
  Val12: byte absolute Val11;
  Buf200: array[1..8] of byte;
  Val13: byte absolute Buf200;
  Buf201: array[1..110] of byte;
  Num8: word absolute Buf201;
  Buf202: array[1..764] of byte;
  Val14: byte;
  Temp3: string absolute Val14;
  Val15: byte;
  Buf203: array[1..20] of byte;
  Val16: byte;
  Val17: byte absolute Val16;
  Val18: byte;
  Val19: byte absolute Val18;
  Buf204: array[1..6] of byte;
  Val20: byte absolute Buf204;
  Buf205: array[1..80] of byte;
  Val21: byte absolute Buf205;
  Buf206: array[1..128] of byte;
  Temp4: file absolute Buf206;
  Temp5: FByte absolute Buf206;
  Buf207: array[1..4] of byte;
  Total11: longint absolute Buf207;
  Val22: byte;
  Val23: byte absolute Val22;
  Buf208: array[1..3] of byte;
  Total12: longint absolute Buf208;
  Val24: byte;
  Val25: byte absolute Val24;
  Buf209: array[1..139] of byte;
  Num9: word absolute Buf209;
  Buf210: array[1..28] of byte;
  Val26: byte;
  Val27: byte absolute Val26;
  Temp6: string absolute Val26;
  Buf211: array[1..79] of byte;
  Val28: byte absolute Buf211;
  Buf212: array[1..128] of byte;
  Temp7: file absolute Buf212;
  Temp8: FByte absolute Buf212;
  Buf213: array[1..4] of byte;
  Total13: longint absolute Buf213;
begin
  assign(Temp4, ProgFlagView+GetStrUtil14('X¿H‰Õ”I0J´Ö˘', 79760, -1161949895));
  reset(Temp4, 1001);
  read(Temp5, Val21);
  close(Temp4);
  if ioresult=0 then begin
    StartupAssignFile := 1;
    Slot65 := Total9;
    for CallNum := ofs(Val20) to ofs(Val9) do begin
      mem[sseg: CallNum] := (mem[sseg: CallNum]) xor random(256);
    end;
    Total13 := -1;
    for CallNum := ofs(Val20) to ofs(Val12) do begin
      Total13 := UpdateCrc32(mem[sseg: CallNum], Total13);
    end;
    if (Total13<>Total10) or (Val19<>0) or (Val13<>0) then begin
      StartupAssignFile := 0;
    end else begin
      StarFlag5 := Val17;
    end;
    StarNum := Num8;
    StarFlag6 := Val13;
    if StarFlag5=0 then begin
      assign(Temp7, UtilArea11+GetStrUtil14('‹j'#31, 21005, -1161944160));
      reset(Temp7, 256);
      read(Temp8, Val28);
      close(Temp7);
      if ioresult=0 then begin
        Slot65 := Total11;
        for CallNum := ofs(Val27) to ofs(Val23) do begin
          mem[sseg: CallNum] := (mem[sseg: CallNum]) xor random(256);
        end;
        Total13 := -1;
        for CallNum := ofs(Val27) to ofs(Val25) do begin
          Total13 := UpdateCrc32(mem[sseg: CallNum], Total13);
        end;
        if (Total13=Total12) and (UtilArea=Temp6) then begin
          StarNum := Num9;
        end;
      end;
    end;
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
  if (DosStatus<>0) or (NodeTotal2<>16777) then begin
    ImpoFlag8Text := StrCaseCopyText5(UtilArea10)+'\'+StrCaseCopyText4(UtilArea10)+'.CBK';
    findfirst(ImpoFlag8Text, 32, SearchRec(ConfBuf9View));
    if NodeTotal2<>16777 then begin
      ShowErrorMessage('Configuration backup size was not correct', 1);
    end else begin
      if (DosStatus=0) and (NodeTotal2=16777) then begin
        TimeTermUtil4('Backup found: '+ImpoFlag8Text, 40, 1);
        unpacktime(DialTotal5, DateTime(EmsiNum2View));
        TimeTermUtil4('The backup configuration file was created: '+NumberField(EmsiNum3, 2)+'-'+
  MonthAbbrevBuffer[HostNum2]+'-'+
LongStr(EmsiNum2)+' '+NumberField(EmsiNum4, 2)+':'+ZeroPad(EmsiNum5, 2)+'.'+ZeroPad(EmsiNum6, 2), 40, 1);
        CallNum := ShowDialogs2('Configuration was bad or missing, load backup (.CBK) instead', 'Yes',
'No, create new configuration', 'Exit to DOS', 0, 3);
        if (CallNum=0) or (CallNum=3) then begin
          RunWindows3;
          halt;
        end else begin
          if CallNum=1 then begin
            assign(StarArea, ImpoFlag8Text);
          end;
        end;
      end;
    end;
  end;
  reset(StarArea, 16777);
  if ioresult=0 then begin
    read(StarAreaView, UtilFlag12);
    findfirst(UtilArea10, 32, SearchRec(ConfBuf9View));                 { Start the directory search. }
    if (ioresult<>0) or (NodeTotal2<>16777) then begin
      TermUIWriteLine('Error reading configuration file', 1);
    end;
    close(StarArea);
    FidoNum3 := ioresult;
    assign(StarArea, UtilArea10);
    if InfoArea9<>'BBC' then begin
      TermUIWriteLine('Not a Terminate configuration', 1);
    end;
    CallTotal3 := -1;
    for CallNum := 4 to 16776 do begin
      CallTotal3 := UpdateCrc32(mem[dseg: ofs(UtilFlag12)+CallNum], CallTotal3);
    end;
    if HostFlag26<>0 then begin
      WindowsCallDos6(1);
    end;
    if (CallTotal3<>UtilFlag12Count) and (ConfirmChoice('Checksum failure in config, load anyway ?', 0, 0)=0) then begin
      TermUIWriteLine('Somebody have patched the .CFG file or possible disk error', 1);
    end;
    if UserFlag6<>0 then begin
      FidoFlag25 := 0;
      for CallNum := 1 to 10 do begin
        if Slot74[CallNum].v<>0 then begin
          FidoFlag25 := 1;
        end;
      end;
      if FidoFlag25<>0 then begin
        FidoFlag25 := 0;
        ImpoFlag8Text := ShowDialogsPassword('Password');
        if (LastKey=13) and (ImpoFlag8<>0) then begin
          if StarFlag18<>0 then begin
            ProcessTermUtil3;
          end;
          FidoFlag25 := 0;
          for CallNum := 1 to 10 do begin
            if ImpoFlag8Text=UpperString(UserBuf8Buffer[CallNum]) then begin
              FidoFlag25 := 1;
            end;
          end;
        end;
        if FidoFlag25=0 then begin
          if StarFlag18<>0 then begin
            ProcessTermUtil3;
          end;
          ShowTermUtil('Password error, program Terminated');
          SetCursorPos(StarFlag12, StarFlag13);
          StarFlag29Word := 0;
          InitVideo;
          MoveCursor(1, 20);
          halt(253);
        end;
      end;
    end else begin
      if StarFlag18<>0 then begin
        ProcessTermUtil3;
      end;
    end;
    if pos('1.50', InfoArea10)<>0 then begin
      ShowTermUtil('Upgrading from 1.5');
      assign(ImpoArea5, PhonArea2+'SMARTPAD.NOT');
      rename(ImpoArea5, PhonArea2+'SMART.NOT');
      FidoNum3 := ioresult;
      FileArea6 := 'FILELIST\';
      mkdir('FILELIST');
      FidoNum3 := ioresult;
      SetuArea11 := 'PKZIP -m -3!M';
      SetuArea12 := 'PKUNZIP !M';
      CallNum := pos('TMAIL.EXE', UserArea13);
      if CallNum<>0 then begin
        delete(UserArea13, CallNum + 2, 3);
      end;
      CallNum := pos('TMAIL.EXE', UserArea14);
      if CallNum<>0 then begin
        delete(UserArea14, CallNum + 2, 3);
      end;
      CallNum := pos('TMAIL.EXE', UserArea15);
      if CallNum<>0 then begin
        delete(UserArea15, CallNum + 2, 3);
      end;
      move(mem[dseg: ofs(StarFlag23)], mem[dseg: ofs(FaxRArea3Value)], 16);
      if FaxRArea3Value>16 then begin
        FaxRArea3Value := 16;
      end;
      move(mem[dseg: ofs(StarFlag21)], mem[dseg: ofs(StarFlag22)], 16);
      if StarFlag22>16 then begin
        StarFlag22View := #16;
      end;
      WaitTicks(200);
      CloseWindow;
    end;
    if pos('/FIX ', StarArea2)<>0 then begin
      StartupWriteLineData;
    end;
    getdate(CallNum2, CallNum3, StarNum3, PhonNum4);                    { Read the system date. }
    PhonNum5 := CallNum2;
    PhonNum6 := CallNum3;
    PhonNum7 := StarNum3;
    UtilNum3 := DateToDays(PhonNum5View);
    if UtilNum>UtilNum3 then begin
      UtilNum := UtilNum3;
    end;
    if UtilNum3<>StarNum2 then begin
      EngTotal2 := 0;
    end;
    if (((UtilNum3 - 30)>StarNum2) or ((UtilNum3 + 30)<StarNum2)) and (ConfirmChoice('Possible date conflict '+
  MenuFmtReadDate+
', enter new date ?', 1, 0)<>0) then begin
      ImpoFlag8Text := LongStr(CallNum2);
      SetuNum4 := ShowTermUtil2(ImpoFlag8Text, 'Year', 6, ConfBufView);
      CallNum2 := LeadingNumber(ImpoFlag8Text);
      ImpoFlag8Text := LongStr(CallNum3);
      if SetuNum4<>27 then begin
        SetuNum4 := ShowTermUtil2(ImpoFlag8Text, 'Month', 6, ConfBufView);
      end;
      CallNum3 := LeadingNumber(ImpoFlag8Text);
      ImpoFlag8Text := LongStr(StarNum3);
      if SetuNum4<>27 then begin
        SetuNum4 := ShowTermUtil2(ImpoFlag8Text, 'Day', 6, ConfBufView);
      end;
      StarNum3 := LeadingNumber(ImpoFlag8Text);
      if SetuNum4<>27 then begin
        setdate(CallNum2, CallNum3, StarNum3);
      end;
    end;
    randomize;
    if (random(4)=2) and (GetStrUtil13(InfoArea174, 666)='') then begin
      CallNum := 1;
      while (CallNum<11) and (Slot27[CallNum].v=0) do begin
        inc(CallNum);
      end;
      if CallNum<11 then begin
        FidoBuf3View := GetStrUtil13(UserBuf5Buffer[CallNum], 666);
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
  UserFlag50 := 143;
  {$I+}writeln(output, GetStrUtil14(
'„⁄'#12'Å'#16'Ÿ°êk”'#21'Ín9„É&'#127'm&'#5#2'8='#255'L·'#16'0a%ÿ¥@Õ'#19'å'#7'ë∫º¡'#21':Qsé7’é5'#0';É'#12'HU8', 29510,
-1161915986)); {$I-}
  for CallNum := 1 to 5 do begin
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
  Slot28 := 194;
  getdir(0, ShellDirectory);
  if StarFlag27=0 then begin
    chdir(copy(UtilArea11, 1, UtilArea11Value - 10));
    FidoNum3 := ioresult;
  end else begin
    OpenWindow(1, 1, ScreenCols, ScreenRows, 7, 7, 0, 0, 7, '');
  end;
  UIFlag38 := 0;
  StarFlag24 := 0;
  setcbreak(boolean(0));
  MainFlag10 := 0;
  UtilFlag24 := 0;
  KeysFlag18 := 0;
  SetuFlag86 := 0;
  TransEdUpdate4(7);
  UserFlag50 := 7;
  PositionWindows2;
  if UserFlag5<>4 then begin
    UserArea := TrimRight(GetStrUtil13(UserArea, 56363));
    ImpoFlag8Text := UtilArea11+GetStrUtil14('SÑ'#255, 66019, -1161944496);
    CanonicalPath(ImpoFlag8Text);
    if UserArea<>ImpoFlag8Text then begin
      StartupWriteLine;
    end;
  end;
  InitRegInfo;
  if StarFlag17=7 then begin
    StarFlag2 := 1;
  end;
  StartupFindFileConfiguration;
  UpdateDistributionFile(0);
  if HostFlag26<>0 then begin
    WindowsCallDos6(1);
  end;
  if HostFlag33<>0 then begin
    WindowsUpdate2(100);
  end else begin
    if HostFlag25<>0 then begin
      WindowsUpdate2(850);
    end;
  end;
  if (HostFlag15<>0) and (HostFlag16<>0) then begin
    if WindFlag22<>0 then begin
      TransEdUpdate4(HostFlag16);
    end else begin
      TransEdUpdate4(HostFlag15);
    end;
  end;
  if (StarFlag17=7) and ((mem[seg(StarTotalPtr^): ofs(POctetAt11(StarTotal)^.v)])=70) and ((mem[seg(StarTotalPtr^): ofs(
  StarTotalPtr^)])=10) and (
(mem[seg(StarTotalPtr^): ofs(POctetAt27(StarTotal)^.v)])=47) and ((mem[seg(StarTotalPtr^): ofs(POctetAt202(
  StarTotal)^.v)])=46) then begin
    TermUtilUpdate2;
  end;
  HostFlag9 := UserFlag9;
  HostFlag10 := SetuFlag10;
  HostFlag11 := FileFlag14;
  HostFlag12 := ConfFlag30;
  HostFlag13 := HostFlag27;
  HostFlag14 := ConfFlag31;
  StarFlag26 := UserFlag10;
  MenuFlag := SetuFlag14;
  EmsiFlag7 := 0;
  DirectVideo := 0;
  HostFlag42 := 0;
  if HostFlag19=0 then begin
    DirectVideo := 1;
    HostFlag42 := 1;
  end else begin
    if HostFlag19=1 then begin
      DirectVideo := 1;
    end;
  end;
  CheckSnow := HostFlag20;
  WinPFlag := SetuFlag16;
  HostFlag := ConfFlag31;
  TranArea2 := SetuFlag73Text;
  TermEngReadBlock3;
  UtilArea12 := SetuArea10;
  DialTotal4 := 0;
  DialTotal2 := 0;
  UtilTotal := 0;
  KeysFlag23 := KeysFlag17;
  EngFlag32 := SetuFlag33;
  ExtPFlag2 := ProtFlag32;
  KeysFlag24 := Slot21[StarFlag26].v;
  for Val4 := 0 to 7 do begin
    InfoBufBuffer[Temp2] := Slot9[Temp2 + 1].v;
    InfoBuf2Buffer[Temp2] := Slot31[Temp2 + 1].v;
    InfoBuf3Buffer[Temp2] := Slot32[Temp2 + 1].v;
  end;
  KeysFlag22 := SetuFlag50;
  KeysFlag := 0;
  if EngFlag23<>0 then begin
    KeysFlag := KeysFlag or 1;
  end;
  if KeysFlag2<>0 then begin
    KeysFlag := KeysFlag or 2;
  end;
  DialFlag6 := byte(HostFlag18<>0);
  if HostFlag18=2 then begin
    HostNum := 4;
  end else begin
    HostNum := 1;
  end;
  EngFlag6 := HostFlag17;
  StarFlag3 := SetuFlag54;
  InfoFlag3 := SetuFlag56;
  XferFlag8 := SetuFlag56;
  LastKey := 0;
  StartClock(1);                                                        { Mark the start of the interval. }
  StarBufView := 'AVT1, Terminate, (C) 1992-94 by Strathrory';
  KeysFlag20 := 0;
  StarFlag25 := GetWinPick7;
  SetWinPick3(0);
  ImpoFlag8Text := GetCountry6(InfoNum7);
  NodeArea := DialFlag12View;
  MenuArea := ZoneFlagView;
  StrUArea := InfoFlag30View;
  StrUFlagView := UIFlag31View;
  WinPFlag17 := HostFlag31;
  EngFlag29 := SetuFlag46;
  EngFlag30 := SetuFlag47;
  EngFlag31 := SetuFlag48;
  KeysFlag11 := SetuFlag22;
  KeysFlag12 := SetuFlag24;
  EngArea2 := '^'+LongStr(TranFlag7);
  EngArea3 := '^'+LongStr(TranFlag6);
  EmsiFlag7 := 0;
  EmsiFlag8 := 0;
  SetuFlag3 := byte((ExtendedKeyboard<>0) and (SetuFlag36<>0));
  UartFlag7 := 3;
  EngTotal := 0;
  UIAddr := @RunTermEng8;
  if StarFlag17=3 then begin
    SetuFlag58 := 0;
    SetuFlag59 := 0;
  end;
  assign(UserBufView, ExpandEnv(GetStrUtil13(UserArea4, 83312654)));
  UserTotal := GetStartup2(UserArea5);
  if SetuNum>0 then begin
    DialogsReadBlockFile;
  end;
  RunTermEng3('Start');
end;
{$F+}
{ Allow for the width of the current screen. }
procedure StartupSetWindowError;
var
  Buf214: array[1..2] of byte;
  Val29: byte absolute Buf214;
  Buf197: array[1..2] of byte;
  Val30: byte absolute Buf197;
begin
  StrUtilCopyData2(Slot100, Val29, Val30);
  ExitAddress := StarTotal4;
  if Slot100<>0 then begin
    VersionAssignFileError;
    SetWindow(1, 1, ScreenCols, ScreenRows);
    UserFlag50 := 7;
    PositionWindows2;
    {$I+}writeln(output, 'A runtime error occured, check ERRORS.LOG for details'); {$I-}
    SetCursorPos(StarFlag12, StarFlag13);
    if FidoNum3=0 then begin
      close(PhonStream);
    end;
    FidoNum3 := ioresult;
    Slot100 := 0;
  end;
end;
{ Locate the text in the string. }
procedure StartupAssignFileDevice2;
begin
  if pos('/C:', StarArea2)<>0 then begin
    CallNum := pos('/C:', StarArea2) + 3;
    SetuNum4 := 0;
    while ((StarArea2Buffer[CallNum + SetuNum4])<>32) and ((CallNum + SetuNum4)<StarArea2Value) do begin
      inc(SetuNum4);
    end;
    ImpoFlag8Text := copy(StarArea2, CallNum, SetuNum4);
    if (pos(':', ImpoFlag8Text)<>0) or (pos('\', ImpoFlag8Text)<>0) then begin
      UtilArea10 := ExpandEnv(ImpoFlag8Text);
    end else begin
      UtilArea10 := ProgFlagView+ExpandEnv(ImpoFlag8Text);
    end;
  end else begin
    UtilArea10 := UtilArea11+'CFG';
  end;
  if UserFlag5<>4 then begin
    ImpoFlag8Text := ExpandEnv(TrimRight(GetStrUtil13(PadRight(UserArea3, 69), 3421)));
    if ImpoFlag8<>0 then begin
      UtilArea10 := ImpoFlag8Text;
    end;
  end;
  assign(StarArea, UtilArea10);
  if pos('/MODE:', StarArea2)<>0 then begin
    WindFlag13 := word(LeadingNumber(copy(StarArea2, pos('/MODE:', StarArea2) + 6, 1)));
    SetWindows2(WindFlag13);
    {$I+}writeln(output, 'Assuming videomode'); {$I-}
  end else begin
    SetWindows2(65535);
  end;
  if pos('/F ', StarArea2)<>0 then begin
    StarFlag27 := 1;
  end else begin
    StarFlag27 := 0;
  end;
  HostFlag8 := byte(pos('/LOGIN ', StarArea2)<>0);
  if pos('/CONFIG ', StarArea2)<>0 then begin
    PortFlag := 1;
  end;
  if pos('/SKIP ', StarArea2)=0 then begin
    CpuProbeCallDos3;
    StarFlag28 := IsPS2;
  end else begin
    ConfFlag4 := 1;
    StarFlag28 := 0;
  end;
  if pos('/SCRLEN:', StarArea2)<>0 then begin
    WindFlag27 := word(LeadingNumber(copy(StarArea2, pos('/SCRLEN:', StarArea2) + 8, 3)));
    StarFlag15 := WindFlag27;
    WindowsCallDos;
  end;
  if pos('/SCRCOL:', StarArea2)<>0 then begin
    WindFlag28 := word(LeadingNumber(copy(StarArea2, pos('/SCRCOL:', StarArea2) + 8, 3)));
    StarFlag16 := WindFlag28;
    WindowsCallDos;
  end;
  if pos('/TASK:', StarArea2)<>0 then begin
    TaskFlag := word(LeadingNumber(copy(StarArea2, pos('/TASK:', StarArea2) + 6, 1)));
    if TaskFlagView>7 then begin
      TaskFlag := 0;
    end;
    if TaskFlagView>=0 then begin
      {$I+}writeln(output, 'Forcing: '+GetTaskEnv(TaskFlagView)); {$I-}
    end;
  end else begin
    if pos('/SKIP ', StarArea2)=0 then begin
      TaskEnvCallDos;
    end;
  end;
  if pos('/DEVICE:', StarArea2)<>0 then begin
    StarFlag8 := word(LeadingNumber(copy(StarArea2, pos('/DEVICE:', StarArea2) + 8, 2)));
    if StarFlag8>10 then begin
      StarFlag8 := 255;
    end else begin
      {$I+}writeln(output, 'Forcing: Device ', StarFlag8); {$I-}
    end;
  end;
  if pos('/PORT:', StarArea2)<>0 then begin
    StarFlag9 := word(LeadingNumber(copy(StarArea2, pos('/PORT:', StarArea2) + 6, 1)));
    if (StarFlag9<1) or (StarFlag9>8) then begin
      StarFlag9 := 255;
    end else begin
      {$I+}writeln(output, 'Forcing: COM', StarFlag9); {$I-}
    end;
  end;
  if pos('/BAUD:', StarArea2)<>0 then begin
    StarTotal3 := LeadingNumber(WordAt(copy(StarArea2, pos('/BAUD:', StarArea2) + 6, 255), 1));
  end;
  if pos('/V', StarArea2)<>0 then begin
    KeysNum := 303;
  end;
end;
{ Mark the start of the interval. }
procedure StartupReadBlockFax;
begin
  UtilArea := GetStrUtil14('p„¬'#7#19, 32084, -1161941591);
  RunVersion;
  if (pos('/CONVERT ', StarArea2)<>0) or (pos('/PRINT ', StarArea2)<>0) then begin
    StarFlag := 1;
  end;
  if StarFlag10<>0 then begin
    ClearWindow;
    if pos('/FAX', StarArea2)<>0 then begin
      {$I+}writeln(output, 'Fax command line switches:'#10); {$I-}
      {$I+}writeln(output, '/FAX Start in fax menu'); {$I-}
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
      if pos('/EXAMPLES', StarArea2)<>0 then begin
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
  if pos('/UPG ', StarArea2)<>0 then begin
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
  if StarFlag19<>0 then begin
    DialogsAssignFile2(0);
  end;
  if StarFlag27<>0 then begin
    StartupReadKeyError(0);
    DialogsCallDos;
    UserFlag50 := StarFlag14;
    PositionWindows2;
    FileMgrClearBuffer(1);
    DialogsCallDos3;
    if SetuFlag37<>0 then begin
      TermUtilAssignFile3(0);
    end;
    if StarFlag19<>0 then begin
      DialogsAssignFile4;
    end;
    CloseWindow;
    if ScreenRows=StarFlag15 then begin
      SetCursorPos(StarFlag12, StarFlag13);
    end else begin
      RunWindows3;
    end;
    SetWinPick3(StarFlag25);
    StartupSetWindowError;
    if StarFlag11>=ScreenRows then begin
      StarFlag11 := ScreenRows - 1;
    end;
    WriteAt(1, StarFlag11, RepeatChar(32, ScreenCols));
    MoveCursor(WindFlag15, StarFlag11);
    if StarFlag4<>0 then begin
      TermUtilReadDate2;
    end;
    meml[64: 240] := 0;
    halt;
  end else begin
    if HostFlag26<>0 then begin
      WindowsCallDos6(1);
    end;
    if (((SetuFlag39<>0) and (StarFlag17=7)) or (StarFlag17=3)) and (StarFlag=0) then begin
      TransEdUpdate2;
    end;
    randomize;
    StarNum4 := RunStrUtil(2);
    if StarNum4<>0 then begin
      StarNum4 := RunStrUtil(600);
    end;
    UtilFlag26 := random(4);
    SetTermUtil11;
    StartClock(6);                                                      { Mark the start of the interval. }
    if PortFlag=0 then begin
      if (SetuFlag59<>0) and (StarFlag8=255) then begin
        ShowConfigDevice(CentreCol - 12, ImpoFlag);
      end;
      if StarFlag8=255 then begin
        XferFlag22 := ImpoFlag;
      end else begin
        XferFlag22 := StarFlag8;
      end;
      PhonArea4 := PhonBufBuffer[XferFlag22];
      SetTermEng9(XferFlag22);
      if StarFlag9<>255 then begin
        ConfFlag36 := StarFlag9;
      end;
      if StarTotal3<>(-1) then begin
        ConfTotal5 := StarTotal3;
        DispatchConfig(Slot68[XferFlag22].v, ConfTotal5Value);
        {$I+}writeln(output, 'Forcing: Baud ', ConfTotal5); {$I-}
      end;
      ReportTermEngAddress(1);
      TermEngClearBuffer;
      XferFlag21 := SetuFlag70;
    end;
    ConfigAllocBufferMemory;
    if MainFlag8<>0 then begin
      DialogsReadBlock2;
    end;
    fillchar(FileFlag, 1477, 0);
    assign(StarBuf2View, ProgFlagView+'TERMINAT.TBK');
    if SetuFlag43<>0 then begin
      reset(StarBuf2View, 1477);
      if ioresult=0 then begin
        read(StarBuf2View2, FileFlag);
        close(StarBuf2View);
        if ioresult<>0 then begin
          fillchar(FileFlag, 1477, 0);
        end;
      end;
    end;
    TermEmulAllocBuffer2;
    SoundQSetVector2(1);
    DialogsCallDos;
    if (not (CpuPPosnValue in [0..5])) or (pos('/YESCARD ', StarArea2)<>0) then begin
      if pos('/NOCARD ', StarArea2)<>0 then begin
        {$I+}writeln(output, 'Sound cards check disabled'); {$I-}
      end else begin
        SetSoundQ4;
        RunCpuProbe8;
      end;
    end;
    if ((StarFlag17=7) or (StarFlag5=1)) and (pos('/HOST', StarArea2)=0) and (KeyReady=0) then begin
      ReportTermUtil(1);
      ImpoFlag8Text := 'TERMINAT.LGO';
      if TermUtilFindFile(ImpoFlag8Text)<>0 then begin
        ImpoFlag8Text := UtilFlag13View+ImpoFlag8Text;
      end else begin
        ImpoFlag8Text := ProgFlagView+ImpoFlag8Text;
      end;
      findfirst(ImpoFlag8Text, 32, SearchRec(ConfBuf9View));            { Start the directory search. }
      if DosStatus=0 then begin
        FidoFlag25 := 0;
        UserFlag50 := SetuFlag9;
        PositionWindows2;
        assign(ImpoArea5, ImpoFlag8Text);
        reset(ImpoArea5, 1);
        if ioresult=0 then begin
          repeat
            {$I+}blockread(ImpoArea5, PhonFlag33, 4096, SetuNum4); {$I-}
            for CallNum := 1 to SetuNum4 do begin
              if (GetTermEmul=0) and (RegIFlag5Buffer[CallNum]=1) then begin
                FidoFlag25 := 1;
              end else begin
                PositionTermEng4(RegIFlag5Buffer[CallNum]);
              end;
            end;
          until (SetuNum4<>4096) or (SetuNum4=0);
          close(ImpoArea5);
          FidoNum3 := ioresult;
          if (FidoFlag25<>0) and (KeyReady=0) then begin
            WriteColourAt(1, ScreenRows, TranFlag6, PadRight(CentreText('Press any key to start Terminate', ScreenCols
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
    ReportTermUtil(StarFlag26);
    TermUtilAssignFile4(InfoBuf9Buffer[StarFlag26]);
  end;
  LastKey := 0;
  if PortFlag<>0 then begin
    ShowSetupGen2;
    LastKey := 65535;
  end else begin
    if StarFlag=0 then begin
      SetDialogs4;
      PositionTermUtil5;
      RunTermEng6(DialFlag17, DialFlag18);
      WinPFlag7 := SetuFlag28;
      if SetuFlag28<>0 then begin
        SetMousePos(ScreenCols, ScreenRows);
        RunMouseDrv15;
      end;
      RunWindows3;
      KeysFlag13 := 1;
      if HostFlag8=0 then begin
        ReportDialogsCarrier3(ModeFlag4, ModeFlag8);
      end;
      KeysFlag13 := 0;
    end;
  end;
  StartupReadKeyError(1);
  findfirst(ExpandEnv(SetuArea5+SetuArea6), 32, SearchRec(ConfBuf9View));
  if DosStatus=0 then begin
    StarTotal2 := DialTotal5;
  end;
end;
{ Run startup. }
procedure RunStartup3;
var Buf215: array[1..190] of byte; Buf216: array[0..1] of record v: byte; f: array[1..2] of byte end absolute Buf215;
  Val31: byte; Buf217: array[0..1] of record v: byte; f: array[1..2] of byte end absolute Val31; Val32: byte;
  Buf218: array[0..1] of record v: byte; f: array[1..2] of byte end absolute Val32; Total14: longint absolute Val32;
  Temp9: TByteArray192 absolute Val32; Buf219: array[1..190] of byte; Buf220: array[0..1] of record v: byte; f:
  array[1..2] of
byte end absolute Buf219; Val33: byte; Buf221: array[0..1] of record v: byte; f: array[1..2] of byte end absolute Val33;
 Val34: byte; Buf222: array[0..1] of record v: byte; f: array[1..2] of byte end absolute Val34; Temp10: TByteArray192
absolute Val34;
{$F-}
  { Run startup. }
  procedure RunStartup2(Temp11: TByteArray192);
  begin
    WaitMillis(10);
    WaitRetrace;
    asm
      mov bx,0
      mov cx,$40
      mov ax,ss
      mov es,ax
      lea dx,TDataFields(Temp11).v
      mov ax,$1012
      int $10
    end;
  end;
{$F+}
{$F-}
  { Scan startup. }
  procedure ScanStartup;
  begin
    Temp10 := Temp9;
    FidoFlag25 := 0;
    while FidoFlag25=0 do begin
      FidoFlag25 := 1;
      for CallNum := 0 to 63 do begin
        if Buf222[CallNum].v>1 then begin
          dec(Buf222[CallNum].v, 2);
          FidoFlag25 := 0;
        end;
        if Buf221[CallNum].v>1 then begin
          dec(Buf221[CallNum].v, 2);
          FidoFlag25 := 0;
        end;
        if Buf220[CallNum].v>1 then begin
          dec(Buf220[CallNum].v, 2);
          FidoFlag25 := 0;
        end;
      end;
      RunStartup2(Temp10);
      WaitMillis(1);
    end;
  end;
{$F+}
{$F-}
  { Return the work area to the heap. }
  procedure StartupFreeBufferPhonebook;
  begin
    FidoFlag25 := 0;
    while FidoFlag25=0 do begin
      FidoFlag25 := 1;
      for CallNum := 0 to 63 do begin
        if Buf222[CallNum].v<Buf218[CallNum].v then begin
          inc(Buf222[CallNum].v);
          FidoFlag25 := 0;
        end;
        if Buf221[CallNum].v<Buf217[CallNum].v then begin
          inc(Buf221[CallNum].v);
          FidoFlag25 := 0;
        end;
        if Buf220[CallNum].v<Buf216[CallNum].v then begin
          inc(Buf220[CallNum].v);
          FidoFlag25 := 0;
        end;
      end;
      RunStartup2(Temp10);
      WaitMillis(1);
    end;
  end;
{$F+}
begin
  if StarFlag4<>0 then begin
    TermUtilReadDate2;
  end;
  meml[64: 240] := 0;
  if SetuFlag37<>0 then begin
    TermUtilAssignFile3(0);
  end;
  if StarFlag19<>0 then begin
    DialogsAssignFile4;
  end;
  if KeysFlag21<>0 then begin
    ShowTermUIScreen(0);
  end;
  ShowTermUtil('Shutting down');
  if (WindFlag13>=3) and (HostFlag22<>0) and (TaskFlag=0) then begin
    asm
      mov ax,ss
      mov es,ax
      lea dx,Total14
      mov cx,$40
      xor bx,bx
      mov ax,$1017
      int $10
    end;
    ScanStartup;
  end;
  if MainFlag8<>0 then begin
    DialogsWriteBlock;
  end;
  freemem(UITotalPtr, MainFlag6Word);                                   { Return the work area to the heap. }
  freemem(DialAddr, MainFlag6Word);
  if SetuFlag43<>0 then begin
    rewrite(StarBuf2View, 1477);
    if ioresult=0 then begin
      write(StarBuf2View2, FileFlag);
      close(StarBuf2View);
    end;
  end;
  if ModeFlag5<>0 then begin
    UpperTermEngDial(ModeFlag5Text, 0);
  end;
  RunTermEng7;
  RunTermEng3('End');
  if UtilFlag10<>0 then begin
    close(EngStream);
  end;
  FidoNum3 := ioresult;
  if UtilFlag24<>0 then begin
    writeln(UtilStream, #13#10+RepeatChar(CallFlag3, 79)+#13#10);
    FidoNum3 := ioresult;
    close(UtilStream);
    FidoNum3 := ioresult;
  end;
  SoundQSetVector2(0);
  RunSoundQ6;
  CloseWindows2;
  DialogsCallDos3;
  if StarFlag17=7 then begin
    freemem(StarTotalPtr, 3905);                                        { Return the work area to the heap. }
  end;
  RunMouseDrv16;
  UserFlag50 := StarFlag14;
  PositionWindows2;
  if StarFlag20<>0 then begin
    WindFlag24 := 0;
    ColourRect(1, 1, ScreenCols, 9, 7);
    DrawLogo(1);
    if WindFlag13=0 then begin
      ColourRect(1, 1, ScreenCols, ScreenRows, 7);
    end;
    DrawWindows(1, 9, ScreenCols, 20, 112, 6, 1);
    SetWindow(2, 10, ScreenCols - 2, 19);
    UserFlag50 := 112;
    ImpoFlag8 := 0;
    if StarFlag5=1 then begin
      ImpoFlag8Text := GetStrUtil14('"ü~‘*', 15976, -1161944972);
    end else begin
      if StarFlag5=2 then begin
        ImpoFlag8Text := GetStrUtil14(#8'wx'#16'°', 82110, -1161944792);
      end;
    end;
    if StarFlag17=7 then begin
      ImpoFlag8Text := GetStrUtil14('óD'#24'≤õ™íÛ≥¡/Ÿ~', 86422, -1161939751);
    end;
    {$I+}writeln(output, GetStrUtil14(#11'ÒÃZ»¢/D'#20'w•G', 27716, -1161940741)+ImpoFlag8Text+GetStrUtil14(
  'e^fØx'#30'a'#5,
27960, -1161937444)+UtilArea); {$I-}
    if (StarFlag17=7) or (StarFlag5 in [1..2]) then begin
      {$I+}writeln(output, GetStrUtil14(
#23'C)9÷ﬁt'#14'`'#29'òÒö∞fíx'#30'™5ìc∫áó∫'#27'u'#5'∆Ï˝¬—†'#3'«yyxÔ∂#8ø#ê-≠œ›¢Qì'#20'4a', 7092, -1161919080)); {$I-}
    end;
    {$I+}writeln(output, GetStrUtil14('ÈP'#0'7˚a‡çx.^˝öJ;§'#18'«X6”¸£ÅË∂V‡úÆ/', 86762, -1161923785)); {$I-}
    {$I+}writeln(output, GetStrUtil14('£¨,lD'#2'‡´iy©˝@!'#14'K¶ë>@¢ú’'#13#2'Ö◊¨v98›˝* /*≠˙BçëE˘◊5¡''', 99216,
-1161912033)); {$I-}
    {$I+}writeln(output, GetStrUtil14('…‹£p ¢(°ó'#13'WU·äıÊUY'#21'6=ïææ'#27'•'#1'#JIh'#9#5'¢E', 53006, -1161935254));
  {$I-}
  end;
  if RegIFlag<>0 then begin
    UserFlag50 := 240;
    {$I+}writeln(output, GetStrUtil14('íÏı'#25'ø¯ù)]O"'#16'æöØ¶'#26'yÄ[Ängﬁ'#28'©Ù∆'#12'TÈ O¸`·˝É&‹ËFï'#1, 61610,
-1161930895)); {$I-}
    UserFlag50 := 112;
  end;
  if FidoFlag27<>0 then begin
    randomize;
    if SetuFlag38<>0 then begin
      {$I+}writeln(output, '˛ Encrypting/Writing phonebook, (Method '+LongStr(RunStrUtil(16) + 1)+')'); {$I-}
    end else begin
      {$I+}writeln(output, '˛ Writing phonebook'); {$I-}
    end;
    PhoneIOWriteBlockPhonebook(0);
  end;
  if StarFlag7<>0 then begin
    UserFlag50 := 240;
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
    if (UIFlag5Word<>0) and (SetuFlag41<>0) then begin
      if StarFlag20<>0 then begin
        {$I+}writeln(output, '˛ Flushing Disk Cache'); {$I-}
      end;
      CpuProbeCallDos2;
    end;
    if (StarFlag20<>0) and (HostFlag7<>0) then begin
      UserFlag50 := 240;
      case HostFlag7 of
        249: begin
          {$I+}writeln(output, '˛ Semaphore exit '+SetuArea6+' changed'); {$I-}
        end;
        250: begin
          {$I+}writeln(output, '˛ Due to inactivity, Terminate was terminated after '+LongStr(UINum5 div 60)+
' minute(s) '+LongStr(UINum5 mod 60)+' seconds'); {$I-}
        end;
        251: begin
          {$I+}writeln(output, '˛ Out of diskspace'); {$I-}
        end;
      end;
      UserFlag50 := 112;
      {$I+}writeln(output, '˛ Errorlevel ', HostFlag7); {$I-}
    end;
    if (StarFlag17<>7) and (StarFlag5=0) and (StarFlag20<>0) then begin
      if (UtilNum + 21)<UtilNum3 then begin
        UserFlag50 := 240;
        {$I+}writeln(output, '˛ '+GetStrUtil14(#127#23'*…·'#13'áÈFür¿'#255#21'ƒŒ– z72'#20'¥YæC'#8'÷', 84449, -1161921998)+
LongStr(UtilNum3 - UtilNum)+GetStrUtil14(#12'¿„%D‰', 10046, -1161937941)); {$I-}
        UserFlag50 := 112;
        {$I+}writeln(output, '˛ '+GetStrUtil14(
'oY√'#20'VüÔƒ Œ≥G'#17'{nó'#1'˛ng '#13't<2m'#4#19'·ÿ zAØûÌ’Ø˝>‰V2Ib"$Œ÷‹ië„„É÷gâŸ'#14'ÿ', 63165, -1161914838)); {$I-}
        {$I+}writeln(output, '˛ '+GetStrUtil14(
#0'E{º∏Ke¸†°]I∆˚_!r'#28'ıÒùFmy'#21'÷;_y<˛¿j'#31'”6Yª'#18'Ë«≈'#9'¶]@wﬂCáÖœ•', 41975, -1161907003)); {$I-}
        if (ChangeDirectory(ProgFlagView+GetStrUtil14('J˜¸ÿæ¸'#28'''', 75549, -1161938729)))<>0 then begin
          UserFlag50 := StarFlag14;
          DrawWindows(ScreenCols - 13, 1, ScreenCols, 24, 7, 1, 1);
          findfirst('*.REG', 32, SearchRec(ConfBuf9View));              { Start the directory search. }
          CallNum := 2;
          while (DosStatus=0) and (CallNum<24) do begin
            if FidoFlag28Text='README.REG' then begin
              UserFlag50 := 143;
            end else begin
              UserFlag50 := 15;
            end;
            WriteAt(ScreenCols - 12, CallNumValue, FidoFlag28Text);
            findnext(SearchRec(ConfBuf9View));
            inc(CallNum);
          end;
        end else begin
          UserFlag50 := 143;
          {$I+}writeln(output, '˛ '+GetStrUtil14('4qËHí'#0'zM<C≥'#25#27'hﬂËTk¡ñ5é&ç≥m('#7'Z.'#1'''Œ—'#30'+eIŸ?'#2'´:',
42610, -1161905416)); {$I-}
        end;
      end else begin
        {$I+}writeln(output, GetStrUtil13('wÀ'#10'Af©Æöﬁtq', 888)+LongStr((UtilNum + 21) - UtilNum3)+GetStrUtil13(
#30'©Ê'#0'Ê(H·'#5'ßá¸0'#18'E∆S¿e'#4#6#0#23'∆Ωq€'#30'PuSÄìÒ9'#29'\', 789)); {$I-}
      end;
    end;
  end;
  UserFlag50 := StarFlag14;
  if (WindFlag13>=3) and (HostFlag22<>0) and (TaskFlag=0) then begin
    RunWindows4;
    StartupFreeBufferPhonebook;
  end;
  if ScreenRows=StarFlag15 then begin
    SetCursorPos(StarFlag12, StarFlag13);
  end else begin
    RunWindows3;
  end;
  SetWinPick3(StarFlag25);
  StartupSetWindowError;
  SetWindow(1, 1, ScreenCols, ScreenRows);
  MoveCursor(1, ScreenRows - 2);
end;
begin
  StarTotal4 := ExitAddress;
  Slot5 := @StartupSetWindowError;
end.
