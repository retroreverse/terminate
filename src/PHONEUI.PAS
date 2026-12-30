{ Phonebook front end. }
{$G+,A+}
unit PhoneUI;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, ModemEd, Dialogs, TermScr, PbServ, SetupGen, DosUti29, AsynPro8, DosUti31,
  Startup, PbFiles, TermKeys, InfoText, ErroAddr, DosUti20, ConnStar, TermEmul, CpuProbe, ClosRes9, ClosRe10, AnceOf,
  DosUti26, ColoSele, DosUti28, WritRese, AsynProf, SoundQ, DosUti27, TimeSlic, MousAsse, StriMess, StriHelp, OpCrt,
  BorlOver;
type
  TItems = array[0..1159] of TStr55;
  TItems2 = array[0..64999] of Byte;
  TItems3 = array[0..32499] of Word;
  TItems4 = array[0..16249] of TStr3;
  TItem = record v: Byte; x: array[1..220] of Byte end;
  TItems5 = array[0..293] of TItem;
  TItems6 = array[0..293] of TStr220;
  PByte = ^Byte;
  TFields = record x: array[1..11] of Byte; v: Byte end;
  PFields = ^TFields;
  TFields2 = record x: array[1..27] of Byte; v: Byte end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..20] of Byte; v: Byte end;
  PFields3 = ^TFields3;
  TItem2 = record v: Byte; x: array[1..38] of Byte end;
  TItems7 = array[0..1665] of TItem2;
  TItem3 = record v: Word; x: array[1..2] of Byte end;
  TItems8 = array[0..16249] of TItem3;
  TItem4 = record v: Byte; x: array[1..3] of Byte end;
  TItems9 = array[0..16249] of TItem4;
  TItem5 = record v: Byte; x: array[1..55] of Byte end;
  TItems10 = array[0..1159] of TItem5;
  TItems11 = array[0..1665] of TStr38;
  TItem6 = record v: Byte; x: array[1..2] of Byte end;
  TItems12 = array[0..21665] of TItem6;
  TFields4 = record x: array[1..1] of Byte; v: TItems12 end;
  TFields5 = record x: array[1..2] of Byte; v: TItems12 end;
  TFields6 = record x: array[1..1] of Byte; v: Longint end;
  TFields7 = record x: array[1..79] of Byte; v: Byte end;
  TFields8 = record x: array[1..79] of Byte; v: String end;
var
  OpCrArea16Word: Word absolute OpCrArea16;
  OpCrArea14Word: Word absolute OpCrArea14;
  CostArea11Value: Byte absolute CostArea11;
  CostArea14Value: Byte absolute CostArea14;
  DownArea7Text: String absolute DownArea7;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  DownArea6Value: Byte absolute DownArea6;
  PhonArea18Text: String absolute PhonArea18;
  PhonArea15Word: Word absolute PhonArea15;
  SetuArea10Count: Longint absolute SetuArea10;
  SetuArea10Ptr: Pointer absolute SetuArea10;
  MainArea8Word: Word absolute MainArea8;
  BaudRatesCount: Longint absolute BaudRates;
  BaudRatesPtr: Pointer absolute BaudRates;
  PhonAreaCount: Longint absolute PhonArea;
  PhonAreaPtr: Pointer absolute PhonArea;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  LogCArea2Text: String absolute LogCArea2;
  TimeArea14View: TByteArray12 absolute TimeArea14;
  PhonArea38View: TFileB absolute PhonArea38;
  KeysArea26Value: Byte absolute KeysArea26;
  WritArea38Index: Integer absolute WritArea38;
  WritArea128View: TByteArray6 absolute WritArea128;
  WritArea114Ptr: Pointer absolute WritArea114;
  ConfigCharsView: TSet32 absolute ConfigChars;
  MainArea6Value: Byte absolute MainArea6;
  PhonArea17Value: Byte absolute PhonArea17;
  HostArea7Value: Byte absolute HostArea7;
  InfoArea5View: TStr12 absolute InfoArea5;
  KeysArea9View: TStr8 absolute KeysArea9;
  DialArea3Flag: Boolean absolute DialArea3;
  TimeArea2Value: Byte absolute TimeArea2;
  AvtPrefixView: TStr80 absolute AvtPrefix;
  DialArea25Text: String absolute DialArea25;
  WritArea103Text: String absolute WritArea103;
  PbSeArea54Text: String absolute PbSeArea54;
  StriArea3View: TStr1 absolute StriArea3;
  ScrArea33Text: String absolute ScrArea33;
  StriArea4Value: Byte absolute StriArea4;
  WritArea65View: TStr4 absolute WritArea65;
  OpCrArea6Flag: Boolean absolute OpCrArea6;
  UartDefaultsValue: Byte absolute UartDefaults;
  DosUArea34Ptr: Pointer absolute DosUArea34;
  ErrorAddrl: Longint absolute ErrorAddr;
  ExitAddress: Longint absolute ExitProc;                         { Previous termination routine }
  PhonArea39Value: Byte absolute PhonArea39;
  FileArea48Flag: Boolean absolute FileArea48;
  ScrArea18Value: Byte absolute ScrArea18;
  ScrArea18View: Shortint absolute ScrArea18;
  PhonArea18View: TStr79 absolute PhonArea18;
  DownArea51Value: Byte absolute DownArea51;
  WritArea38Value: Byte absolute WritArea38;
  InfoArea5Value: Byte absolute InfoArea5;
  PhonArea30Value: Byte absolute PhonArea30;
  PhonArea31Value: Byte absolute PhonArea31;
  SessArea3Value: Byte absolute SessArea3;
  EmulArea71Ptr: Pointer absolute EmulArea71;
  DiskAreaValue: Byte absolute DiskArea;
  StriAreaValue: Byte absolute StriArea;
  WritArea122View2: TFile absolute WritArea122;
  PbSeArea21Value: Byte absolute PbSeArea21;
  WritArea47Value: Byte absolute WritArea47;
  ModeArea8Value: Byte absolute ModeArea8;
  PhonArea29View: TFile absolute PhonArea29;
  PhonArea29View2: TFileB absolute PhonArea29;
  CpuPAreaValue: Byte absolute CpuPArea;
  KeysArea30Text: String absolute KeysArea30;
  SetuArea110Value: Byte absolute SetuArea110;
  ModeArea57Value: Byte absolute ModeArea57;
  PhonArea4Count: Longint absolute PhonArea4;
  PhonArea4Ptr: Pointer absolute PhonArea4;
  PhonArea3Count: Longint absolute PhonArea3;
  PhonArea3View: PAnceOfObject absolute PhonArea3;
  StarAreaValue: Byte absolute StarArea;
  ScrArea7Word: Word absolute ScrArea7;
  ClosArea143Text: String absolute ClosArea143;
  ModeArea46View: TItems absolute ModeArea46;
  DownArea7View: TItems2 absolute DownArea7;
  PortAddressesView: TItems3 absolute PortAddresses;
  MonthAbbrevView: TItems4 absolute MonthAbbrev;
  CostArea49View2: TItems5 absolute CostArea49;
  CostArea49View: TItems6 absolute CostArea49;
  CostArea46View2: TItems5 absolute CostArea46;
  CostArea46View: TItems6 absolute CostArea46;
  DownArea48View: TItems7 absolute DownArea48;
  HostArea26View: TItems8 absolute HostArea26;
  PortIrqsView: TItems2 absolute PortIrqs;
  HostArea28View: TItems9 absolute HostArea28;
  PortControlsView: TItems2 absolute PortControls;
  PbSeArea21View2: TItems9 absolute PbSeArea21;
  PhonArea39View2: TItems2 absolute PhonArea39;
  PhonArea18View2: TItems2 absolute PhonArea18;
  PhonArea17View: TItems2 absolute PhonArea17;
  LogCArea2View: TItems2 absolute LogCArea2;
  WritArea120View: TItems2 absolute WritArea120;
  EntrArea15View: TItems absolute EntrArea15;
  CfgArea5View2: TItems10 absolute CfgArea5;
  StarArea15View: TItems2 absolute StarArea15;
  DownArea47View: TItems11 absolute DownArea47;
var
  Temp: TItems3 absolute $40: $FFFE;
  Num: Word absolute $40: $10;
procedure PhoneUIUpdateConnect;
function GetPhoneUI(Arg: String): Longint;
procedure UpdatePhoneUI;
procedure ExitError;
function PhoneUISetReset: Byte;
procedure PhoneUIUpdatePhoneUI;
procedure WritePhoneUI;
procedure PhoneUIWriteError;
procedure WriteBaud;
procedure ClearStart;
procedure PhoneUIUpdatePhoneUI4;
procedure PhoneUIUpdatePhoneUI5;
procedure LinkPhoneUI;
implementation
{$F-} procedure WriteData; forward;
{$F-} procedure FindError; forward;
{$F-} procedure ChangePhoneUI; forward;

