{ Registration form, help texts, modem hints. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit InfoText;
interface
uses TTypes;
procedure InfoTextUpdate;
procedure InfoTextUpdate2;
procedure FormatInfoTextModem2;
procedure SetInfoText;
function RunInfoText: byte;
procedure InfoTextFindFileName2(Arg: byte);
procedure InfoTextAssignFileLog(Arg: TStr12; Arg2: TStr40; Arg3: TStr40; Arg4: TStr40; Arg5: TStr40; Arg6: TStr40);
implementation
uses Dos, Overlay, TermCnst, TermVars, Config, Dialogs, EmsProbe, ImportPB, ModemCfg, IrqProbe, RegInfo, Startup,
  TermUtil, TransEd, FaxClass, TermLogo, TermEng, ApCom, WinPick, KeyInput, Windows, MouseDrv, MenuFmt, StrUtil, HexTools,
  Country, Calendar, XmsDrv, OpCrt;
type
  TFields=record case byte of 0: (Val: byte); 1: (Buf194: array[0..0] of byte; Val2: byte); 2: (Buf195: array[0..22] of
byte; Total8: longint); 3: (Buf196: array[0..26] of byte; Val3: byte); 4: (Buf197: array[0..27] of byte; Val4: byte); 5: (
  Buf198: array[0..29] of byte; Val5: byte); 6: (Buf199: array[0..28] of byte; Val6: byte); 7: (Buf200: array[0..30] of
  byte;
Total9: longint); 8: (Buf201: array[0..35] of byte; Val7: byte); 9: (Buf202: array[0..37] of byte; Val8: byte); 10: (
  Buf203: array[0..40] of byte; Val9: byte); 11: (Buf204: array[0..41] of byte; Val10: byte); 12: (Buf205: array[0..42] of
byte; Val11: byte); 13: (Buf206: array[0..45] of byte; Temp: TStr8); 14: (Buf207: array[0..54] of byte; Val12: byte); 15:
  (
  Buf208: array[0..43] of byte; Val13: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Val: byte); 1: (Buf194: array[0..24] of byte; Val14: byte); 2: (Buf195: array[0..20] of
byte; Val15: byte); 3: (Buf196: array[0..26] of byte; Val3: byte); 4: (Buf197: array[0..25] of byte; Val16: byte); 5: (
  Buf198: array[0..27] of byte; Val4: byte) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf209: array[0..152] of byte; Num6: word); 1: (Buf210: array[0..162] of byte;
Val17: byte); 2: (Buf211: array[0..111] of byte; Val18: byte); 3: (Buf212: array[0..112] of byte; Val19: byte); 4: (
  Buf213: array[0..114] of byte; Val20: byte); 5: (Buf214: array[0..115] of byte; Val21: byte); 6: (Buf215: array[0..116]
  of byte;
Val22: byte); 7: (Buf216: array[0..117] of byte; Val23: byte); 8: (Buf217: array[0..119] of byte; Val24: byte); 9: (
  Buf218: array[0..120] of byte; Val25: byte); 99: (Buf219: array[1..190] of byte) end;
  TFields4=record case byte of 0: (Buf220: array[0..43] of byte; Val26: byte); 1: (Buf221: array[0..53] of byte;
Val27: byte); 2: (Buf222: array[0..54] of byte; Val28: byte); 99: (Buf223: array[1..56] of byte) end;
var
  InfoBufBuffer: array[0..1] of word absolute InfoBuf;
  InfoBuf2Buffer: array[0..1] of byte absolute InfoBuf2;
  InfoBuf3Buffer: array[0..1] of byte absolute InfoBuf3;
  ConfBuf2View: ZSet absolute ConfBuf2;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  FaxRAddrValue: byte absolute FaxRAddr;
  FaxRAddrCount: longint absolute FaxRAddr;
  TaskFlagView: shortint absolute TaskFlag;
  EngTotalPtr: pointer absolute EngTotal;
  EntrBuf3Buffer: array[0..1] of TStr40 absolute EntrBuf3;
  InfoArea8View: FByte absolute InfoArea8;
  PhonFlag16Buffer: array[0..1] of TByteArray56 absolute PhonFlag16;
  Slot7: array[0..1] of record v: byte; f: array[1..55] of byte end absolute HostFlag25;
  Slot30: array[0..1] of record v: TStr20; f: array[1..35] of byte end absolute HostFlag26;
  Slot9: array[0..1] of record v: word; f: array[1..2] of byte end absolute TranFlag13;
  Slot31: array[0..1] of record v: byte; f: array[1..3] of byte end absolute TranFlag15;
  Slot32: array[0..1] of record v: byte; f: array[1..3] of byte end absolute ImpoFlag;
  Slot10: array[0..1] of record v: longint; f: array[1..52] of byte end absolute ImpoFlag;
  ImpoFlagBuffer: array[0..1] of TByteArray56 absolute ImpoFlag;
  InfoFlag16Word: word absolute InfoFlag16;
  PhonNum2Count: longint absolute PhonNum2;
  InfoBuf4View: TStr20 absolute InfoBuf4;
  InfoNum7Value: byte absolute InfoNum7;
  DialFlag12View: TStr1 absolute DialFlag12;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  UIFlag31View: TStr1 absolute UIFlag31;
  InfoFlag30View: TStr1 absolute InfoFlag30;
  InfoFlag31View: TStr50 absolute InfoFlag31;
  InfoBuf5View: TStr50 absolute InfoBuf5;
  Slot16: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ConfFlag34;
  Slot33: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag7;
  Slot34: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag8;
  Slot26: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag9;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  InfoBuf6View: TStr30 absolute InfoBuf6;
  ConfBuf7Buffer: array[0..1] of TStr25 absolute ConfBuf7;
  DialNum9Count: longint absolute DialNum9;
  DialBuf2View: TStr20 absolute DialBuf2;
  ExtPBufBuffer: array[0..1] of TStr46 absolute ExtPBuf;
  SetuFlag68View: TStr46 absolute SetuFlag68;
  Slot35: array[0..1] of record v: TStr46; f: array[1..13] of byte end absolute SetuBuf4;
  FileFlag17View: TStr46 absolute FileFlag17;
  UtilFlag13View: TStr46 absolute UtilFlag13;
  HelpFlag4View: TStr46 absolute HelpFlag4;
  InfoFlag32View: TStr20 absolute InfoFlag32;
  Slot18: array[0..1] of record v: byte; f: array[1..1] of byte end absolute ProtFlag30;
  InfoBuf7View: TStr60 absolute InfoBuf7;
  ConfFlag35Buffer: array[0..1] of TByteArray29 absolute ConfFlag35;
  Slot36: array[0..1] of record v: TStr10; f: array[1..18] of byte end absolute ConfBuf8;
  InfoBuf8View: TStr20 absolute InfoBuf8;
  Slot37: array[0..1] of record v: TStr8; f: array[1..20] of byte end absolute InfoBuf9;
  InfoBuf10View: TStr50 absolute InfoBuf10;
  UserBuf5Buffer2: array[0..1] of TByteArray190 absolute UserBuf5;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  InfoFlag70View: TStr40 absolute InfoFlag70;
  FidoBuf3View: TStr30 absolute FidoBuf3;
  InfoArea174Value: byte absolute InfoArea174;
  InfoFlag71View: TStr24 absolute InfoFlag71;
  FidoNum2Value: byte absolute FidoNum2;
  FidoNum2View: TByteArray8 absolute FidoNum2;
  InfoNum8Count: longint absolute InfoNum8;
  DialBuf3View: TStr60 absolute DialBuf3;
  UserBuf11Buffer: array[0..1] of TByteArray56 absolute UserBuf11;
  InfoBuf12View: TStr45 absolute InfoBuf12;
  InfoFlag77View: TStr4 absolute InfoFlag77;
  Slot38: array[0..1] of record v: byte; f: array[1..27] of byte end absolute FidoFlag18;
  Slot39: array[0..1] of record v: byte; f: array[1..27] of byte end absolute FidoFlag19;
  PhonFlag17Word: word absolute PhonFlag17;
  FileFlag24View: TStr60 absolute FileFlag24;
  InfoFlag79View: TStr60 absolute InfoFlag79;
  FaxDNum4Count: longint absolute FaxDNum4;
  PhonStreamView: file absolute PhonStream;
  FidoArea2File: text absolute FidoArea2;
  CallNumValue: byte absolute CallNum;
  ImpoFlag8Buffer: array[0..1] of byte absolute ImpoFlag8;
  ImpoFlag8Text: string absolute ImpoFlag8;
  HostBuf3Buffer: array[0..1] of TStr79 absolute HostBuf3;
  HostFlag41View: TStr79 absolute HostFlag41;
  InfoArea200Value: byte absolute InfoArea200;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag28Text: string absolute FidoFlag28;
  PhonNum5View: TByteArray6 absolute PhonNum5;
  FidoFlag30View: TByteArray8 absolute FidoFlag30;
  InfoAddrView: TCallBack absolute InfoAddr;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Info text update. }
procedure InfoTextUpdate;
begin
  InfoArea188 := LongStr(InfoNum7)+'-';
  if InfoNum7Value in [31..32, 39, 44, 46, 49, 61, 64] then begin
    InfoArea189 := '0';
  end else begin
    if InfoNum7=358 then begin
      InfoArea189 := '9';
    end;
  end;