{$F+}
procedure PhoneUIUpdateConnect;
var
  Dispatch19: TStr79;
  Num2: Word;
  Dispatch20: Word;
  Dispatch21: Longint;
  Dispatch22: Longint;
  Idx: Integer absolute Num2;
begin
  Num2 := OpCrArea16Word;
  Dispatch20 := OpCrArea14Word;
  Dispatch21 := MemAvail;                                             { Check available heap space. }
  Dispatch22 := MaxAvail;
  WriteMemory(1, 1, 80, 25, CostArea20, CostArea21, 3, 0, HostArea15, ' Runtime information ');
  ColoSeleUpdateColoSele22;
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele14(0, 10, #195+ClearStriMess(196, 78)+#180);
  ColoSeleUpdateColoSele14(0, 14, #195+ClearStriMess(196, 78)+#180);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Free memory     '+StriMessGetStriMess2(Dispatch21));
  ColoSeleUpdateColoSele10(18, 1, 26, 1, CostArea22);
  ColoSeleUpdateColoSele14(32, 1, 'Largest block   '+StriMessGetStriMess2(Dispatch22));
  ColoSeleUpdateColoSele10(48, 1, 56, 1, CostArea22);
  ColoSeleUpdateColoSele14(58, 1, 'Directvideo '+StriMessGetStriMess28(ColoArea36));
  ColoSeleUpdateColoSele14(2, 2, 'Overlay');
  ColoSeleUpdateColoSele14(2, 3, 'Costs      '+StriMessClearStriMess(WritArea112, 5)+StriMessClearStriMess(
  StriMessGetStriMess12(StriMessGetStriMess43(ConnArea3), [32]), 14)+
'Start costs     '+StriMessClearStriMess(StriMessGetStriMess12(StriMessGetStriMess43(ConnArea5), [32]), 9)+
  ' Used today  '+StriMessGetStriMess12(StriMessGetStriMess43(WritArea114),
[32]));
  ColoSeleUpdateColoSele10(18, 3, 26, 3, CostArea22);
  ColoSeleUpdateColoSele10(48, 3, 56, 3, CostArea22);
  ColoSeleUpdateColoSele10(70, 3, 77, 3, CostArea22);
  CostArea99 := CostArea22;
  if DiskArea5 <> 0 then
  begin
    ColoSeleUpdateColoSele14(18, 2, 'In EMS');
  end
  else if DiskArea4 <> 0 then
  begin
    ColoSeleUpdateColoSele14(18, 2, 'In XMS');
  end
  else
  begin
    ColoSeleUpdateColoSele14(18, 2, 'On disk');
  end;
  CostArea99 := CostArea21;
  Dispatch21 := GetBorlOver;
  ColoSeleUpdateColoSele14(32, 2, 'Ovr Size        '+StriMessGetStriMess2(Dispatch21 div 1024)+'k');
  if Dispatch21>DiskArea6 then
  begin
    ColoSeleUpdateColoSele14(58, 2, '(Increased '+StriMessGetStriMess2((Dispatch21 - DiskArea6) div 1024)+'k)');
  end;
  ColoSeleUpdateColoSele10(48, 2, 57, 2, CostArea22);
  ColoSeleUpdateColoSele14(2, 4, 'Configuration   ');
  if (CostArea11Value <> 4) and (CostArea14Value <> 0) then
  begin
    ColoSeleUpdateColoSele14(18, 4, 'Locked');
  end
  else
  begin
    ColoSeleUpdateColoSele14(18, 4, KeysArea8);
  end;
  ColoSeleUpdateColoSele14(2, 5, 'Connect string  '+Copy(ConnArea2, 1, 60));
  ColoSeleUpdateColoSele14(2, 6, 'Connect speed   '+StriMessGetStriMess2(ConnArea17));
  ColoSeleUpdateColoSele14(2, 7, 'Device          '+ModeArea46View[FileArea52]);
  GetDir(0, Dispatch19);                                              { Save the current directory. }
  ColoSeleUpdateColoSele14(2, 8, 'Current path    '+Copy(Dispatch19, 1, 60));
  ColoSeleUpdateColoSele14(2, 9, 'COMSPEC         '+Copy(GetEnv('COMSPEC'), 1, 60));
  ColoSeleUpdateColoSele10(18, 4, 78, 9, CostArea22);
  ColoSeleUpdateColoSele14(2, 11, #218'Last incoming'#218' '+Copy(DownArea7Text, 196, 60));
  ColoSeleUpdateColoSele14(2, 12, #179'             '#192'>'+Copy(DownArea7Text, 136, 60));
  ColoSeleUpdateColoSele14(2, 13, #192#196#196#196#196#196#196#196#196#196#196'Hex'#196'>');
  for Idx := 0 to 29 do
  begin
    ColoSeleUpdateColoSele14(Num2 shl 1 + 18, 13, DosUti29GetDosUti293(DownArea7View[Num2 + 226]));
  end;
  ColoSeleUpdateColoSele14(2, 15, 'Phonebook       '+PbFiArea2+'.FON');
  ColoSeleUpdateColoSele14(2, 16, 'Keyboard in use '+KeysArea23+'.KBD');
  ColoSeleUpdateColoSele14(2, 23, 'Current costs');
  ColoSeleUpdateColoSele10(18, 15, 78, 22, CostArea22);
  ColoSeleUpdateColoSele9(2, 23, CostArea22);
  while KeyReady = 0 do
  begin
    TimeSlicUpdateTimeSlic;
  end;
  if (KeyReady <> 0) and (DosUti26GetDosUti266 = 0) then
  begin
    LastKey := DosUti26GetDosUti2619(GetDosUti27);                    { Check the keyboard input. }
    if LastKey = 67 then
    begin
      ConnStarUpdateConnect(0);
    end;
  end;
  DosUti26UpdateDosUti2610;
  ColoSeleUpdateColoSele28;
end;

{$F+}
function GetPhoneUI(Arg: String): Longint;
var
  Total: Longint;
  Value: Byte;
  Value2: Byte absolute Arg;
  Temp2: TItems2 absolute Arg;
begin
  if Value2 = 0 then
  begin
    GetPhoneUI := 0;
  end
  else
  begin
    Total := -1;
    for Value := 1 to Value2 do
    begin
      Total := UpdateCrc32(Temp2[Value], Total);
    end;
    GetPhoneUI := Total;
  end;
end;

{$F+}
procedure UpdatePhoneUI;
begin
  ColoArea36 := 0;
  PhonArea28 := 0;
  if HostArea20 = 0 then
  begin
    ColoArea36 := 1;
    PhonArea28 := 1;
  end
  else if HostArea20 = 1 then
  begin
    ColoArea36 := 1;
  end;
end;

{$F+}
procedure ExitError;
var
  Temp3: TByteArray1;
begin
  if PhoneUISetReset = 0 then
  begin
    TermKeysUpdateTermKeys7('Error reading TERMINAT.DAT, please reinstall');
    GetDosUti27;
    ColoSeleUpdateColoSele29;
    ColoSeleUpdateColoSele21;
    Halt;
  end;
  if SetuArea7 = 187 then
  begin
    DownArea6Value := 0;
  end
  else
  begin
    PhonArea36 := 1;
  end;
  case DownArea6Value of
    0:
      begin
      end;
    1:
      begin
        WritArea105 := 1;
        HostArea19 := 1;
        PbSeArea78 := 0;
        SetuArea37 := 1;
        SetuArea64 := 0;
        DownArea49 := 0;
        HostArea18 := 1;
      end;
    2:
      begin
      end;
  end;
end;

{$F-}
procedure WriteData;
var
  Temp3: Byte;
  Temp4: TByteArray3;
  Value3: Byte;
  Num3: Word absolute Temp4;
  Temp5: Shortint absolute Temp3;
begin
  Value3 := 1;
  ClosArea72 := 0;
  for Temp3 := 0 to 3 do
  begin
    Num3 := PortAddressesView[Temp5];
    if (AsynProfGetAsynProf6(Num3) <> 0) and (AsynProfGetAsynProf7(Num3) <> 0) then
    begin
      ClosArea72 := 1;
      Temp[Value3] := Num3;
      Inc(Value3);
      if Value3 > 4 then
      begin
        Temp3 := 3;
      end;
    end;
  end;
  Dec(Value3);
  Num := Num and 61951 or Value3 shl 9;
  if ClosArea72 <> 0 then
  begin
    WriteLn('Bios data area updated, ', Value3, ' serial ports');     { Finish the output line. }
  end
  else
  begin
    WriteLn('No need to update bios data area');
  end;
end;

{$F+}
function PhoneUISetReset: Byte;
var
  Temp6: TByteArray5;
  Temp7: TByteArray4;
  Temp8: TByteArray8;
  Dispatch31: TByteArray110;
  Temp9: TByteArray786;
  Value4: Byte;
  Value5: Byte;
  Temp10: TByteArray6;
  Temp11: TByteArray80;
  Temp12: TFile;
  Total2: Longint;
  Value6: Byte;
  Temp13: TByteArray3;
  Value7: Byte;
  Temp14: TByteArray139;
  Temp15: TByteArray108;
  Temp16: TFile;
  Total3: Longint;
  Temp17: TFileB absolute Temp12;
  Value8: Byte absolute Temp11;
  Temp18: TFields6 absolute Temp6;
  Value9: Byte absolute Temp10;
  Value10: Byte absolute Temp6;
  vAb: Byte absolute Temp7;
  Temp19: TFields6 absolute Temp7;
  Value11: Byte absolute Temp8;
  Num4: Word absolute Dispatch31;
  Temp20: TFileB absolute Temp16;
  Value12: Byte absolute Temp15;
  Temp21: TFields7 absolute Temp15;
  Total4: Longint absolute Temp13;
  Temp22: TFields8 absolute Temp15;
  Num5: Word absolute Temp14;
begin
  { Associate the file with its DOS name. }
  Assign(Temp12, PhonArea18Text+StriMessGetStriMess37('X'#192'H'#228#205#211'I0J'#171#133#249, 79760, -1161949895));
  Reset(Temp12, 1001);
  Read(Temp17, Value8);
  Close(Temp12);
  if IOResult = 0 then
  begin
    PhoneUISetReset := 1;
    RandSeed := Temp18.v;
    for WritArea38 := Ofs(Value9) to Ofs(Value10) do
    begin
      Mem[SSeg: WritArea38] := Mem[SSeg: WritArea38] xor Random(256);
    end;
    Total3 := -1;
    for WritArea38 := Ofs(Value9) to Ofs(vAb) do
    begin
      Total3 := UpdateCrc32(Mem[SSeg: WritArea38], Total3);
    end;
    if (Total3<>Temp19.v) or (Value5 <> 0) or (Value11 <> 0) then
    begin
      PhoneUISetReset := 0;
    end
    else
    begin
      DownArea6Value := Value4;
    end;
    PhonArea15Word := Num4;
    if DownArea6Value = 0 then
    begin
      { Associate the file with its DOS name. }
      Assign(Temp16, PhonArea17+StriMessGetStriMess37(#220'j'#31, 21005, -1161944160));
      Reset(Temp16, 256);
      Read(Temp20, Value12);
      Close(Temp16);
      if IOResult = 0 then
      begin
        RandSeed := Total2;
        for WritArea38 := Ofs(Temp21.v) to Ofs(Value6) do
        begin
          Mem[SSeg: WritArea38] := Mem[SSeg: WritArea38] xor Random(256);
        end;
        Total3 := -1;
        for WritArea38 := Ofs(Temp21.v) to Ofs(Value7) do
        begin
          Total3 := UpdateCrc32(Mem[SSeg: WritArea38], Total3);
        end;
        if (Total3=Total4) and (KeysArea4=Temp22.v) then
        begin
          PhonArea15Word := Num5;
        end;
      end;
    end;
  end
  else
  begin
    PhoneUISetReset := 0;
  end;
end;

{$F+}
procedure PhoneUIUpdatePhoneUI;
begin
  if SetuArea10Count<>0 then
  begin
    FreeMem(SetuArea10Ptr, MainArea8Word);                            { Return the work area to the heap. }
  end;
  if BaudRatesCount<>0 then
  begin
    FreeMem(BaudRatesPtr, MainArea8Word);
  end;
  if PhonAreaCount<>0 then
  begin
    FreeMem(PhonAreaPtr, 3905);
  end;
end;

{$F-}
procedure FindError;
begin
  FindFirst(KeysArea8, 32, SearchRec(ModeArea76View));                { Start the directory search. }
  if (DosStatus <> 0) or (FileArea101<>21482) then
  begin
    LogCArea2Text := StriHelpGetStriHelp7(KeysArea8)+'\'+StriHelpGetStriHelp6(KeysArea8)+'.CBK';
    FindFirst(LogCArea2Text, 32, SearchRec(ModeArea76View));
    if FileArea101<>21482 then
    begin
      TermKeysUpdateTermKeys8('Configuration backup size was not correct', 1);
    end
    else if (DosStatus = 0) and (FileArea101=21482) then
    begin
      TermKeysUpdateTermKeys9('Backup found: '+LogCArea2Text, 40, 1);
      UnpackTime(ClosArea142, DateTime(TimeArea14View));              { Separate the DOS date and time. }
      TermKeysUpdateTermKeys9('The backup configuration file was created: '+StriMessGetStriMess(TimeArea15, 2)+'-'+
  MonthAbbrevView[FileArea102]+
'-'+StriMessGetStriMess2(TimeArea14)+' '+StriMessGetStriMess(TimeArea16, 2)+':'+StriMessGetStriMess3(TimeArea17, 2)+'.'+
  StriMessGetStriMess3(TimeArea18, 2), 40, 1);
      WritArea38 := DialogsGetDialogs13('Configuration was bad or missing, load backup (.CBK) instead', 'Yes',
'No, create new configuration', 'Exit to DOS', 0, 3);
      if (WritArea38 = 0) or (WritArea38 = 3) then
      begin
        ColoSeleUpdateColoSele21;
        PhoneUIUpdatePhoneUI;
        Halt;
      end
      else if WritArea38 = 1 then
      begin
        Assign(PhonArea38, LogCArea2Text);                            { Associate the file with its DOS name. }
      end;
    end;
  end;
  Reset(PhonArea38, 21482);
  if IOResult = 0 then
  begin
    Read(PhonArea38View, KeysArea26Value);
    FindFirst(KeysArea8, 32, SearchRec(ModeArea76View));
    if (IOResult <> 0) or (FileArea101<>21482) then
    begin
      Close(PhonArea38);                                              { Release the file handle. }
      KeysArea22 := IOResult;
      WriteTermScr('Error reading configuration file', 1);
    end;
    Close(PhonArea38);
    KeysArea22 := IOResult;
    Assign(PhonArea38, KeysArea8);
    if PbSeArea14<>'BBC' then
    begin
      WriteTermScr('Not a Terminate configuration', 1);
    end;
    WritArea41 := -1;
    for WritArea38Index := 4 to 21481 do
    begin
      WritArea41 := UpdateCrc32(Mem[DSeg: Ofs(KeysArea26Value) + WritArea38], WritArea41);
    end;
    if HostArea27 <> 0 then
    begin
      ColoSeleUpdateColoSele39(1);
    end;
    if (WritArea41<>KeysArea26) and (DialogsGetDialogs11('Checksum failure in config, load anyway ?', 0, 0) = 0) then
    begin
      WriteTermScr('Somebody have patched the .CFG file or possible disk error', 1);
    end;
    if CostArea15 <> 0 then
    begin
      ClosArea72 := 0;
      for WritArea38Index := 1 to 12 do
      begin
        if CostArea49View2[WritArea38].v <> 0 then
        begin
          ClosArea72 := 1;
        end;
      end;
      if ClosArea72 <> 0 then
      begin
        ClosArea72 := 0;
        LogCArea2Text := DialogsGetDialogs19('Password');
        if (LastKey = 13) and (LogCArea2 <> 0) then                   { Check the keyboard input. }
        begin
          if PhonArea34 <> 0 then
          begin
            TermKeysUpdateTermKeys13;
          end;
          ClosArea72 := 0;
          for WritArea38Index := 1 to 12 do
          begin
            if LogCArea2Text=StriHelpGetStriHelp12(CostArea49View[WritArea38]) then
            begin
              ClosArea72 := 1;
            end;
          end;
        end;
        if ClosArea72 = 0 then
        begin
          if PhonArea34 <> 0 then
          begin
            TermKeysUpdateTermKeys13;
          end;
          TermKeysUpdateTermKeys7('Password error, program Terminated');
          ColoSeleUpdateColoSele19(PhonArea7, PhonArea8);
          OpCrArea14Word := 0;
          OpCrtUpdateOpCrt28;
          MoveCursor(1, 20);                                          { Position the cursor in the window. }
          Halt(253);
        end;
      end;
    end
    else if PhonArea34 <> 0 then
    begin
      TermKeysUpdateTermKeys13;
    end;
    if Pos('/FIX ', PhonArea39) <> 0 then
    begin
      WriteData;
    end;
    GetDate(WritArea31, WritArea32, PhonArea27, PbFiArea);            { Read the system date. }
    WritArea128 := WritArea31;
    LogCArea21 := WritArea32;
    LogCArea22 := PhonArea27;
    KeysArea20 := DosUti31GetDosUti314(WritArea128View);
    if KeysArea28 > KeysArea20 then
    begin
      KeysArea28 := KeysArea20;
    end;
    if KeysArea20 <> PhonArea35 then
    begin
      WritArea114Ptr := nil;
    end;
    if ((KeysArea20 - 30 > PhonArea35) or (KeysArea20 + 30 < PhonArea35)) and (DialogsGetDialogs11(
  'Possible date conflict '+ReadDateDosUti28+
', enter new date ?', 1, 0) <> 0) then
    begin
      LogCArea2Text := StriMessGetStriMess2(WritArea31);
      SetuArea9 := TermKeysGetTermKeys17(LogCArea2, 'Year', 6, ConfigCharsView);
      WritArea31 := Word(StriMessGetStriMess5(LogCArea2Text));
      LogCArea2Text := StriMessGetStriMess2(WritArea32);
      if SetuArea9 <> 27 then
      begin
        SetuArea9 := TermKeysGetTermKeys17(LogCArea2, 'Month', 6, ConfigCharsView);
      end;
      WritArea32 := Word(StriMessGetStriMess5(LogCArea2Text));
      LogCArea2Text := StriMessGetStriMess2(PhonArea27);
      if SetuArea9 <> 27 then
      begin
        SetuArea9 := TermKeysGetTermKeys17(LogCArea2, 'Day', 6, ConfigCharsView);
      end;
      PhonArea27 := Word(StriMessGetStriMess5(LogCArea2Text));
      if SetuArea9 <> 27 then
      begin
        SetDate(WritArea31, WritArea32, PhonArea27);
      end;
    end;
    Randomize;
    if (Random(4) = 2) and (Length(StriMessGetStriMess35(PbSeArea351, 666)) = 0) then
    begin
      WritArea38 := 1;
      while (WritArea38 < 11) and (CostArea46View2[WritArea38].v = 0) do
      begin
        Inc(WritArea38);
      end;
      if WritArea38 < 11 then
      begin
        { Extract the required part of the string. }
        KeysArea36 := Copy(StriMessGetStriMess35(CostArea46View[WritArea38], 666), 1, 31);
      end;
    end;
  end
  else
  begin
    PbServWriteName(0);
  end;
end;

{$F+}
procedure WritePhoneUI;
var
  Temp3: TByteArray1;
begin
  ClearWindow;
  CostArea99 := 143;
  {$I+}WriteLn(StriMessGetStriMess37((#227#218#12#129#16#217#161#144'k'#211#21#234'n9'+
#227#131'&'#127'm&'#5#2'8='#255'L'#225#16'0'+'a%'#216#180'@'#205#19#140#7#145#186#188#193#21+
':Qs'#142'7'#213#142'5'#0';'#131#12'HU8'), 29510, -1161915986));
  for WritArea38Index := 1 to 5 do
  begin
    UpdateTransfer(3);
  end;
  ColoSeleUpdateColoSele21;
  Halt(252);
end;

{$F-}
procedure ChangePhoneUI;
var
  Temp3: Shortint;
  Value13: Byte absolute Temp3;
begin
  FileMode := 194;
  {$I-}GetDir(0, ClosArea64);
  if MainArea6Value = 0 then
  begin
    ChDir(Copy(PhonArea17, 1, PhonArea17Value - 10));                 { Change working directory. }
    KeysArea22 := IOResult;
  end
  else
  begin
    WriteMemory(1, 1, ScreenCols, ScreenRows, 7, 7, 0, 0, 7, '');
  end;
  SetCBreak(Boolean(0));
  DirectVideo := 0;
  DispatchInfoText2(7);
  CostArea99 := 7;
  ColoSeleUpdateColoSele2;
  if CostArea11Value <> 4 then
  begin
    CostArea12 := StriMessGetStriMess17(StriMessGetStriMess35(CostArea12, 56363));
    LogCArea2Text := PhonArea17+StriMessGetStriMess37('S'#132#255, 66019, -1161944496);
    GetClosRe10(LogCArea2Text);
    if CostArea12<>LogCArea2Text then
    begin
      WritePhoneUI;
    end;
  end;
  StartupUpdateStartup5;
  if SetuArea7 = 187 then
  begin
    PhonArea2 := 1;
  end;
  FindError;
  StartupCloseClose(0);
  if HostArea27 <> 0 then
  begin
    ColoSeleUpdateColoSele39(1);
  end;
  if HostArea28 <> 0 then
  begin
    ColoSeleUpdateColoSele38(100);
  end
  else if HostArea26 <> 0 then
  begin
    ColoSeleUpdateColoSele38(850);
  end;
  if (HostArea16 <> 0) and (HostArea17 <> 0) then
  begin
    if ErroArea8 <> 0 then
    begin
      DispatchInfoText2(HostArea17);
    end
    else
    begin
      DispatchInfoText2(HostArea16);
    end;
  end;
  if (SetuArea7 = 187) and (Mem[Seg(PByte(PhonAreaPtr)^): Ofs(PFields(PhonAreaPtr)^.v)] = 70) and (Mem[Seg(PByte(
  PhonAreaPtr)^): Ofs(
PByte(PhonAreaPtr)^)] = 10) and (Mem[Seg(PByte(PhonAreaPtr)^): Ofs(PFields2(PhonAreaPtr)^.v)] = 47) and (Mem[Seg(PByte(
  PhonAreaPtr)^):
Ofs(PFields3(PhonAreaPtr)^.v)] = 46) then
  begin
    ReadTimeClose;
  end;
  HostArea2 := CostArea21;
  HostArea3 := CostArea22;
  HostArea4 := ModeArea44;
  HostArea5 := CostArea20;
  HostArea6 := HostArea15;
  HostArea7Value := CostArea23;
  DownArea29 := ModeArea70;
  DosUArea24 := SetuArea19;
  UpdatePhoneUI;
  OpCrArea13 := HostArea21;
  DosUArea9 := SetuArea22;
  InfoArea5View := SetuArea99;
  WritReseReadRead;
  KeysArea9View := SetuArea98;
  UpdateConnStar;
  DownArea25 := DownArea49;
  WritArea58 := SetuArea57;
  DownArea28 := ProtArea36;
  DownArea26 := DownArea48View[DownArea29].v;
  for Value13 := 0 to 7 do
  begin
    PortAddressesView[Temp3] := HostArea26View[Temp3 + 1].v;
    PortIrqsView[Temp3] := HostArea28View[Temp3 + 1].v;
    PortControlsView[Temp3] := PbSeArea21View2[Temp3 + 1].v;
  end;
  DownArea24 := SetuArea58;
  PhonArea5 := 0;
  if WritArea105 <> 0 then
  begin
    PhonArea5 := PhonArea5 or 1;
  end;
  if WritArea8 <> 0 then
  begin
    PhonArea5 := PhonArea5 or 2;
  end;
  DialArea3Flag := HostArea19 <> 0;
  if HostArea19 = 2 then
  begin
    HostArea := 4;
  end
  else
  begin
    HostArea := 1;
  end;
  WritArea11 := HostArea18;
  DosUArea23 := SetuArea39;
  PbSeArea5 := SetuArea35;
  FileArea45 := SetuArea35;
  if not (SetuArea34 in [1..4]) then
  begin
    SetuArea34 := 1;
  end;
  TimeArea2Value := SetuArea34;
  LastKey := 0;                                                       { Check the keyboard input. }
  DosUti28ReadTimeDosUti28(1);
  AvtPrefixView := 'AVT1, Terminate, (C) 1992,95 by Strathrory';
  PhonArea24 := DosUti26GetDosUti269;
  DosUti26UpdateDosUti264(0);
  ClosArea63 := DialArea25Text;
  DosUArea26 := WritArea103Text;
  StriArea2 := PbSeArea54Text;
  StriArea3View := ScrArea33Text;
  StriArea4Value := PbSeArea370;
  WritArea55 := SetuArea67;
  WritArea56 := SetuArea68;
  WritArea57 := SetuArea69;
  DownArea30 := SetuArea30;
  DownArea31 := SetuArea32;
  WritArea65View := '^'+StriMessGetStriMess2(InfoArea9);
  WritArea66 := '^'+StriMessGetStriMess2(WritArea97);
  OpCrArea6Flag := (ExtendedKeyboard <> 0) and (SetuArea72 <> 0);
  UartDefaultsValue := 3;
  ScrArea29 := @WritReseUpdateWritRese23;
  DosUArea34Ptr := @WritReseUpdateWritRese22;
  if SetuArea7 = 139 then
  begin
    SetuArea61 := 0;
    SetuArea42 := 0;
  end;
end;

{$F+}
procedure PhoneUIWriteError;
var
  Temp23: TByteArray2;
  Temp4: TByteArray2;
  Value14: Byte absolute Temp23;
  Value15: Byte absolute Temp4;
begin
  StriMessUpdateStriMess2(ErrorAddrl, Value14, Value15);
  ExitAddress := PhonArea16;
  if ErrorAddrl<>0 then
  begin
    WriteError;
    SetWindow(1, 1, ScreenCols, ScreenRows);
    CostArea99 := 7;
    ColoSeleUpdateColoSele2;
    {$I+}WriteLn('A runtime error occured, check ERRORS.LOG for details');
    ColoSeleUpdateColoSele19(PhonArea7, PhonArea8);
    if KeysArea22 = 0 then
    begin
      {$I-}Close(LogCArea20);
    end;
    KeysArea22 := IOResult;                                           { Check the file operation. }
    ErrorAddr := nil;
  end;
end;

{$F+}
procedure WriteBaud;
begin
  if Pos('/C:', PhonArea39) <> 0 then
  begin
    WritArea38 := Pos('/C:', PhonArea39) + 3;                         { Locate the text in the string. }
    SetuArea9 := 0;
    while (PhonArea39View2[WritArea38 + SetuArea9] <> 32) and (WritArea38 + SetuArea9 < PhonArea39Value) do
    begin
      Inc(SetuArea9);
    end;
    LogCArea2Text := Copy(PhonArea39, WritArea38, SetuArea9);
    if (Pos(':', LogCArea2Text) <> 0) or (Pos('\', LogCArea2Text) <> 0) then
    begin
      KeysArea8 := StriMessGetStriMess38(LogCArea2Text);
    end
    else
    begin
      KeysArea8 := PhonArea18Text+StriMessGetStriMess38(LogCArea2Text);
    end;
  end
  else
  begin
    KeysArea8 := PhonArea17+'CFG';
  end;
  if CostArea11Value <> 4 then
  begin
    LogCArea2Text := StriMessGetStriMess38(StriMessGetStriMess17(StriMessGetStriMess35(StriMessClearStriMess(CostArea14,
  69), 3421)));
    if LogCArea2 <> 0 then
    begin
      KeysArea8 := LogCArea2Text;
    end;
  end;
  Assign(PhonArea38, KeysArea8);                                      { Associate the file with its DOS name. }
  if Pos('/MODE:', PhonArea39) <> 0 then
  begin
    ColoArea := Word(StriMessGetStriMess5(Copy(PhonArea39, Pos('/MODE:', PhonArea39) + 6, 1)));
    ColoSeleUpdateColoSele36(ColoArea);
    {$I+}WriteLn('Assuming videomode');
  end
  else
  begin
    ColoSeleUpdateColoSele36(65535);
  end;
  if Pos('/F ', PhonArea39) <> 0 then                                 { Locate the text in the string. }
  begin
    MainArea6Value := 1;
  end
  else
  begin
    MainArea6Value := 0;
  end;
  FileArea48Flag := Pos('/LOGIN ', PhonArea39) <> 0;
  if Pos('/CONFIG ', PhonArea39) <> 0 then
  begin
    CfgArea2 := 1;
  end;
  if Pos('/SKIP ', PhonArea39) = 0 then                               { Locate the text in the string. }
  begin
    CpuProbeClearCpuProbe3;
    PhonArea25 := GetAsynPro8;
  end
  else
  begin
    ModeArea7 := 1;
    PhonArea25 := 0;
  end;
  if Pos('/SCRLEN:', PhonArea39) <> 0 then                            { Locate the text in the string. }
  begin
    PhonArea9 := Word(StriMessGetStriMess5(Copy(PhonArea39, Pos('/SCRLEN:', PhonArea39) + 8, 3)));
    PhonArea12 := PhonArea9;
    ColoSeleUpdateColoSele3;
  end;
  if Pos('/SCRCOL:', PhonArea39) <> 0 then
  begin
    PhonArea10 := Word(StriMessGetStriMess5(Copy(PhonArea39, Pos('/SCRCOL:', PhonArea39) + 8, 3)));
    PhonArea13 := PhonArea10;
    ColoSeleUpdateColoSele3;
  end;
  if Pos('/TASK:', PhonArea39) <> 0 then                              { Locate the text in the string. }
  begin
    ScrArea18Value := Word(StriMessGetStriMess5(Copy(PhonArea39, Pos('/TASK:', PhonArea39) + 6, 1)));
    if ScrArea18View > 7 then
    begin
      ScrArea18Value := 0;
    end;
    if ScrArea18View >= 0 then
    begin
      WriteLn('Forcing: '+GetTimeSlic(ScrArea18View));
    end;
  end
  else if Pos('/SKIP ', PhonArea39) = 0 then
  begin
    TimeSlicUpdateTimeSlic2;
  end;
  if Pos('/DEVICE:', PhonArea39) <> 0 then                            { Locate the text in the string. }
  begin
    PhonArea20 := Word(StriMessGetStriMess5(Copy(PhonArea39, Pos('/DEVICE:', PhonArea39) + 8, 2)));
    if PhonArea20 > 10 then
    begin
      PhonArea20 := 255;
    end
    else
    begin
      WriteLn('Forcing: Device ', PhonArea20);
    end;
  end;
  if Pos('/PORT:', PhonArea39) <> 0 then                              { Locate the text in the string. }
  begin
    PhonArea21 := Word(StriMessGetStriMess5(Copy(PhonArea39, Pos('/PORT:', PhonArea39) + 6, 1)));
    if (PhonArea21 < 1) or (PhonArea21 > 8) then
    begin
      PhonArea21 := 255;
    end
    else
    begin
      WriteLn('Forcing: COM', PhonArea21);
    end;
  end;
  if Pos('/BAUD:', PhonArea39) <> 0 then                              { Locate the text in the string. }
  begin
    PhonArea22 := StriMessGetStriMess5(StriMessGetStriMess29(Copy(PhonArea39, Pos('/BAUD:', PhonArea39) + 6, 255), 1));
  end;
  if Pos('/V', PhonArea39) <> 0 then
  begin
    DownArea9 := 303;
  end;
end;

{$F+}
procedure ClearStart;
begin
  { Extract the required part of the string. }
  PhonArea18View := Copy(ParamStr(0), 1, Length(ParamStr(0)) - 12);
  if PhonArea18 = 0 then
  begin
    PhonArea18View := FExpand('.\');
  end;
  PhonArea17 := Copy(ParamStr(0), 1, Length(ParamStr(0)) - 3);
  if Pos('\', PhonArea17) = 0 then
  begin
    PhonArea17 := PhonArea18Text+'TERMINAT.';
  end;
  for WritArea38 := 1 to PhonArea18 do
  begin
    PhonArea18View2[WritArea38] := StriHelpGetStriHelp10(PhonArea18View2[WritArea38]);
  end;
  for WritArea38 := 1 to PhonArea17Value do
  begin
    PhonArea17View[WritArea38] := StriHelpGetStriHelp10(PhonArea17View[WritArea38]);
  end;
  LogCArea2Text := ParamStr(0);
  for WritArea38 := 1 to LogCArea2 do
  begin
    LogCArea2View[WritArea38] := StriHelpGetStriHelp10(LogCArea2View[WritArea38]);
  end;
  if Pos('TERMINAT.EXE', LogCArea2Text) = 0 then                      { Locate the text in the string. }
  begin
    WriteLn('TERMINAT.EXE cannot be renamed, please rename back.');
    Halt(255);
  end;
  FillChar(DownArea51Value, 800, 0);
  for WritArea38Index := 0 to 255 do
  begin
    WritArea120View[WritArea38] := WritArea38Value;
  end;
  WritArea121 := WritArea120;
  InfoArea5Value := 0;
  FillChar(PhonArea30Value, 112, 0);                                  { Initialise the work area. }
  FillChar(PhonArea31Value, 112, 0);
  FillChar(SessArea3Value, 336, 0);
  WritReseUpdateWritRese11;
  EmulArea71Ptr := @WritReseUpdateWritRese17;
  PhonArea32 := @WritReseSetWrite;
  KeysArea4 := StriMessGetStriMess37('A'#146#231#11't', 54005, -1161941901);
  PhonArea14 := StriMessGetStriMess37('p', 20871, -1161942387);
  UpdateErroAddr;
  if (Pos('/CONVERT ', PhonArea39) <> 0) or (Pos('/PRINT ', PhonArea39) <> 0) then
  begin
    PhonArea26 := 1;
  end;
  if DiskAreaValue <> 0 then
  begin
    WriteSend(PhonArea39);
  end;
  if Pos('/UPG ', PhonArea39) <> 0 then                               { Locate the text in the string. }
  begin
    PbServWriteName(1);
    Halt;
  end;
  if RunCpuProbe4 < 20 then
  begin
    WriteLn('Please put FILES=20 in CONFIG.SYS. (Current = '+StriMessGetStriMess2(RunCpuProbe4)+')');
    UpdateDosUti28(100);
  end;
  ColoSeleUpdateColoSele22;
  DosUArea35 := @PhoneUIUpdateConnect;
  WriteBaud;
  ChangePhoneUI;
  if PhonArea37 <> 0 then
  begin
    DialogsAssignFile2(0);
  end;
  ExitError;
  if MainArea6Value <> 0 then
  begin
    DialogsCallDos;
    CostArea99 := PhonArea11;
    ColoSeleUpdateColoSele2;
    ChangeClosRes9(1);
    DialogsCallDos3;
    if SetuArea51 <> 0 then
    begin
      TermKeysSetWrite(0);
    end;
    if PhonArea37 <> 0 then
    begin
      DialogsSetClose5;
    end;
    ColoSeleUpdateColoSele28;
    if ScreenRows = PhonArea12 then                                   { Allow for the current screen height. }
    begin
      ColoSeleUpdateColoSele19(PhonArea7, PhonArea8);
    end
    else
    begin
      ColoSeleUpdateColoSele21;
    end;
    DosUti26UpdateDosUti264(PhonArea24);
    PhoneUIWriteError;
    if PhonArea33 >= ScreenRows then                                  { Allow for the current screen height. }
    begin
      PhonArea33 := ScreenRows - 1;
    end;
    ColoSeleUpdateColoSele14(1, PhonArea33, ClearStriMess(32, ScreenCols));
    MoveCursor(ColoArea28, PhonArea33);
    if StriAreaValue <> 0 then
    begin
      ReadTimeTermKeys;
    end;
    PhoneUIUpdatePhoneUI;
    Pointer(MemL[64: 240]) := nil;
    Halt;
  end
  else
  begin
    ClearPbFiles;
    { Associate the file with its DOS name. }
    Assign(WritArea122View2, StriMessGetStriMess38(StriMessGetStriMess35(CostArea18, 83312654)));
    CostArea98 := GetPhoneUI(CostArea19);
    if SetuArea23 > 0 then
    begin
      DialogsReadBlockFile;
    end;
    WritReseUpdateWritRese('Start');
    if HostArea27 <> 0 then
    begin
      ColoSeleUpdateColoSele39(1);
    end;
    if ((SetuArea41 <> 0) and (SetuArea7 = 187) or (SetuArea7 = 139)) and (PhonArea26 = 0) then
    begin
      InfoTextUpdateInfoText7;
    end;
    Randomize;
    PhonArea19 := StriMessGetStriMess41(2);
    if PhonArea19 <> 0 then
    begin
      PhonArea19 := StriMessGetStriMess41(600);
    end;
    KeysArea5 := Random(4);
    TermKeysUpdateTermKeys6;
    DosUti28ReadTimeDosUti28(6);
    if CfgArea2 = 0 then
    begin
      if (SetuArea42 <> 0) and (PhonArea20 = 255) then
      begin
        ModemEdUpdateSetup(CentreCol - 12, PbSeArea21Value);
      end;
      if PhonArea20 = 255 then
      begin
        FileArea52 := PbSeArea21Value;
      end
      else
      begin
        FileArea52 := PhonArea20;
      end;
      PbFiArea2 := EntrArea15View[FileArea52];
      WritReseUpdateWritRese20(FileArea52);
      if PhonArea21 <> 255 then
      begin
        WritArea47Value := PhonArea21;
      end;
      if PhonArea22<>-1 then
      begin
        ModeArea8 := PhonArea22;
        ModemEdUpdateModemEd10(CfgArea5View2[FileArea52].v, ModeArea8Value);
        WriteLn('Forcing: Baud ', ModeArea8);                         { Finish the output line. }
      end;
      WritReseUpdateOpen(1);
      WritReseClearWritRese;
      FileArea51 := SetuArea82;
    end;
    ModemEdUpdateMemory;
    if MainArea10 <> 0 then
    begin
      DialogsReadBlock2;
    end;
    FillChar(ClosArea89, 1477, 0);                                    { Initialise the work area. }
    Assign(PhonArea29View, PhonArea18Text+'TERMINAT.TBK');
    if SetuArea56 <> 0 then
    begin
      {$I-}Reset(PhonArea29View, 1477);
      if IOResult = 0 then
      begin
        Read(PhonArea29View2, ClosArea89);
        Close(PhonArea29View);
        if IOResult <> 0 then
        begin
          FillChar(ClosArea89, 1477, 0);                              { Initialise the work area. }
        end;
      end;
    end;
    SoundQSetVector2(1);
    DialogsCallDos;
    if not (CpuPAreaValue in [0..5]) or (Pos('/YESCARD ', PhonArea39) <> 0) then
    begin
      if Pos('/NOCARD ', PhonArea39) <> 0 then
      begin
        {$I+}WriteLn('Sound check disabled');
      end
      else
      begin
        SetSoundQ4;
        CpuProbeUpdateCpuProbe14;
      end;
    end;
    { Locate the text in the string. }
    if ((SetuArea7 = 187) or (DownArea6Value = 1)) and (Pos('/HOST', PhonArea39) = 0) and (KeyReady = 0) then
    begin
      TermKeysUpdateTermKeys15(1);
      LogCArea2Text := 'TERMINAT.LGO';
      if TermKeysFindTermKeys(LogCArea2Text) <> 0 then
      begin
        LogCArea2Text := KeysArea30Text+LogCArea2Text;
      end
      else
      begin
        LogCArea2Text := PhonArea18Text+LogCArea2Text;
      end;
      FindFirst(LogCArea2Text, 32, SearchRec(ModeArea76View));        { Start the directory search. }
      if DosStatus = 0 then
      begin
        ClosArea72 := 0;
        CostArea99 := KeysArea10;
        ColoSeleUpdateColoSele2;
        Assign(ImpoArea17, LogCArea2Text);
        {$I-}Reset(ImpoArea17, 1);
        if IOResult = 0 then
        begin
          repeat
            {$I+}BlockRead(ImpoArea17, SetuArea110Value, 4096, SetuArea9);
            for WritArea38 := 1 to SetuArea9 do
            begin
              if (GetTermEmul = 0) and (StarArea15View[WritArea38] = 1) then
              begin
                ClosArea72 := 1;
              end
              else
              begin
                WritArea79(StarArea15View[WritArea38]);
              end;
            end;
          until (SetuArea9 <> 4096) or (SetuArea9 = 0);
          {$I-}Close(ImpoArea17);
          KeysArea22 := IOResult;                                     { Check the file operation. }
          if (ClosArea72 <> 0) and (KeyReady = 0) then
          begin
            ColoSeleUpdateColoSele16(1, ScreenRows, WritArea97, StriMessClearStriMess(StriMessGetStriMess9(
  'Press any key to start Terminate', ScreenCols shr 1), ScreenCols));
            while KeyReady = 0 do
            begin
              TimeSlicUpdateTimeSlic;
            end;
          end
          else
          begin
            DosUti28ReadTimeDosUti28(8);
            while (KeyReady = 0) and (DosUti28GetDosUti28(8)<5) do
            begin
              TimeSlicUpdateTimeSlic;
            end;
          end;
          DosUti26UpdateDosUti2610;
          TermKeysUpdateTermKeys12;
        end;
      end;
    end
    else if KeyReady <> 0 then
    begin
      DosUti26UpdateDosUti2610;
    end;
    TermKeysUpdateTermKeys15(DownArea29);
    ClearLoad(DownArea47View[DownArea29]);
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
  if CfgArea2 <> 0 then
  begin
    SetupGenUpdateSetupGen19;
    LastKey := 65535;
  end
  else if PhonArea26 = 0 then
  begin
    DialogsUpdateDialogs13;
    TermKeysUpdateTermKeys12;
    WritReseGetWritRese4(ConnArea14, ConnArea15);
    ConnArea := SetuArea71;
    if SetuArea71 <> 0 then
    begin
      MousAsseUpdateMousAsse18(ScreenCols, ScreenRows);
      UpdateMousAsse;
    end;
    ColoSeleUpdateColoSele21;
    DownArea13 := 1;
    if FileArea48 = 0 then
    begin
      DialogsUpdateCarrier3(ModeArea53, ModeArea67, 1);
      WritArea38 := Pos('/INIT:', PhonArea39);                        { Locate the text in the string. }
      if WritArea38 <> 0 then
      begin
        LogCArea2 := 0;
        for SetuArea9 := WritArea38 + 6 to PhonArea39Value do
        begin
          LogCArea2Text := LogCArea2Text+Chr(PhonArea39View2[SetuArea9]);
        end;
        LogCArea2Text := StriMessGetStriMess16(StriMessGetStriMess17(LogCArea2Text));
        Delete(LogCArea2Text, StriMessGetStriMess34('"', LogCArea2Text), 255);
        if CostArea8 = 34 then
        begin
          Delete(LogCArea2Text, 1, 1);                                { Remove characters from the string. }
        end;
        if LogCArea2 <> 0 then
        begin
          UpdateDosUti28(50);
          WritReseUpdateDial(LogCArea2Text, 0);
        end;
      end;
    end;
    DownArea13 := 0;
  end;
  { Start the directory search. }
  FindFirst(StriMessGetStriMess38(SetuArea92+SetuArea93), 32, SearchRec(ModeArea76View));
  if DosStatus = 0 then
  begin
    WritArea20 := ClosArea142;
  end;
end;

{$F+}
procedure PhoneUIUpdatePhoneUI4;
var
  Temp24: TByteArray192;
  Temp25: TByteArray192;
  Value16: Byte absolute Temp24;
  Temp26: TItems12 absolute Temp25;
  Temp27: TFields4 absolute Temp25;
  Temp28: TFields5 absolute Temp25;
  Temp29: TItems12 absolute Temp24;
  Temp30: TFields4 absolute Temp24;
  Temp31: TFields5 absolute Temp24;
  {$F-}
  procedure PhoneUIUpdatePhoneUI2(InnerArg: TByteArray192);
  begin
    WaitMillis(10);
    ColoSeleUpdateColoSele7;
    asm
      mov bx,0
      mov cx,$40
      mov ax,ss
      mov es,ax
      lea dx,InnerArg
      mov ax,$1012
      int $10
    end;
  end;

  {$F-}
  procedure PhoneUIUpdatePhoneUI3;
  begin
    Temp25 := Temp24;
    ClosArea72 := 0;
    while ClosArea72 = 0 do
    begin
      ClosArea72 := 1;
      for WritArea38Index := 0 to 63 do
      begin
        if Temp26[WritArea38].v > 1 then
        begin
          Dec(Temp26[WritArea38].v, 2);
          ClosArea72 := 0;
        end;
        if Temp27.v[WritArea38].v > 1 then
        begin
          Dec(Temp27.v[WritArea38].v, 2);
          ClosArea72 := 0;
        end;
        if Temp28.v[WritArea38].v > 1 then
        begin
          Dec(Temp28.v[WritArea38].v, 2);
          ClosArea72 := 0;
        end;
      end;
      PhoneUIUpdatePhoneUI2(Temp25);
      WaitMillis(1);
    end;
  end;

  {$F-}
  procedure PhoneUIWriteClose;
  begin
    ClosArea72 := 0;
    while ClosArea72 = 0 do
    begin
      ClosArea72 := 1;
      for WritArea38Index := 0 to 63 do
      begin
        if Temp26[WritArea38].v < Temp29[WritArea38].v then
        begin
          Inc(Temp26[WritArea38].v);
          ClosArea72 := 0;
        end;
        if Temp27.v[WritArea38].v < Temp30.v[WritArea38].v then
        begin
          Inc(Temp27.v[WritArea38].v);
          ClosArea72 := 0;
        end;
        if Temp28.v[WritArea38].v < Temp31.v[WritArea38].v then
        begin
          Inc(Temp28.v[WritArea38].v);
          ClosArea72 := 0;
        end;
      end;
      PhoneUIUpdatePhoneUI2(Temp25);
      WaitMillis(1);
    end;
  end;

begin
  if StriAreaValue <> 0 then
  begin
    ReadTimeTermKeys;
  end;
  Pointer(MemL[64: 240]) := nil;
  if SetuArea51 <> 0 then
  begin
    TermKeysSetWrite(0);
  end;
  if PhonArea37 <> 0 then
  begin
    DialogsSetClose5;
  end;
  if DownArea11 <> 0 then
  begin
    TermScrUpdateAbort(0);
  end;
  TermKeysUpdateTermKeys7('Shutting down');
  if (ColoArea >= 3) and (HostArea23 <> 0) and (ScrArea18Value = 0) then
  begin
    asm
      mov ax,ss
      mov es,ax
      lea dx,Value16
      mov cx,$40
      xor bx,bx
      mov ax,$1017
      int $10
    end;
    PhoneUIUpdatePhoneUI3;
  end;
  if MainArea10 <> 0 then
  begin
    DialogsWriteBlock;
  end;
  if SetuArea56 <> 0 then
  begin
    Rewrite(PhonArea29View, 1477);                                    { Start a new file. }
    if IOResult = 0 then
    begin
      Write(PhonArea29View2, ClosArea89);
      Close(PhonArea29View);
    end;
  end;
  if ModeArea57Value <> 0 then
  begin
    WritReseUpdateDial(ModeArea57, 0);
  end;
  WritReseUpdateWritRese21;
  WritReseUpdateWritRese('End');
  if KeysArea11 <> 0 then
  begin
    Close(WritArea118);                                               { Release the file handle. }
  end;
  KeysArea22 := IOResult;
  if WritArea26 <> 0 then
  begin
    WriteLn(KeysArea39, #13#10+ClearStriMess(WritArea104, 79)+#13#10);
    KeysArea22 := IOResult;
    Close(KeysArea39);
    KeysArea22 := IOResult;
  end;
  if WritArea22 <> 0 then
  begin
    Close(WritArea119);                                               { Release the file handle. }
    if IOResult = 0 then
    begin
    end;
  end;
  SoundQSetVector2(0);
  SoundQUpdateSoundQ18;
  ColoSeleUpdateColoSele29;
  if PhonArea4Count<>0 then
  begin
    FreeMem(PhonArea4Ptr, 2560);                                      { Return the work area to the heap. }
  end;
  if PhonArea3Count<>0 then
  begin
    Dispose(PhonArea3View, DoneAnceOf);
  end;
  DialogsCallDos3;
  PhoneUIUpdatePhoneUI;
  MousAsseUpdateMousAsse;
  CostArea99 := PhonArea11;
  ColoSeleUpdateColoSele2;
  if PhonArea36 <> 0 then
  begin
    ColoArea12 := 0;
    ColoSeleUpdateColoSele10(1, 1, ScreenCols, 9, 7);
    UpdateDosUti20(1);
    if ColoArea = 0 then
    begin
      ColoSeleUpdateColoSele10(1, 1, ScreenCols, ScreenRows, 7);
    end;
    ColoSeleUpdateColoSele26(1, 9, ScreenCols, 20, 112, 6, 1);
    SetWindow(2, 10, ScreenCols - 2, 19);
    CostArea99 := 112;
    LogCArea2 := 0;
    if DownArea6Value = 1 then
    begin
      LogCArea2Text := StriMessGetStriMess37('"'#159'~'#212'*', 15976, -1161944972);
    end
    else if DownArea6Value = 2 then
    begin
      LogCArea2Text := StriMessGetStriMess37(#8'wx'#16#161, 82110, -1161944792);
    end;
    if SetuArea7 = 187 then
    begin
      LogCArea2Text := StriMessGetStriMess37(#151'D'#24#178#155#170#146#243#179#193'/'#217'~', 86422, -1161939751);
    end;
    {$I+}WriteLn(StriMessGetStriMess37(#11#241#204'Z'#200#162'/D'#20'w'#165'G', 27716, -1161940741)+LogCArea2Text+
  StriMessGetStriMess37(
'e^f'#175'x'#30'a'#5, 27960, -1161937444)+PhonArea14);
    if (SetuArea7 = 187) or (DownArea6Value in [1, 2]) then
    begin
      { Finish the output line. }
      WriteLn(StriMessGetStriMess37((#23'C)9'#214#222't'#14'`'#29#152#241#154#176+
'f'#146'x'#30#170'5'#147'c'#186#135#151#186#27'u'+#5#198#236#253#194#209#160#3#199'yyx'#239#182+
'#8'#191'#'#144'-'#173#207#221#162'Q'#147#20'4a'), 7092, -1161919080));
    end;
    WriteLn(StriMessGetStriMess37((#233'P'#0'7'#251'a'#224#141'x.^'#253#154'J;'+
#164#18#199'X6'#211#252#163#129#232#182'V'#224#156#174'/'), 86762, -1161923785));
    WriteLn(StriMessGetStriMess37((#27'|'#138#210'\'#251'k'#158'>3'#129'8'+#219#171#166'('#29#222#242#2'8'#21#154'3'+
#200'p'#173'P'#10'gk0'#162#181'['#208'LB,R'#241#201'<h'#147#242'~<Y'), 95384, -1161912033));
    WriteLn(StriMessGetStriMess37((#201#220#163'p'#202#162'('#161#151#13'WU'#225#138#245#230'U'+
'Y'#21'6='#149#190#190#27#165#1'#JIh'#9#5#162'E'), 53006, -1161935254));
  end;
  if StarAreaValue <> 0 then
  begin
    CostArea99 := 240;
    { Finish the output line. }
    WriteLn(StriMessGetStriMess37((#146#236#245#25#191#248#157')]O"'+#16#190#154#175#166#26'y'#128'['#128'n'+
'g'#222#28#169#244#198#12'T'#233' O'+#252'`'#225#253#131'&'#220#232'F'#149#1), 61610, -1161930895));
    CostArea99 := 112;
  end;
  if ClosArea65 <> 0 then
  begin
    Randomize;
    if SetuArea64 <> 0 then
    begin
      WriteLn(#254' Encrypting/Writing phonebook, (Method '+StriMessGetStriMess2(StriMessGetStriMess41(16) + 1)+')');
    end
    else
    begin
      WriteLn(#254' Writing phonebook');                              { Finish the output line. }
    end;
    ClearSave(0);
  end;
  if PhonArea23 <> 0 then
  begin
    CostArea99 := 240;
    WriteLn(StriMessGetStriMess35((#197#231#21#138#8#211#30#205'}'#250#188#11#180#128'#%'#198'L'+
#1'O'#127'$'#135'I'#160#255#174#215#192#9#205#150#222#234#243'/&'+
'c'#253#202'O'#148'}'#165'q'#137#211#192#17#31#28'3'#158#167#216#214+
#248#23#152#6#212'W'#238'U'#252';'#171#232#147#224'{'#237#24#242't'), 999));
    { Finish the output line. }
    WriteLn(StriMessGetStriMess35((#204'B'#150#158#14'k'#182'f'#3#247'h'#147#198#184#25#176#3'q'#168+
#27#230#234#217#19'T'#202#251#202#234#3#147'{'#183#219')'#14'8'#177'p'+
#132#222#205#137#9#25'N'#136#189'3'#166'C'#221#233#154'U!'#219#216';'+
'>'#152'D'#189'=1'#127#6'U'#199#149#241#185#211#141#199'l'#147'*'#24), 998));
    Randomize;
    WriteLn('('+DosUti29GetDosUti292(Random(32768))+'h)');
  end
  else
  begin
    {$I-}ChDir(ClosArea64);
    KeysArea22 := IOResult;                                           { Check the file operation. }
    if (ScrArea7Word <> 0) and (SetuArea74 <> 0) then
    begin
      if PhonArea36 <> 0 then
      begin
        {$I+}WriteLn(#254' Flushing Disk Cache');
      end;
      CpuProbeUpdateCpuProbe15;
    end;
    if (PhonArea36 <> 0) and (FileArea47 <> 0) then
    begin
      CostArea99 := 240;
      case FileArea47 of
        249:
          begin
            { Finish the output line. }
            WriteLn(#254' Semaphore exit '+SetuArea93+' changed');
          end;
        250:
          begin
            WriteLn(#254' Due to inactivity, Terminate was terminated after '+StriMessGetStriMess2(WritArea102 div 60)+
' minute(s) '+StriMessGetStriMess2(WritArea102 mod 60)+' seconds');
          end;
        251:
          begin
            WriteLn(#254' Out of diskspace');
          end;
      end;
      CostArea99 := 112;
      WriteLn(#254' Errorlevel ', FileArea47);                        { Finish the output line. }
    end;
    if (SetuArea7 <> 187) and (DownArea6Value = 0) and (PhonArea36 <> 0) then
    begin
      if KeysArea28 + 21 < KeysArea20 then
      begin
        CostArea99 := 240;
        WriteLn(#254' '+StriMessGetStriMess37((#127#23'*'#201#225#13#135#233'F'#159'r'#192#255#21+
#196#206#208#202'z72'#20#180'Y'#190'C'#8#214), 84449, -1161921998)+StriMessGetStriMess2(KeysArea20 - KeysArea28)+
  StriMessGetStriMess37(
#12#192#227'%D'#228, 10046, -1161937941));
        CostArea99 := 112;
        { Finish the output line. }
        WriteLn(#254' '+StriMessGetStriMess37(('oY'#195#20#240'V'#159#239#196' '#206#179'G'#17'{'+
'n'#151#1#254'ng '#13't<2m'#4#19#225#216+' zA'#175#158#237#213#175#253'>'#228'V2Ib'+
'"$'#206#214#220'i'#145#227#227#131#214'g'#137#217#14#216), 63165, -1161914838));
        WriteLn(#254' '+StriMessGetStriMess37((#0'E{'#188#184'Ke'#252#160#161']I'#198+
  #251'_!r'#28#245#241#157'Fmy'#21#214+
';_y<'#254#192'j'#31#211'6Y'#187#18+#232#199#197#9#166']@w'#223'C'#135#133#207#165), 41975, -1161907003));
        RunSoundQ3(987);
        WaitMillis(100);
        SoundQUpdateSoundQ18;
        WaitMillis(100);
        RunSoundQ3(987);
        WaitMillis(150);
        SoundQUpdateSoundQ18;
        WaitMillis(100);
        RunSoundQ3(587);
        WaitMillis(150);
        SoundQUpdateSoundQ18;
        WaitMillis(100);
        RunSoundQ3(987);
        WaitMillis(250);
        SoundQUpdateSoundQ18;
        if ChangeClosRe10(PhonArea18Text+StriMessGetStriMess37('J'#247#252#216#190#252#28'''', 75549, -1161938729)) <> 0
  then
        begin
          CostArea99 := PhonArea11;
          ColoSeleUpdateColoSele26(ScreenCols - 15, 1, ScreenCols, 24, 7, 1, 1);
          FindFirst('*.REG', 32, SearchRec(ModeArea76View));          { Start the directory search. }
          WritArea38 := 2;
          while (DosStatus = 0) and (WritArea38 < 24) do
          begin
            if ClosArea143Text='README.REG' then
            begin
              CostArea99 := 143;
            end
            else
            begin
              CostArea99 := 15;
            end;
            ColoSeleUpdateColoSele14(ScreenCols - 13, WritArea38Value, ClosArea143Text);
            FindNext(SearchRec(ModeArea76View));                      { Continue the directory search. }
            Inc(WritArea38);
          end;
        end
        else
        begin
          CostArea99 := 143;
          WriteLn(#254' '+StriMessGetStriMess37(('4q'#232'H'#146#0'zM<C'#179#25#27'h'#223#232'Tk'#193#150'5'#142+
'&'#141#179'm('#7'Z.'#1''''#206#209#30'+eI'#217'?'#2#171#240':'), 42610, -1161905416));
        end;
      end
      else
      begin
        { Finish the output line. }
        WriteLn(StriMessGetStriMess35('w'#203#10'Af'#169#174#154#222'tq', 888)+StriMessGetStriMess2(KeysArea28 + 21 -
  KeysArea20)+StriMessGetStriMess35((
#30#169#230#0#230'(H'#225#5#167#135#252'0'#18'E'#198'S'#192+'e'#4#6#0#23#198#189'q'#219#30'PuS'#128#147#241'9'#29'\'),
789));
      end;
    end;
  end;
  CostArea99 := PhonArea11;
  if (ColoArea >= 3) and (HostArea23 <> 0) and (ScrArea18Value = 0) then
  begin
    ColoSeleUpdateColoSele22;
    PhoneUIWriteClose;
  end;
  if ScreenRows = PhonArea12 then                                     { Allow for the current screen height. }
  begin
    ColoSeleUpdateColoSele19(PhonArea7, PhonArea8);
  end
  else
  begin
    ColoSeleUpdateColoSele21;
  end;
  DosUti26UpdateDosUti264(PhonArea24);
  PhoneUIWriteError;
  SetWindow(1, 1, ScreenCols, ScreenRows);
  MoveCursor(1, ScreenRows - 2);                                      { Position the cursor in the window. }
end;

{$F+}
procedure PhoneUIUpdatePhoneUI5;
begin
  PhonArea16 := ExitAddress;
  ExitProc := @PhoneUIWriteError;
end;

procedure LinkPhoneUI; begin
ErrorAddr := @WriteData;                                              { Keep the procedure addresses together. }
ErrorAddr := @FindError;
ErrorAddr := @ChangePhoneUI;
end;
end.