end;
{ Info text update. }
procedure InfoTextUpdate2;
begin
  FidoFlag25 := 0;
  if InfoNum7=44 then begin
    FidoFlag25 := ConfirmChoice('Are you using Mercury for international and long distance calls', 0, 0);
    if FidoFlag25<>0 then begin
      SetuNum4 := ShowDialogs2('Which service do you use', '131 Pincode service', '132 Residential service',
  'None of these',
3, 1);
      if SetuNum4=1 then begin
        InfoArea42 := 'ATDT 132 '+GetCountry6(InfoNum7);
        ImpoFlag8Text := '0000000000';
        SetuNum4 := ShowTermUtil2(ImpoFlag8Text, 'Pincode', 16, ConfBuf2View);
        InfoBuf6View := 'ATDT 131 '+ImpoFlag8Text+' '+GetCountry6(InfoNum7);
      end else begin
        if SetuNum4=2 then begin
          InfoBuf6View := 'ATDT 132 '+GetCountry6(InfoNum7);
        end else begin
          FidoFlag25 := 0;
        end;
      end;
    end;
  end;
  if FidoFlag25=0 then begin
    InfoArea42 := 'ATDP';
    InfoBuf6View := 'ATDT '+GetCountry6(InfoNum7);
  end;
end;
{ Set info text. }
procedure SetInfoText;
begin
  EngFlag23 := 1;
  SetuFlag26 := 1;
  DialFlag13 := 1;
  SetuFlag27 := 1;
  SetuFlag28 := 0;
  FileFlag16 := 1;
  SetuFlag29 := 1;
  SetuFlag30 := 0;
  SetuFlag31 := 0;
  SetuFlag32 := 0;
  SetuFlag33 := 1;
  SetuFlag34 := 0;
  SetuFlag35 := 0;
  SetuFlag36 := byte(CpuPPosn>=6);
  SetuFlag37 := 1;
  SetuFlag38 := 0;
  SetuFlag39 := 1;
  SetuFlag40 := 1;
  SetuFlag41 := 1;
  SetuFlag42 := 0;
  MainFlag8 := 1;
  SetuFlag43 := 1;
  StarFlag19 := 1;
  SetuFlag44 := 0;
  DialFlag14 := 0;
  SetuFlag45 := 1;
  SetuFlag46 := 1;
  SetuFlag47 := 1;
  SetuFlag48 := 1;
  SetuFlag49 := 0;
  SetuFlag50 := 1;
  SetuFlag51 := 0;
  SetuFlag52 := 0;
  SetuFlag53 := 1;
  SetuFlag54 := 0;
  SetuFlag55 := 0;
  SetuFlag56 := 0;
  DialFlag15 := 1;
  SetuFlag57 := 1;
  MainFlag9 := 1;
  FidoFlag11 := 1;
  StarFlag20 := 1;
  SetuFlag61 := 1;
  SetuFlag62 := 0;
  SetuFlag63 := 1;
  SetuFlag64 := 1;
  SetuFlag65 := 1;
  SetuFlag66 := 0;
  SetuFlag67 := 0;
  DialFlag16 := 0;
  SetuFlag75 := 0;
  SetuFlag76 := 1;
  SetuFlag58 := 0;
  SetuFlag74 := 0;
end;
{ Format info text modem. }
procedure FormatInfoTextModem2;
begin
  ImpoFlag := 1;
  for CallNum := 1 to 10 do begin
    with PFields(@PhonFlag16Buffer[CallNum])^ do begin
      Val := 1;
      Val2 := 1;
      Total8 := 19200;
      Val3 := 1;
      Val4 := 8;
      Val5 := 1;
      Val6 := 78;
      Total9 := 268437504;
      Val7 := 1;
      Val8 := 14;
      Val9 := 2;
      Val10 := 128;
      Val11 := 1;
      Temp := 'TERMINAT';
      Val12 := 1;
      Val13 := 1;
    end;
  end;
  for CallNum := 1 to 4 do begin
    Slot30[CallNum].v := 'Async Modem COM'+LongStr(CallNum)+' 8N1';
    Slot7[CallNum].v := CallNumValue;
  end;
  InfoFlag17 := 2;
  InfoFlag18 := 1;
  InfoArea14 := 'Interrupt 14h';
  InfoTotal2 := 134219776;
  InfoTotal := 9600;
  InfoFlag19 := 3;
  InfoFlag20 := 1;
  InfoArea15 := 'ISDN';
  InfoTotal3 := 64000;
  InfoTotal4 := 134221824;
  InfoFlag21 := 0;
  InfoFlag22 := 3;
  InfoFlag23 := 1;
  InfoArea16 := 'Fossil';
  InfoTotal5 := 38400;
  InfoTotal6 := 134221824;
  InfoFlag24 := 0;
end;
{ Window for Default Ctrl strings (. }
procedure InfoTextAssignFileLog(Arg: TStr12; Arg2: TStr40; Arg3: TStr40; Arg4: TStr40; Arg5: TStr40; Arg6: TStr40);
begin
  assign(InfoArea8, PhonArea2+Arg);
  reset(InfoArea8, 2000);
  if ioresult<>0 then begin
    SetDialogs;
  end else begin
    read(InfoArea8View, InfoFlag13);
    FidoNum3 := ioresult;
    close(InfoArea8);
    FidoNum3 := ioresult;
  end;
  if StarFlag17=7 then begin
    for CallNum := 1 to 4 do begin
      EntrBuf3Buffer[CallNum] := RegistrationLine(CallNumValue, 0)+'^M';
    end;
    InfoArea174 := copy(RegistrationLine(1, 0), 1, 30);
    CallNum := pos('/', InfoArea174);
    if CallNum<>0 then begin
      delete(InfoArea174, CallNum, 255);
    end;
    InfoArea174 := TrimRight(InfoArea174);
  end else begin
    if InfoArea174Value<>0 then begin
      InfoArea := InfoArea174+'^M';
    end;
    InfoArea2 := InfoBuf11View+'^M';
  end;
  if Arg2<>'@' then begin
    InfoArea3 := Arg2+'^M';
    InfoArea4 := Arg3+'^M';
  end;
  if Arg4<>',' then begin
    InfoArea5 := Arg4+'^M';
    InfoArea6 := Arg5+'^M';
  end;
  if (TOctetView10(Arg6).v)<>0 then begin
    InfoArea7 := Arg6+'^M';
  end;
  OpenWindow(2, 6, 79, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Default Ctrl strings ('+Arg+')');
  UserFlag50 := ConfFlag30;
  ProcessWindows(11, 1, 11, 12, DialFlag4);
  PutCellChar(11, 0, UserFlag3);
  WriteAt(0, 13, '√'+RepeatChar(TranFlag, 76)+'¥');
  PutCellChar(11, 13, 193);
  UserFlag50 := UserFlag9;
  for CallNum := 1 to 12 do begin
    WriteAt(2, CallNumValue, 'Ctrl-F'+LongStr(CallNum));
  end;
  WriteAt(2, 14, 'These strings could be sent whenever you log into a new system.');
  WriteAt(2, 15, 'Alt-A for ASCII selector, ^M = Return, Press ESC when finished');
  UserFlag50 := SetuFlag10;
  for CallNum := 1 to 12 do begin
    WriteAt(13, CallNumValue, EntrBuf3Buffer[CallNum]);
  end;
  FileFlag32 := 1;
  repeat
    LastKey := PickItem(1, 12, FileFlag32, ConfFlag31, 1, 10, 0);
    if LastKey<>27 then begin
      GetTermEng3(13, FileFlag32, 40, EntrBuf3Buffer[FileFlag32]);
      LastKey := 0;
    end;
  until LastKey=27;
  if ConfirmChoice('Save changes in '+Arg, 0, 1)<>0 then begin
    rewrite(InfoArea8, 2000);
    if ioresult=0 then begin
      write(InfoArea8View, InfoFlag13);
      FidoNum3 := ioresult;
      close(InfoArea8);
      FidoNum3 := ioresult;
    end;
  end;
  CloseWindow;
end;
{ Run info text. }
function RunInfoText: byte;
var
  Val29: byte;
  Val30: byte absolute Val29;
  Buf224: array[1..62] of byte;
  Temp2: string absolute Buf224;
  Temp3: TStr60 absolute Buf224;
  Buf225: array[1..62] of byte;
  Temp4: string absolute Buf225;
  Temp5: TStr60 absolute Buf225;
  Buf226: array[1..62] of byte;
  Temp6: string absolute Buf226;
  Temp7: TStr60 absolute Buf226;
  Buf227: array[1..4] of byte;
  Total10: longint absolute Buf227;
  Buf228: array[1..2] of byte;
  Val31: byte absolute Buf228;
  Num7: word absolute Buf228;
  { Mark the start of the interval. }
  function TimeInfoText: byte;
  var
    Buf229: array[1..257] of byte;
    Val32: byte absolute Buf229;
    Temp8: string absolute Buf229;
    Val33: byte;
    Val34: byte absolute Val33;
  begin
    TimeInfoText := 0;
    Val32 := 0;
    StartClock(1);
    Val34 := 0;
    MoveCursor(15, 1);
    UserFlag50 := UserFlag9;
    LastKey := 0;
    while (ElapsedSecs(1)<4) and (pos('OK', Temp8)=0) and (LastKey<>27) do begin
      if Val34<ElapsedSecs(1) then begin
        Val34 := word(ElapsedSecs(1));
        {$I+}write(output, chr(46)); {$I-}
      end;
      while UIAddr3View(EngTotal)<>0 do begin
        InfoAddrView(EngTotal, @ImpoFlag6);
        Temp8 := Temp8+chr(ImpoFlag6);
      end;
    end;
    if pos('OK', Temp8)<>0 then begin
      TimeInfoText := 1;
    end;
  end;
  { Window for Modem auto installation. }
  function ShowInfoTextModem(Val35: byte): longint;
  begin
    case Val35 of
      1: begin
        ShowInfoTextModem := 300;
      end;
      2: begin
        ShowInfoTextModem := 1200;
      end;
      3: begin
        ShowInfoTextModem := 2400;
      end;
      4: begin
        ShowInfoTextModem := 4800;
      end;
      5: begin
        ShowInfoTextModem := 9600;
      end;
      6: begin
        ShowInfoTextModem := 19200;
      end;
      7: begin
        ShowInfoTextModem := 38400;
      end;
      8: begin
        ShowInfoTextModem := 57600;
      end;
      9: begin
        ShowInfoTextModem := 76800;
      end;
      10: begin
        ShowInfoTextModem := 115200;
      end;
    end;
  end;
begin
  RunInfoText := 0;
  if (ShowDialogs('Hardware configuration                     ', 'Use standard IRQ    (Select for normal use)',
'Detect IRQ on ports (Reboot if machine hangs)', 1, 1))=2 then begin
    ImpoFlag8Text := #0#0#0#0#0#0#0#0;
    RunIrqProbe(ImpoFlag8Text, 255);
    for CallNum := 1 to 4 do begin
      if ImpoFlag8Buffer[CallNum]<>0 then begin
        Slot31[CallNum].v := ImpoFlag8Buffer[CallNum];
      end;
    end;
  end;
  OpenWindow(2, 6, 79, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Modem auto installation ');
  WriteColourAt(0, 2, ConfFlag30, '√'+RepeatChar(TranFlag, 76)+'¥');
  WriteAt(0, 7, '√'+RepeatChar(TranFlag, 76)+'¥');
  WriteAt(0, 10, '√'+RepeatChar(TranFlag, 76)+'¥');
  ProcessWindows(12, 3, 12, 15, DialFlag4);
  WriteAt(12, 2, '¬');
  WriteAt(12, 7, '¡');
  WriteAt(12, 10, '¬');
  WriteAt(12, 16, chr(UserFlag4));
  WriteColourAt(2, 11, UserFlag9, 'Chip');
  WriteAt(2, 12, 'Model');
  WriteAt(2, 13, 'Revision');
  WriteAt(2, 14, 'Fax class');
  WriteAt(2, 15, 'Max baud');
  WriteAt(2, 8, 'Make sure your cable is shielded and in proper condition, especially when');
  WriteAt(2, 9, 'using baudrates above 19200');
  for CallNum := 1 to 4 do begin
    WriteColourAt(2, CallNum + 2, UserFlag9, 'COM'+LongStr(CallNum));
    WriteColourAt(14, CallNum + 2, SetuFlag10, 'Address $'+HexWord(Slot9[CallNum].v)+' IRQ '+LongStr(
Slot31[CallNum].v));
  end;
  for Num7 := 1 to 4 do begin
    SetTermEng9(Val31);
    ConfTotal5 := 1200;
    ReportTermEngAddress(0);
    WriteColourAt(2, 1, UserFlag9, 'Scanning COM'+LongStr(Num7)+'        ');
    if PortResult=0 then begin
      UpperTermEngDial('ATS0=0'#13, 0);
      if TimeInfoText<>0 then begin
        WriteColourAt(36, Num7 + 2, SetuFlag10, 'Modem found');
        FaxClassSetStatus7(FaxRAddrValue, FaxRArea3, EngTotal);
        if (FaxRAddrCount<>0) and (FaxClassCopyText2(FaxRAddr, Val30, Temp3, Temp5, Temp7, 1)<>0) then begin
          WriteColourAt(14, 11, SetuFlag10, PadRight(Temp4, 60));
          WriteAt(14, 12, PadRight(Temp2, 60));
          WriteAt(14, 13, PadRight(Temp6, 60));
          WriteAt(14, 14, chr(Val30));
        end;
        FreeFaxClass2(FaxRAddrValue);
        Total10 := 1200;
        for CallNum := 1 to 10 do begin
          ConfTotal5 := ShowInfoTextModem(CallNumValue);
          ChangeBaud(EngTotalPtr, ConfTotal5);
          FlushInBuffer(EngTotal);
          UpperTermEngDial('ATS0=0'#13, 0);
          if TimeInfoText<>0 then begin
            WriteColourAt(14, 15, SetuFlag10, LongStr(ConfTotal5)+'   ');
            Total10 := ConfTotal5;
          end else begin
            CallNum := 10;
          end;
          WaitTicks(25);
        end;
        InfoFlag := 1;
        if ConfirmChoice('Use this modem as default device', 0, 1)<>0 then begin
          RunInfoText := 1;
          ImpoFlag := Val31;
          Slot10[Num7].v := Total10;
          InfoFlag := 0;
          if ConfirmChoice('Select modem from list', 0, 1)<>0 then begin
            ModemCfgUpdate;
          end;
          Num7 := 4;
        end;
        InfoFlag := 0;
      end else begin
        WriteColourAt(36, Num7 + 2, SetuFlag10, 'No response');
      end;
      RunTermEng7;
    end else begin
      if PortResult=8906 then begin
        WriteColourAt(36, Num7 + 2, SetuFlag10, 'UART chip not found');
      end;
    end;
  end;
  WindFlag24 := 0;
  WriteColourAt(1, ScreenRows, FileFlag14, PadRight('Press any key', ScreenCols));
  ReadKeyCode;
  LastKey := 0;
  CloseWindow;
end;
{ Window for New configuration. }
procedure InfoTextFindFileName2(Arg: byte);
var
  Val36: byte;
  Val37: byte absolute Val36;
  Temp9: shortint absolute Val36;
  Val29: byte;
  Val30: byte absolute Val29;
begin
  Val30 := 0;
  StartupReadKeyError(0);
  fillchar(UtilFlag12, 16777, 0);
  InfoArea9 := 'BBC';
  InfoArea10 := UtilArea;
  getdate(CallNum2, CallNum3, StarNum3, PhonNum4);
  PhonNum5 := CallNum2;
  PhonNum6 := CallNum3;
  PhonNum7 := StarNum3;
  UtilNum := DateToDays(PhonNum5View);
  UtilNum3 := UtilNum;
  StarNum2 := UtilNum3;
  TransEdUpdate4(7);
  InfoNum7 := InfoNum4;
  HostFlag19 := 0;
  HostFlag20 := byte(WindFlag13=1);
  EngNum5 := 0;
  if TaskFlagView<=0 then begin
    HostFlag21 := 1;
  end;
  HostFlag23 := 1;
  DialNum2 := 42;
  InfoNum5 := 20;
  DialNum5 := 3;
  InfoArea11 := 'Tseng 4000    100x40';
  InfoArea12 := 'XGA           132x25';
  InfoArea13 := 'Reset          80x25';
  TranFlag16 := 177;
  SetInfoText;
  DialFlag11 := 8;
  FileFlag23 := 1;
  if Arg=0 then begin
    if WindFlag13=0 then begin
      FileFlag32 := 2;
    end else begin
      FileFlag32 := 1;
    end;
    repeat
      FileFlag32 := ShowDialogs5('Select video display adaptor', 'Color / VGA-Mono', 'LCD/composite/black & white',
'Monochrome', 'Blind support', 0, FileFlag32);
    until FileFlag32<>0;
    case FileFlag32 of
      1: begin
        TransEdUpdate4(1);
      end;
      2: begin
        TransEdUpdate4(7);
      end;
      3: begin
        TransEdUpdate4(8);
      end;
      4: begin
        Val30 := 1;
        XferFlag8 := 1;
      end;
    end;
    RunMouseDrv16;
    WinPFlag7 := 0;
    UserFlag50 := 7;
    ClearWindow;
    RunWindows4;
    InfoFlag29 := 25;
    TimeTermUtil4('Try ''TERMINAT ?'' for all commandline switches', 50, 1);
    CallNum := GetCountry4(InfoNum4);
    if CallNum<>0 then begin
      FidoFlag25 := 0;
      if InfoNum4=1 then begin
        FidoFlag25 := ConfirmChoice('Are you living in USA or Canada ?', 0, 0);
        if FidoFlag25<>0 then begin
          ShowErrorMessage('Installing with defaults for USA and Canada', 1);
        end;
      end else begin
        if InfoNum4=49 then begin
          SetuNum4 := ShowDialogs2('Which country are you living in', 'Germany', 'Austria', 'Other country', 0, 1);
          if (SetuNum4=1) or (SetuNum4=2) then begin
            if SetuNum4=2 then begin
              InfoNum7 := 43;
              InfoNum4 := 43;
            end;
            CallNum := GetCountry4(InfoNum4);
            FidoFlag25 := 1;
            ShowErrorMessage('Installing with defaults for: '+GetCountry9(CallNum), 1);
          end;
        end else begin
          if InfoNum4=44 then begin
            SetuNum4 := ShowDialogs2('Which country are you living in', 'Great Britain / UK', 'Ireland / Eire',
'Other country', 0, 1);
            if (SetuNum4=1) or (SetuNum4=2) then begin
              if SetuNum4=2 then begin
                InfoNum7 := 353;
                InfoNum4 := 353;
              end;
              CallNum := GetCountry4(InfoNum4);
              FidoFlag25 := 1;
              ShowErrorMessage('Installing with defaults for: '+GetCountry9(CallNum), 1);
            end;
          end else begin
            if InfoNum7=61 then begin
              FileFlag32 := ShowDialogs2('Which country', 'Australia', 'New Zealand', 'Other country', 1, 1);
              if FileFlag32=2 then begin
                InfoNum7 := 64;
              end;
              FidoFlag25 := byte(FileFlag32<>3);
            end else begin
              FidoFlag25 := ConfirmChoice('You are living in '''+GetCountry9(CallNum)+''' right ?', 0, 1);
              if FidoFlag25<>0 then begin
                ShowErrorMessage('Installing with defaults for: '+GetCountry9(CallNum), 1);
              end;
            end;
          end;
        end;
      end;
      if FidoFlag25=0 then begin
        UserFlag50 := StarFlag14;
        PositionWindows2;
        {$I+}writeln(output, 'The first time you run Terminate you must install COUNTRY in CONFIG.SYS.'); {$I-}
        {$I+}writeln(output, 'A lot of the setup information is taken from COUNTRY.SYS, just install'); {$I-}
        {$I+}writeln(output, 'in your CONFIG.SYS, boot, run Terminate once, remove CONNTRY again, boot.'); {$I-}
        {$I+}writeln(output, 'Remember COUNTRY does not take up any memory in your computer, but just'); {$I-}
        {$I+}writeln(output, 'replaces the currency, decimalpoints, time-seperators etc.'); {$I-}
        {$I+}writeln(output, 'Terminate will determine which international dialprefixes depending on the'); {$I-}
        {$I+}writeln(output, 'country code, that is another reason, why this is so important.'); {$I-}
        {$I+}writeln(output, #10'Example for Denmark in CONFIG.SYS:'); {$I-}
        {$I+}writeln(output, #10'COUNTRY = 45,,C:\DOS\COUNTRY.SYS'); {$I-}
        {$I+}writeln(output, #10'45 is the Country code the same as your country dial code'); {$I-}
        {$I+}writeln(output, 'If you do not know your country code, look at the next page'); {$I-}
        {$I+}writeln(output, 'or in a phonebook directory, press any key.'); {$I-}
        {$I+}writeln(output, 'NOTE: New Zealand should use 61 in CONFIG.SYS'); {$I-}
        ReadKeyCode;
        DialogsUpdate;
        RunWindows3;
        halt;
      end;
    end;
    TransEdUpdate3(1);
    OpenWindow(2, 6, 56, 20, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' New configuration ');
    UserFlag50 := UserFlag9;
    WriteAt(2, 2, 'Welcome to Terminate, the final terminal program');
    WriteAt(2, 5, 'Defaults have been generated');
    WriteAt(2, 10, 'Please do not get confused over all the commands,');
    WriteAt(2, 11, 'options, features, terms. Generally if you do not');
    WriteAt(2, 12, 'understand an option, do NOT change it.');
  end;
  for Val37 := 0 to 7 do begin
    Slot9[Temp9 + 1].v := InfoBufBuffer[Temp9];
    Slot31[Temp9 + 1].v := InfoBuf2Buffer[Temp9];
    Slot32[Temp9 + 1].v := InfoBuf3Buffer[Temp9];
  end;
  if StarFlag28<>0 then begin
    OpenWindow(1, 1, ScreenCols, ScreenRows, 7, 7, 0, 0, 0, '');        { Save the screen for the dialogue. }
    RunWindows4;
    UserFlag50 := 7;
    WriteAt(1, 1, 'Some PS/2 machines will hang if you try to access a comport that does not exist');
    WriteAt(1, 2, 'If your PS/2 machine hangs, remove TERMINAT.CFG or use the commandline switch');
    WriteAt(1, 3, '/CONFIG.    Type ''TERMINAT ?'' to see all commandline options.');
    WriteAt(1, 4, 'Read ERRORS.DOC if you have problems. A common problem for PS/2 owners is');
    WriteAt(1, 5, 'forgetting to exclude memory regions when using a memory manager.');
    WriteAt(1, 6, 'Try DEVICE = C:\QEMM\QEMM386.SYS RAM X=B000-FFFF and you will know if it''s QEMM!');
    UserFlag50 := 9;
    WriteAt(CentreCol - 24, ScreenRows - 9, '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹   ‹‹‹‹‹‹‹       ‹‹‹‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 8, '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹     ‹‹‹‹‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 7, '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹‹  ‹‹‹‹‹‹‹‹   ‹‹‹‹‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 6, '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹   ‹‹‹‹‹‹‹‹‹ ‹‹‹‹‹‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 5, '  ‹‹‹‹‹      ‹‹‹‹‹‹‹‹‹‹‹    ‹‹‹‹ ‹‹‹‹‹‹‹‹‹ ‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 4, '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹   ‹‹‹‹  ‹‹‹‹‹‹‹  ‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 3, '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹‹  ‹‹‹‹   ‹‹‹‹‹   ‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 2, '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹    ‹‹‹    ‹‹‹‹‹');
    WriteAt(CentreCol - 24, ScreenRows - 1, '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹   ‹‹‹‹‹     ‹     ‹‹‹‹‹');
    CallNum := ShowDialogs('IBM PS/2 detected, choose default setup for COM3 & COM4',
'COM3: $03E8,4,$0C  COM4: $02E8,3,$0B ', 'COM3: $3220,3,$0B  COM4: $3228,3,$0B ', 1, 1);
    if CallNum=2 then begin
      InfoNum6 := InfoNum;
      InfoFlag16Word := InfoNum2;
      InfoFlag14 := UartFlag;
      InfoFlag15 := InfoFlag2;
    end;
    CloseWindow;
  end;
  FormatInfoTextModem2;
  SetuFlag12 := 0;
  PhonNum2Count := 1048576030;
  if (GetXmsDrv=0) and (DetectEms=0) then begin
    SwapMode := 0;
  end else begin
    SwapMode := 1;
  end;
  SetuFlag14 := InfoFlag12;
  SetuFlag15 := 30;
  InfoBuf4View := #13;
  SetuTotal2 := 250000;
  FileFlag15 := 254;
  SetuFlag16 := 176;
  SetuFlag17 := 15;
  InfoFlag29 := 15;
  SetuNum := 64;
  UIFlag31View := '.';
  if InfoFlag6<>0 then begin
    UIFlag31View := chr(InfoFlag7);
  end;
  InfoFlag30View := ',';
  if InfoFlag4<>0 then begin
    InfoFlag30View := chr(InfoFlag5);
  end;
  DialFlag12View := '-';
  if InfoFlag8<>0 then begin
    DialFlag12View := chr(InfoFlag9);
  end;
  ZoneFlagView := ':';
  if InfoFlag10<>0 then begin
    ZoneFlagView := chr(InfoFlag11);
  end;
  CallFlag3 := 196;
  UITotal2 := -1;
  InfoTotal9 := -1;
  SetuFlag22 := 1;
  SetuFlag23 := 3;
  SetuFlag24 := 1;
  SetuFlag25 := 3;
  InfoArea19 := 'Help';
  InfoArea20 := '@HELP';
  InfoArea21 := 'Robo';
  InfoArea22 := 'C:\ROBOMAIL\ROBOMAIL.EXE !M !CD !E';
  InfoArea23 := 'Qwk';
  InfoArea24 := 'C:\XPRESS\XPREAD !M';
  InfoArea25 := 'Vira';
  InfoArea26 := 'SCAN C: !M';
  InfoArea27 := 'Edit';
  InfoArea28 := 'Q !M';
  InfoArea29 := 'Echo';
  InfoArea30 := 'ECHO %COMSPEC% %DIRCMD% %PATH% !W';
  InfoArea31 := 'VPic';
  InfoArea32 := 'VPIC !F !M';
  InfoArea33 := 'Pack';
  InfoArea34 := 'SHEZ !F !M';
  InfoArea35 := 'Salv';
  InfoArea36 := 'SALVAGE';
  InfoArea37 := 'NCD';
  InfoArea38 := 'NCD !M';
  InfoArea39 := 'DIR /w|more !W';
  InfoArea40 := 'Q !D\!F !D2\!F2 !M';
  InfoFlag31View := 'ATZ^M';
  InfoArea41 := 'ATZ^M~~~AT S7=60 S0=0 V1 X4^M';
  InfoBuf5View := 'AT&C1&D2S0=0S7=60V1X4Z^M';
  for CallNum := 1 to 4 do begin
    DialArea29Buffer[CallNum] := 'ATDT';
  end;
  InfoTextUpdate2;
  for CallNum := 1 to 3 do begin
    ConfBuf7Buffer[CallNum] := '^M';
  end;
  DialArea29 := 'CONNECT';
  ModeArea4 := 'NO CARRIER';
  ModeArea5 := 'BUSY';
  ModeArea6 := 'VOICE';
  ModeArea7 := 'NO DIAL';
  ModeFlag6 := 100;
  ModeArea8 := '^M~~~+++~~~ATH0^M';
  ModeArea9 := 'RING^M';
  ModeArea10 := 'OK^M';
  DialArea30 := '^M~^M~';
  DialNum9Count := 131117;
  DialNum10 := 60;
  DialBuf2View := '~ATA^M';
  ModeArea11 := '~~~+++~~~';
  ModeArea12 := 'ATO^M';
  ModeFlag7 := 0;
  findfirst('DOWNLOAD\*.*', 63, SearchRec(ConfBuf9View));               { Start the directory search. }
  if DosStatus<>3 then begin
    for CallNum := 1 to 3 do begin
      ExtPBufBuffer[CallNum] := 'DOWNLOAD\';
    end;
    SetuFlag68View := 'DOWNLOAD\PICTURES\';
  end;
  for CallNum := 1 to 5 do begin
    Slot35[CallNum].v := 'DOWNLOAD\PICTURES\';
  end;
  InfoArea43 := '*.GIF';
  InfoArea44 := '*.PCX';
  InfoArea45 := '*.JPG';
  InfoArea46 := '*.GFB';
  InfoArea47 := '*.BMP';
  for CallNum := 6 to 16 do begin
    Slot35[CallNum].v := 'DOWNLOAD\';
  end;
  InfoArea48 := 'NODEDIFF.*';
  InfoArea49 := 'Z?-DIFF.*';
  InfoArea50 := '*MAIL';
  InfoArea51 := '*.QW?';
  InfoArea52 := '*.OP?';
  for CallNum := 12 to 14 do begin
    Slot35[CallNum].v := 'IN\';
  end;
  InfoArea53 := '*ARCHIVE';
  FileFlag17View := 'UPLOAD\';
  SetuArea := 'SCRIPT\';
  ExtPArea := 'PROTOCOL\';
  findfirst('CAPTURE\*.*', 63, SearchRec(ConfBuf9View));                { Start the directory search. }
  if DosStatus<>3 then begin
    SetuArea2 := 'CAPTURE\';
  end;
  SetuArea10 := 'TERMINAT.';
  DialArea31 := 'TERMINAT.LOG';
  findfirst('PHONE\*.*', 63, SearchRec(ConfBuf9View));
  if DosStatus<>3 then begin
    PhonArea2 := 'PHONE\';
  end;
  SetuArea4 := 'TERMINAT.SWP';
  findfirst('UTILS\*.*', 63, SearchRec(ConfBuf9View));
  if DosStatus<>3 then begin
    UtilFlag13View := 'UTILS\';
  end;
  assign(PhonStream, UtilFlag13View+'UPLOAD.TXT');
  reset(PhonStream);
  if ioresult<>0 then begin
    rewrite(PhonStream);
    if ioresult=0 then begin
      CallNum := 0;
      findfirst('GIVEAWAY\*.*', 32, SearchRec(ConfBuf9View));
      while (DosStatus=0) and (CallNum<20) do begin
        inc(CallNum);
        writeln(PhonStream, 'GIVEAWAY\'+FidoFlag28Text);
        findnext(SearchRec(ConfBuf9View));
      end;
      close(PhonStream);
      FidoNum3 := ioresult;
    end;
  end;
  findfirst('MANUAL\*.*', 63, SearchRec(ConfBuf9View));                 { Start the directory search. }
  if DosStatus<>3 then begin
    HelpFlag4View := 'MANUAL\';
  end;
  SetuArea7 := 'DANBBS.REP';
  findfirst(PhonArea2+'AVATAR.KBD', 32, SearchRec(ConfBuf9View));
  if DosStatus=2 then begin
    SetDialogs;
    assign(InfoArea8, PhonArea2+'AVATAR.KBD');
    rewrite(InfoArea8, 2000);
    if ioresult=0 then begin
      write(InfoArea8View, InfoFlag13);
      close(InfoArea8);
      FidoNum3 := ioresult;
    end;
  end;
  ProtFlag14 := 1;
  ProtFlag13 := 24;
  ProtFlag15 := 1;
  ProtFlag22 := 1;
  ProtFlag23 := 1;
  ProtFlag25 := 1;
  ProtArea := 'rz'#13'**'#24;
  ProtFlag28 := 1;
  ProtFlag29 := 4;
  ProtFlag30 := 10;
  for CallNum := 1 to 10 do begin
    Slot18[CallNum].v := 1;
  end;
  InfoFlag33 := 90;
  InfoFlag34 := 80;
  InfoFlag35 := 65;
  InfoFlag36 := 88;
  InfoFlag37 := 49;
  InfoFlag38 := 69;
  InfoFlag39 := 89;
  InfoFlag40 := 71;
  InfoFlag41 := 75;
  InfoFlag42 := 67;
  for CallNum := 11 to 22 do begin
    Slot16[CallNum].v := 1;
    Slot26[CallNum].v := 1;
    Slot34[CallNum].v := 1;
    Slot33[CallNum].v := 1;
  end;
  InfoArea56 := 'Puma/Mpt';
  InfoArea57 := 'Very fast and nice protocol';
  InfoArea58 := 'MPT.EXE';
  InfoArea60 := 'P!P S!B R !0';
  InfoArea59 := 'P!P S!B S';
  InfoFlag43 := 77;
  InfoFlag44 := 1;
  InfoArea61 := #22#8#22#8#22#13#22#8#22;
  InfoArea62 := 'BiModem';
  InfoArea63 := 'Upload/Download/chat at the same time';
  InfoArea64 := 'BIMODEM.COM';
  InfoArea66 := '/B!B /L!P!M';
  InfoArea65 := '/B!B /L!P!M';
  InfoFlag45 := 66;
  InfoArea67 := ' '#8' '#8' '#8' '#8' '#8' '#8' '#8' '#8;
  InfoArea68 := 'HSlink';
  InfoArea69 := 'Upload/Download at the same time';
  InfoArea70 := 'HSLINK.EXE';
  InfoArea72 := '-P!P -B!B -U!0 -O -R !M';
  InfoArea71 := '-P!P -B!B -U!0 -O -R !M';
  InfoFlag46 := 72;
  InfoFlag47 := 1;
  InfoArea73 := 'HS*'#2'R';
  InfoArea74 := 'Super Zmodem';
  InfoArea75 := 'Improved zmodem protocol';
  InfoArea76 := 'SZMODEM.EXE';
  InfoArea78 := 'PORT !P SPEED !B RZ /CFGPATH SZMODEM.CFG!M';
  InfoArea77 := 'PORT !P SPEED !B SZ /CFGPATH SZMODEM.CFG!M';
  InfoFlag48 := 83;
  InfoArea79 := 'Lynx';
  InfoArea80 := 'Another fast protocol';
  InfoArea81 := 'LYNX.EXE';
  InfoArea83 := 'R /!B /!P /R /S /H';
  InfoArea82 := 'S /!B /!P /R /S /H';
  InfoFlag49 := 76;
  InfoArea84 := 'vFAST';
  InfoArea85 := 'Very Fast protocol';
  InfoArea86 := 'VFAST.EXE';
  InfoArea88 := '!M -B!B -P!P -S';
  InfoArea87 := '!M -B!B -P!P -R';
  InfoFlag50 := 86;
  InfoArea89 := 'Jmodem';
  InfoArea90 := 'Fast protocol up to 8k blocks';
  InfoArea91 := 'JMODEM.EXE';
  InfoArea93 := 'R!P *.*';
  InfoArea92 := 'S!P ';
  InfoFlag51 := 74;
  InfoArea94 := 'Zmodem external';
  InfoArea95 := 'The immortal protocol';
  InfoArea96 := 'GSZ.EXE';
  InfoArea98 := 'handshake on port !P speed !B pB4096 rz -Z -m -rr';
  InfoArea97 := 'handshake on port !P speed !B sz';
  InfoFlag52 := 90;
  InfoFlag53 := 1;
  InfoArea99 := 'rz'#13'**'#24;
  InfoArea100 := 'Zmodem GIFLINK';
  InfoArea101 := 'View GIF pictures while transfering';
  InfoArea102 := 'GIFLINK.EXE';
  InfoArea104 := '-p!P -b!B rz -rg!M';
  InfoArea103 := '-p!P -b!B sz!M';
  InfoFlag54 := 73;
  InfoFlag55 := 0;
  InfoArea105 := 'rz'#13'**'#24;
  InfoArea106 := 'Smodem';
  InfoArea107 := 'Bi-directional with chat';
  InfoArea108 := 'SMODEM.EXE';
  InfoFlag57 := 0;
  InfoFlag56 := 0;
  InfoArea110 := '!M !E /r /p:!P /s:!B /d:!0';
  InfoArea109 := '!M !E /r /p:!P /s:!B /d:!0 /u';
  InfoFlag58 := 33;
  InfoFlag59 := 1;
  InfoArea111 := 'SMODEM'#24;
  InfoArea112 := 'HydraCom';
  InfoArea113 := 'Hydracom Bi-directional protocol';
  InfoArea114 := 'HYDRACOM.EXE';
  InfoArea116 := 'Port !P Speed !B Get !M';
  InfoArea115 := 'Port !P Speed !B Send !M';
  InfoFlag60 := 79;
  InfoFlag61 := 1;
  InfoArea117 := #24'cA\f5\a3'#24'a';
  InfoArea118 := 'IceZmodem';
  InfoArea119 := 'The cool Zmodem protocol';
  InfoArea120 := 'IZM.EXE';
  InfoBuf7View := '!0 Port !P Speed !B rz !M';
  InfoArea121 := 'Port !P Speed !B sz !M';
  InfoFlag62 := 67;
  InfoFlag63 := 1;
  InfoBuf8View := '*'#24'B00';
  ProtFlag32 := 1;
  ProtFlag33 := 1;
  UserFlag10 := 1;
  for CallNum := 1 to 16 do begin
    with PFields2(@ConfFlag35Buffer[CallNum])^ do begin
      Val := CallNumValue;
      if CallNum>12 then begin
        Val := 1;
      end;
      Val14 := 1;
      Val15 := 1;
      Val3 := 1;
      Val16 := 1;
      Val4 := 1;
    end;
  end;
  InfoFlag64 := 0;
  for CallNum := 1 to 6 do begin
    Slot37[CallNum].v := 'AVATAR';
  end;
  for CallNum := 7 to 8 do begin
    Slot37[CallNum].v := 'ANSI';
  end;
  InfoArea122 := 'VT52';
  InfoArea123 := 'VT102';
  InfoFlag65 := 0;
  InfoArea124 := 'TTY';
  for CallNum := 13 to 15 do begin
    Slot36[CallNum].v := 'User '+LongStr(CallNum - 12);
  end;
  InfoArea126 := 'PROCOM23';
  InfoArea125 := 'Procomm';
  InfoFlag66 := 10;
  InfoFlag67 := 0;
  InfoFlag68 := 0;
  UserArea6 := 'ATS0=0^M';
  UserArea9 := GetDialogs;
  UserArea8 := 'DOWNLOAD\';
  UserArea7 := 'UPLOAD\';
  UserFlag11 := 1;
  UserFlag12 := 1;
  HostFlag29 := 5;
  UserFlag13 := 1;
  InfoBuf10View := 'RCVFAX 2 /p:1 /r:0 /w:c:\terminat\fax';
  InfoArea127 := 'Doorway';
  InfoArea128 := 'UTILS\DOOR.BAT !P !B !M';
  InfoArea129 := 'Boot';
  InfoArea130 := 'UTILS\BOOTW.COM';
  InfoArea131 := 'Free';
  InfoFlag69 := 0;
  UserFlag14 := 50;
  UserFlag15 := 90;
  InfoArea132 := 'PLEASE ENTER YOUR FULL NAME';
  InfoArea133 := 'WHAT IS YOUR NAME';
  InfoArea134 := 'WHAT IS YOUR FIRST AND LAST NAME';
  InfoArea135 := 'WHAT IS YOUR FIRST NAME';
  InfoArea136 := 'ENTER YOUR FIRST AND LAST NAME';
  InfoArea137 := 'YOUR NAME';
  InfoArea138 := 'ENTER YOUR FULL NAME';
  InfoArea139 := 'USERNAME';
  InfoArea140 := 'NAME    :';
  InfoArea141 := 'USER ID:';
  InfoArea144 := 'PASSWORD';
  if InfoNum4=45 then begin
    InfoArea142 := 'HVAD HEDDER DU';
    InfoArea143 := 'INDTAST DIT NAVN';
    InfoArea145 := 'KODEORD';
  end;
  InfoArea146 := 'Escapes, Name, Password';
  InfoArea160 := '!E!W!N!P';
  InfoArea147 := 'Escapes, Name, Y, Password';
  InfoArea161 := '!E!W!NY!13!P';
  InfoArea148 := 'Escapes, Name, J, Password';
  InfoArea162 := '!E!W!NJ!13!P';
  InfoArea149 := 'Escapes, First, Last name, Password';
  InfoArea163 := '!E!W!F!L!P';
  InfoArea150 := 'Escapes, IEMSI';
  InfoArea164 := '!E';
  InfoArea151 := 'Name, Password';
  InfoArea165 := '!W!N!P';
  InfoArea152 := 'Name, Y, Password';
  InfoArea166 := '!W!NY!13!P';
  InfoArea153 := 'Name, J, Password';
  InfoArea167 := '!W!NJ!13!P';
  InfoArea154 := 'First name, Last name, Password';
  InfoArea168 := '!W!F!L!P';
  InfoArea155 := 'Disable autologin and IEMSI';
  InfoArea169 := '!I';
  InfoArea156 := '1 Escape, Name, Password';
  InfoArea170 := '!27!W!N!P';
  InfoArea157 := 'PCBoard (e.g. The Owl''s Nest)';
  InfoArea171 := '!13!D1!13!W!N!13!P';
  InfoArea158 := 'InfoNet World-Connect CompuServe';
  InfoArea172 := '!D3!13!13!13!D3C!13!D3CPS!13!W!N!P';
  InfoArea159 := 'InfoNet Euro-Connect CompuServe';
  InfoArea173 := '!D3!13!13!13!D3C!13!D3CSF!13!W!N!P';
  KeysFlag16 := 1;
  KeysFlag17 := 1;
  UserFlag25 := 10;
  InfoBuf11View := GetCountry5(InfoNum7);
  InfoFlag70 := 0;
  randomize;
  InfoFlag72 := 1;
  InfoNum8Count := 7274732;
  InfoNum9 := 9999;
  InfoArea175 := 'Guest';
  InfoArea176 := 'Guest';
  InfoArea177 := 'Terminat';
  InfoArea178 := 'Terminat';
  if InfoNum4=49 then begin
    InfoArea179 := 'Gast';
    InfoArea180 := 'Gast';
  end;
  SetuNum4 := GetCountry7(InfoNum4);
  for CallNum := 1 to 10 do begin
    with TFields3(UserBuf5Buffer2[CallNum]) do begin
      Num6 := SetuNum4;
      Val17 := 1;
      Val18 := 1;
      Val19 := 1;
      Val20 := 1;
      Val21 := 1;
      Val22 := 1;
      Val23 := 1;
      Val24 := 1;
      Val25 := 1;
    end;
  end;
  InfoFlag73 := 0;
  InfoFlag74 := 0;
  FidoFlag12 := 1;
  HostArea2 := 'TERMINAT.CST';
  HostArea3 := 'ALTERNA1.CST';
  HostArea4 := 'ALTERNA2.CST';
  findfirst(HostArea2, 32, SearchRec(ConfBuf9View));                    { Start the directory search. }
  if DosStatus<>0 then begin
    findfirst(UtilFlag13View+HostArea2, 32, SearchRec(ConfBuf9View));
    if DosStatus<>0 then begin
      FidoFlag12 := 0;
    end;
  end;
  FidoFlag13 := 1;
  FidoFlag14 := 1;
  if InfoNum4=972 then begin
    CallArea := 'á"ô';
  end else begin
    CallArea := CpuPArea2;
  end;
  HostFlag31 := CpuPFlag13;
  HostArea5 := 'USD';
  HostTotal3 := 0;
  ExtPArea2 := 'TERMINAT.ASC';
  InfoArea194 := 'SEARCHER.TXT';
  InfoArea195 := 'CARRIERS.TXT';
  InfoArea196 := 'ATDT';
  PhonFlag17Word := 15;
  SetuArea11 := 'PKZIP -m -3 !M';
  SetuArea12 := 'PKUNZIP !M';
  DialBuf3View := UtilFlag13View+'TERMINAT.HIS';
  for CallNum := 1 to 8 do begin
    with TFields4(UserBuf11Buffer[CallNum]) do begin
      Val26 := 1;
      Val27 := 1;
      Val28 := 1;
    end;
  end;
  InfoArea185 := 'DAN BBS';
  InfoArea186 := '43623990';
  if InfoNum4<>45 then begin
    InfoFlag76 := 0;
    InfoFlag75 := 6;
    InfoArea186 := '45 43623990';
  end;
  FidoFlag15 := 1;
  UserFlag33 := 1;
  FidoFlag21 := 1;
  EmsiFlag5 := 1;
  FidoFlag22 := 1;
  UserArea11 := 'IN\';
  NodeArea2 := 'OUT\ZONE\';
  InfoArea187 := UtilFlag13View+'NODELIST.*';
  if InfoNum7=45 then begin
    InfoBuf12View := 'DK-POINT.LST';
  end;
  UserArea12 := 'PASSWORD.TXT';
  InfoTextUpdate;
  for CallNum := 1 to 10 do begin
    Slot38[CallNum].v := 1;
    Slot39[CallNum].v := 100;
  end;
  UserFlag36 := 1;
  FidoFlag16 := 3;
  UserArea13 := 'TMAIL\TM.EXE !M !E';
  UserArea14 := 'TMAIL\TM.EXE /TOSS !M !E';
  UserArea15 := 'TMAIL\TM.EXE /SCAN !M !E';
  FidoArea := '2:236/111';
  FileArea4 := 'DANHOME.EXE';
  PhonFlag19 := 1;
  PhonFlag20 := 24;
  PhonFlag21 := 26;
  PhonFlag22 := 33;
  PhonFlag23 := 35;
  PhonFlag24 := 39;
  PhonFlag25 := 49;
  PhonFlag26 := 79;
  PhonFlag27 := 81;
  PhonFlag28 := 108;
  FaxSFlag := 9;
  FaxSFlag3 := 1;
  FaxSTotal := 9600;
  FaxSFlag4 := 48;
  FaxRArea3 := 'TERMINATE';
  FaxSFlag6 := 1;
  FaxRFlag15 := 3;
  FaxDNum4Count := 113246268;
  FaxSFlag8 := 0;
  FaxSNum3 := 60;
  FaxSFlag7 := 0;
  case StarFlag5 of
    1: begin
      ImpoFlag8Text := ' LITE';
    end;
    2: begin
      ImpoFlag8Text := ' PLUS';
    end;
    else begin
      ImpoFlag8 := 0;
    end;
  end;
  FaxSArea := 'Page $P of $N, Via Terminate'+ImpoFlag8Text+' $V:  $D  $T,  Sender:  $I';
  findfirst('FAX\*.*', 63, SearchRec(ConfBuf9View));                    { Start the directory search. }
  if DosStatus<>3 then begin
    FaxCArea5 := 'FAX\';
  end;
  findfirst('FAX\IN\*.*', 63, SearchRec(ConfBuf9View));
  if DosStatus<>3 then begin
    FaxRArea4 := 'FAX\IN\';
  end;
  findfirst('FAX\OUT\*.*', 63, SearchRec(ConfBuf9View));
  if DosStatus<>3 then begin
    FaxSArea2 := 'FAX\OUT\';
  end;
  if (InfoNum3=850) or (InfoNum3=857) or (InfoNum3=860) or (InfoNum3=863) or (InfoNum3=865) then begin
    InfoArea197 := 'T-'+LongStr(InfoNum3)+'.FNT';
  end else begin
    InfoArea197 := 'T-437.FNT';
  end;
  if InfoNum7=90 then begin
    InfoArea197 := 'T-857.FNT';
  end;
  FaxSFlag11 := 0;
  FaxSArea3 := 'LOGO.PCX';
  FaxRArea5 := 'COVER.TXT';
  FaxRArea6 := 'TERMINAT';
  FaxCArea2 := 'MULTI.LST';
  FaxCArea3 := 'MULTIFAX.TXT';
  FaxCArea4 := 'COVER.TXT';
  FaxCNum18 := 60;
  FaxRFlag17 := 1;
  FaxRArea7 := 'PRN';
  FaxRFlag18 := 1;
  FaxRFlag19 := 0;
  FaxRFlag20 := 0;
  FaxRFlag21 := 1;
  SetuFlag77 := 1;
  HostFlag35 := 1;
  HostFlag36 := 1;
  HostFlag37 := 1;
  PortFlag2 := 1;
  PortFlag3 := 1;
  SetuFlag78 := 1;
  SetuFlag79 := 1;
  SetuFlag80 := 1;
  SetuFlag81 := 1;
  SetuFlag82 := 1;
  SetuFlag83 := 1;
  ModeFlag9 := 1;
  SetuFlag84 := 1;
  SetuFlag85 := 1;
  ProtFlag34 := 1;
  ProtFlag35 := 1;
  ProtFlag36 := 1;
  ProtFlag37 := 1;
  ProtFlag38 := 1;
  ProtFlag39 := 1;
  UserFlag39 := 1;
  UserFlag40 := 1;
  UserFlag41 := 1;
  UserFlag42 := 1;
  UserFlag43 := 1;
  UserFlag44 := 1;
  UserFlag45 := 1;
  UserFlag46 := 1;
  UserFlag47 := 2;
  UserFlag48 := 1;
  UserFlag49 := 1;
  HostFlag38 := 1;
  CallFlag4 := 1;
  CallFlag5 := 1;
  PhonFlag31 := 1;
  CallFlag6 := 1;
  PhonFlag32 := 1;
  FidoFlag23 := 1;
  FidoFlag24 := 1;
  UIFlag34 := 1;
  UIFlag35 := 1;
  UIFlag36 := 1;
  FaxRFlag22 := 1;
  FaxRFlag23 := 1;
  FaxCFlag2 := 1;
  FileFlag31 := 1;
  FaxSFlag12 := 1;
  FaxSFlag13 := 1;
  FaxSFlag14 := 1;
  UtilFlag22 := 1;
  InfoFlag80 := 1;
  UIFlag37 := 1;
  FileFlag20 := 1;
  FileFlag21 := 1;
  FileFlag22 := 0;
  FileFlag24View := '\';
  InfoFlag79View := '\';
  FileTotal := 1000000;
  FileFlag28 := 1;
  ZonePosn := -1;
  IemsNum := 21914;
  FileArea6 := 'FILELIST\';
  mkdir('FILELIST');
  FidoNum3 := ioresult;
  if Val30<>0 then begin
    DialFlag13 := 0;
    SetuFlag56 := 1;
    XferFlag8 := 1;
    InfoFlag3 := 1;
    SetuFlag26 := 0;
    ZmodFlag4 := 0;
    HostFlag42 := 0;
    DirectVideo := 1;
    HostFlag19 := 1;
    EngFlag6 := 1;
    HostFlag17 := 1;
    StarFlag3 := 1;
    SetuFlag54 := 1;
    DialFlag11 := 0;
    FileFlag23 := 0;
    FileFlag15 := 42;
    RunWindows3;
    ShowTermUtil4;
    TermLogoCopyData(CentreCol - 25, (ScreenRows shr 1) - 2);
    TermLogoCopyData(CentreCol + 5, (ScreenRows shr 1) - 2);
    UserFlag50 := 7;
    WriteAt(1, 1, 'We hope that Terminate will be your eyes to the world. Read next lines');
    WriteAt(1, 2, 'To make things a little easier for you to setup, everything is allready');
    WriteAt(1, 3, 'changed to best performance. Terminate has been developed together with');
    WriteAt(1, 4, 'several blind people, who all have got the changes that they requested.');
    WriteAt(1, 5, 'Please if you have any suggestions that particular can help blind people');
    WriteAt(1, 6, 'send a letter to us at once, so it can be included at soon as possible.');
    WriteAt(1, 7, 'SerWiz Comm, the worldwide distributor of Terminate. Press any key to continue');
    MoveCursor(1, 1);
    ReadKeyCode;
    ScanWinPick2;
    CloseTermUtil;
    if (ShowDialogs(PadRight('Color palette', 70), 'Blind palette or press cursor down',
'Monochrome palette or press cursor up', 1, 1))=1 then begin
      TransEdUpdate4(14);
    end else begin
      TransEdUpdate4(8);
    end;
    TimeTermUtil4('REMEMBER TO READ DOCS\BLIND.DOC before you start', 30, 1);
  end;
  InfoArea54 := 'Q.EXE !M!E';
  InfoFlag32View := '-N@LINE';
  InfoArea55 := '@LIST';
  if Arg=0 then begin
    findfirst('LANGUAGE\TERMINAT.HLP', 32, SearchRec(ConfBuf9View));    { Start the directory search. }
    if DosStatus=0 then begin
      ImpoFlag8Text := 'Local language';
      assign(PhonStream, 'LANGUAGE\LANGUAGE.TXT');
      reset(PhonStream);
      if ioresult=0 then begin
        {$I+}read(PhonStream, ImpoFlag8Text); {$I-}
        {$I+}close(PhonStream); {$I-}
        ImpoFlag8Text := copy(ImpoFlag8Text, 1, 25);
      end;
      if ShowDialogs('Language for online manuals', ImpoFlag8Text, 'English', 2, 1)=1 then begin
        HelpFlag4View := 'LANGUAGE\';
      end;
    end;
    ImpoFlag := 255;
    if pos('/NOIMPORT ', StarArea2)=0 then begin
      ImportPBReadBlockPassword;
    end;
    if Arg=0 then begin
      CallNum := 0;
      ImpoFlag8Text := fsearch('Q.EXE', getenv('PATH'));
      if ImpoFlag8<>0 then begin
        inc(CallNum);
        HostBuf3Buffer[CallNum] := ImpoFlag8Text;
      end;
      ImpoFlag8Text := fsearch('EDIT.COM', getenv('PATH'));
      if ImpoFlag8<>0 then begin
        inc(CallNum);
        HostBuf3Buffer[CallNum] := ImpoFlag8Text;
      end;
      ImpoFlag8Text := fsearch('NCEDIT.EXE', getenv('PATH'));
      if ImpoFlag8<>0 then begin
        inc(CallNum);
        HostBuf3Buffer[CallNum] := ImpoFlag8Text;
      end;
      if CallNum>0 then begin
        for SetuNum4 := 1 to CallNum do begin
          HostBuf3Buffer[CallNum] := fexpand(HostBuf3Buffer[CallNum]);
        end;
        ImpoFlag8Text := '           Select ASCII editor for editing DOS text files           ';
        SetuNum4 := CallNum;
        if CallNum=1 then begin
          InfoArea54 := InfoArea198;
        end else begin
          if CallNum=2 then begin
            CallNum := ShowDialogs(ImpoFlag8Text, InfoArea198, HostFlag41View, 1, 1);
            InfoArea54 := HostBuf3Buffer[CallNum];
          end else begin
            if CallNum=3 then begin
              CallNum := ShowDialogs2(ImpoFlag8Text, InfoArea198, HostFlag41View, InfoArea199, 1, 1);
              InfoArea54 := HostBuf3Buffer[CallNum];
            end;
          end;
        end;
        if pos('Q.EXE', InfoArea54)=0 then begin
          InfoFlag32 := 0;
        end;
        InfoArea54 := InfoArea54+' !E!M';
      end;
      CallNum := 0;
      ImpoFlag8Text := fsearch('LIST.COM', getenv('PATH'));
      if ImpoFlag8<>0 then begin
        inc(CallNum);
        HostBuf3Buffer[CallNum] := ImpoFlag8Text;
      end;
      ImpoFlag8Text := fsearch('WPVIEW.EXE', getenv('PATH'));
      if ImpoFlag8<>0 then begin
        inc(CallNum);
        HostBuf3Buffer[CallNum] := ImpoFlag8Text;
      end;
      if CallNum>0 then begin
        for SetuNum4 := 1 to CallNum do begin
          HostBuf3Buffer[CallNum] := fexpand(HostBuf3Buffer[CallNum]);
        end;
        ImpoFlag8Text := '           Select file viewer                                       ';
        SetuNum4 := CallNum;
        if CallNum=1 then begin
          InfoArea55 := InfoArea198;
        end else begin
          if CallNum=2 then begin
            CallNum := ShowDialogs(ImpoFlag8Text, InfoArea198, HostFlag41View, 1, 1);
            InfoArea55 := HostBuf3Buffer[CallNum];
          end else begin
            if CallNum=3 then begin
              CallNum := ShowDialogs2(ImpoFlag8Text, InfoArea198, HostFlag41View, InfoArea199, 1, 1);
              InfoArea55 := HostBuf3Buffer[CallNum];
            end;
          end;
        end;
        InfoArea55 := InfoArea55+' !M!E';
      end;
    end;
    if (ImpoFlag=255) or (ImpoFlag<1) or (ImpoFlag>10) then begin
      ImpoFlag := 1;
      FidoFlag25 := 0;
      if ShowDialogs('Default device installation       ', 'Autodetect modem on port COM1-COM4',
'Select device manually', 1, 0)=1 then begin
        FidoFlag25 := RunInfoText;
      end;
      if FidoFlag25=0 then begin
        ShowConfigDevice(ScreenCols - 31, ImpoFlag);
      end;
      if LastKey<>65535 then begin
        ShowConfigBaud(60, ImpoFlagBuffer[ImpoFlag], 1);
      end;
    end;
    InfoArea17 := 'Async Modem COM2 7E1';
    InfoFlag25 := Slot7[ImpoFlag].v;
    InfoTotal7 := Slot10[ImpoFlag].v;
    InfoFlag26 := 7;
    InfoFlag27 := 69;
    InfoArea18 := 'Fax device';
    InfoFlag28 := Slot7[ImpoFlag].v;
    InfoTotal8 := 19200;
    FileNum18 := Slot10[ImpoFlag].v div 10;
    repeat
      ShowTermUtil2(InfoArea174, 'Name to use at logins', 30, ConfBuf2View);
      InfoArea174 := TrimRight(InfoArea174);
      if InfoArea174Value<>0 then begin
        InfoArea198 := GetStrUtil4(InfoArea174);
        HostFlag41View := InfoArea174;
        InfoArea199 := UpperString(InfoArea174);
        InfoArea200 := LowerString(InfoArea174);
        if ShowDialogs5('Select name style, ESC to edit', InfoArea198, HostFlag41View, InfoArea199, InfoArea200, 0, 1)=0
  then begin
          InfoArea174Value := 0;
        end;
      end;
    until InfoArea174Value<>0;
    ImpoFlag8Text := InfoBuf11View;
    repeat
      ShowTermUtil2(InfoBuf11View, 'City / State / Country', 40, ConfBuf2View);
      if ImpoFlag8Text=InfoBuf11View then begin
        TimeTermUtil4('PLEASE enter CITY,STATE or CITY,COUNTRY', 25, 1);
      end;
    until ImpoFlag8Text<>InfoBuf11View;
    repeat
      ShowTermUtil2(InfoFlag70View, 'Your phone numbers (voice, data, fax)', 40, ConfBuf2View);
    until InfoFlag70<>0;
    InfoTextAssignFileLog('AVATAR.KBD', '', '', '', '', '');
    InfoArea198 := '@';
    HostFlag41 := 0;
    LastKey := ShowTermUtil2(InfoArea198, 'Internet address, RETURN=None/Accept (example: bobo@diku.dk)', 70,
  ConfBuf2View);
    if InfoArea198<>'@' then begin
      InfoArea181 := copy(InfoArea198, 1, 30);
      LastKey := ShowTermUtil2(HostFlag41View, 'Internet password', 70, ConfBuf2View);
      InfoArea182 := copy(HostFlag41View, 1, 24);
    end;
    InfoArea199 := ',';
    InfoArea200Value := 0;
    LastKey := ShowTermUtil2(InfoArea199, 'CompuServe address, RETURN=None/Accept (example: 100332,3335)', 70,
  ConfBuf2View);
    if InfoArea199<>',' then begin
      InfoArea183 := copy(InfoArea199, 1, 30);
      LastKey := ShowTermUtil2(InfoArea200, 'CompuServe password', 70, ConfBuf2View);
      InfoArea184 := copy(InfoArea200, 1, 24);
    end;
    FidoArea3 := FormatTermUtil3(FidoNum2View);
    LastKey := ShowTermUtil2(FidoArea3, 'Fidonet-style address, RETURN=None/Accept (example: 2:236/111.9999)', 70,
  ConfBuf2View);
    TermUtilClearBuffer2(FidoArea3, FidoNum2Value);
    if (InfoArea198<>'@') or (HostFlag41View<>',') then begin
      InfoTextAssignFileLog('VT102.KBD', copy(InfoArea198, 1, 40), copy(HostFlag41View, 1, 40), copy(InfoArea199, 1, 40),
  copy(InfoArea200, 1, 40), copy(
FidoArea3, 1, 40));
    end;
    DialogsUpdate2;
    if InfoFlag77=0 then begin
      InfoFlag77View := 'V32';
      InfoArea190 := 'HST';
      InfoArea191 := 'V32B';
      InfoArea192 := 'H16';
      InfoArea193 := 'ZYX';
      InfoFlag78 := 0;
    end;
    ShowImportPB2;
    assign(PhonStream, 'TMAIL\TMAIL.CFG');
    assign(FidoArea2File, 'TMAIL\TMAIL.NEW');
    reset(PhonStream);
    if ioresult=0 then begin
      rewrite(FidoArea2File);
      if ioresult=0 then begin
        {$I+}while (byte(eof(PhonStream)))=0 do begin{$I-}
          {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
          if (UpperString(WordAt(ImpoFlag8Text, 1))='USER') and (WordAt(ImpoFlag8Text, 2)='1') then begin
            {$I+}writeln(FidoArea2File, ImpoFlag8Text); {$I-}
            {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
            {$I+}writeln(FidoArea2File, 'Name        '+InfoArea174); {$I-}
            {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
            FidoFlag30View := FidoNum2View;
            {$I+}writeln(FidoArea2File, 'Address     '+FormatTermUtil3(FidoFlag30View)); {$I-}
            {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
            FidoNum6 := 0;
            {$I+}writeln(FidoArea2File, 'Route-To    '+FormatTermUtil3(FidoFlag30View)); {$I-}
          end else begin
            if UpperString(WordAt(ImpoFlag8Text, 1))='EDITOR' then begin
              {$I+}writeln(FidoArea2File, 'Editor      '+WordAt(InfoArea54, 1)+' @FILE'); {$I-}
              {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
              ImpoFlag8Text := 'LineCommand';
              if InfoFlag32=0 then begin
                ImpoFlag8Text := '% '+ImpoFlag8Text;
              end else begin
                ImpoFlag8Text := ImpoFlag8Text+' '+InfoFlag32View;
              end;
              {$I+}writeln(FidoArea2File, ImpoFlag8Text); {$I-}
            end else begin
              if UpperString(WordAt(ImpoFlag8Text, 1))='VIEWER' then begin
                {$I+}writeln(FidoArea2File, 'Viewer      '+WordAt(InfoArea55, 1)); {$I-}
              end else begin
                if UpperString(WordAt(ImpoFlag8Text, 1))='REALTIME24' then begin
                  if MenuFlag<>0 then begin
                    {$I+}writeln(FidoArea2File, ImpoFlag8Text); {$I-}
                  end else begin
                    {$I+}writeln(FidoArea2File, '% RealTime24'); {$I-}
                  end;
                end else begin
                  {$I+}writeln(FidoArea2File, ImpoFlag8Text); {$I-}
                end;
              end;
            end;
          end;
        end;
        close(FidoArea2File);
        FidoNum3 := ioresult;
      end;
      close(PhonStream);
      FidoNum3 := ioresult;
      if FidoNum3=0 then begin
        erase(PhonStreamView);
        rename(FidoArea2, 'TMAIL\TMAIL.CFG');
        FidoNum3 := ioresult;
      end;
    end;
    InfoArea55 := '@LIST';
    UserFlag2 := 0;
    InfoFlag71View := 'Secret';
    repeat
      ShowTermUtil2(InfoFlag71View, 'Default password', 24, ConfBuf2View);
    until (DialogsAllocBufferPassword(InfoFlag71View, 24)<>0) and (InfoFlag71<>0);
    UserFlag2 := 1;
    FidoBuf3View := GetStrUtil13(InfoArea174, 666);
    CloseWindow;
    RunWindows3;
  end else begin
    ImpoFlag := 1;
    assign(StarArea, 'UPGRADE.CFG');
  end;
  TermUtilAssignFile3(0);
end;
end.
