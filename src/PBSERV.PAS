{ Phonebook entry service types. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit PbServ;
interface
uses Imports;
procedure PbServUpdatePbServ4;
procedure PbServUpdatePbServ2;
procedure PbServUpdatePbServ5;
procedure PbServUpdateModem2;
procedure PbServClearPbServ;
procedure PbServCloseClose3(Arg7: TStr12; Arg8: TStr40; Arg9: TStr40; Arg10: TStr40; Arg4: TStr40; Arg3: TStr40);
function PbServGetPbServ: boolean;
procedure PbServWriteName2(Arg3: byte);
implementation

{ Update PbSeArea384, PbSeArea385. }
procedure PbServUpdatePbServ4;

begin
  PbSeArea384 := LongStr(PbSeArea57)+'-';
  if PbSeArea57Value in [1] then begin
    PbSeArea385 := '1-';
  end else if PbSeArea57Value in [31..32, 39, 44, 46, 49, 61, 64] then begin
    PbSeArea385 := '0';
  end else if PbSeArea57=351 then begin
    PbSeArea385 := '0';
  end else if PbSeArea57=358 then begin
    PbSeArea385 := '9';
  end;
end;


{ Update FidoArea18, UserArea12, PbSeArea93. }
procedure PbServUpdatePbServ2;
var
  Value: TByteArray1;

begin
  if PbSeArea57=44 then begin
    FidoArea18 := ConfirmChoice('Do you use Mercury/ACC/Colt for international and long distance calls', 0, 0);
    if FidoArea18 then begin
      UserArea12 := ord(DialogsGetDialogs24('Which service do you use          ', 'Mercury  131 Pincode service',
    'Mercury  132 Residential service', 'ACC 1601 service', 'Colt 1690 service', 'None of these', 0, 5));
      if UserArea12Ch in [#1..#2] then begin
        PbSeArea93 := 'Mercury';
        PbSeArea94 := PbSeArea94+' 132 ';
        PbSeArea95 := 'Mercury';
        PbFiArea2 := '0000000000';
        { Check the keyboard input. }
        LastKey := TermKeysGetTermKeys30(PbFiArea2, 'Pincode', 16, SetuArea);
        PbSeArea96 := PbSeArea96+' 131,'+PbFiArea2+' ';
        PbSeArea386 := ' 131,'+PbFiArea2+' ';
      end else if UserArea12=3 then begin
        PbSeArea93 := 'ACC';
        PbSeArea94 := PbSeArea94+' 1601 ';
        PbSeArea386 := ' 1601 ';
      end else if UserArea12=4 then begin
        PbSeArea93 := 'Colt';
        PbSeArea94 := PbSeArea94+' 1690 ';
        PbSeArea386 := ' 1690 ';
      end;
    end;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


{ Update SetuArea40, SetuArea41, ExtPArea38. }
procedure PbServUpdatePbServ5;

begin
  SetuArea40 := 0;
  SetuArea41 := 0;
  ExtPArea38 := 1;
  EngArea52 := true;
  SetuArea42 := 1;
  SetuArea43 := 0;
  SetuArea44 := 0;
  SetuArea45 := 1;
  SetuArea46 := 1;
  StarArea44 := 1;
  SetuArea47 := 0;
  SetuArea48 := 0;
  SetuArea49 := 0;
  SetuArea50 := 1;
  SetuArea51 := 0;
  DialArea39 := 0;
  SetuArea52 := 1;
  SetuArea53 := 0;
  DialArea40 := 0;
  SetuArea54 := 0;
  SetuArea55 := 0;
  SetuArea56 := 0;
  SetuArea57 := 1;
  StarArea45 := 1;
  SetuArea58 := 1;
  SetuArea59 := 1;
  SetuArea60 := 1;
  SetuArea61 := 0;
  SetuArea62 := 1;
  SetuArea63 := 1;
  SetuArea64 := true;
  SetuArea65 := true;
  SetuArea66 := 0;
  SetuArea67 := 0;
  EngArea53 := 0;
  SetuArea68 := 0;
  SetuArea69 := 0;
  PbSeArea82 := 1;
  SetuArea70 := 1;
  SetuArea71 := 0;
  SetuArea72 := 0;
  SetuArea73 := 0;
  SetuArea74 := true;
  SetuArea75 := true;
  SetuArea76 := true;
  SetuArea77 := 1;
  SetuArea78 := 0;
  SetuArea79 := ScrArea5>=6;
  SetuArea80 := 1;
  FidoArea33 := 1;
  SetuArea81 := 1;
  SetuArea82 := 0;
  SetuArea83 := 1;
  FileArea30 := 1;
  PbSeArea83 := true;
  SetuArea84 := 1;
  SetuArea85 := 1;
  IemsArea12 := 0;
  SetuArea86 := 1;
end;


{ Update ImpoArea4, CallArea4, FieldValue. }
procedure PbServUpdateModem2;

begin
  ImpoArea4 := chr(1);
  for CallArea4 := 1 to 10 do begin
    with PView(@CnstArea39View[CallArea4].a)^ do begin
      FieldValue := 1;
      FieldValue2 := 1;
      FieldCount := 19200;
      FieldValue3 := 1;
      FieldValue4 := 8;
      FieldValue5 := 1;
      FieldValue6 := 78;
      FieldCount2 := 268437504;
      FieldValue7 := 1;
      FieldValue8 := 8;
      FieldValue9 := 2;
      FieldValue10 := 128;
      FieldValue11 := 1;
      FieldData := 'SITES';
      FieldValue12 := 1;
      FieldValue13 := 1;
    end;
  end;
  for CallArea4 := 1 to 4 do begin
    CnstAreaView[CallArea4].a := 'Async Modem COM'+LongStr(CallArea4)+' 8N1';
    CnstArea5View[CallArea4].a := CallArea4Ch;
  end;
  PbSeArea24 := 5;
  PbSeArea25 := 1;
  PbSeArea26 := 'ISDN CAPI 1.1';
  PbSeArea27 := 64000;
  PbSeArea28 := 671096832;
  PbSeArea29 := 0;
  PbSeArea30 := 3;
  PbSeArea31 := 1;
  PbSeArea32 := 'ISDN-device (cFos)';
  PbSeArea33 := 64000;
  PbSeArea35 := 134221824;
  PbSeArea36 := 0;
  PbSeArea34 := 0;
  PbSeArea37 := 3;
  PbSeArea38 := 1;
  PbSeArea39 := 'Fossil';
  PbSeArea40 := 38400;
  PbSeArea41 := 134221824;
  PbSeArea42 := 0;
  PbSeArea43 := 2;
  PbSeArea44 := chr(1);
  PbSeArea45 := 'Interrupt 14h';
  PbSeArea47 := 134219776;
  PbSeArea46 := 9600;
  PbSeArea49 := 'Fax device';
  PbSeArea48 := CnstArea5View[ord(ImpoArea4)].a;
  PbSeArea50 := 19200;
  PbSeArea52 := 'Async Modem COM2 7E1';
  PbSeArea51 := CnstArea5View[ord(ImpoArea4)].a;
  PbSeArea53 := ImpoArea4View[ord(ImpoArea4)].a;
  PbSeArea54 := 7;
  PbSeArea55 := 69;
  ProtArea44 := 1;
end;


{ Fill the buffer at PbSeArea224. }
procedure PbServClearPbServ;

begin
  fillchar(PbSeArea224, 39, 0);                                       { Initialise the work area. }
  ModeArea51 := chr(1);
  PbSeArea224 := 1;
  for CallArea4 := 1 to 8 do begin
    with PView2(@CnstArea9View[CallArea4].a)^ do begin
      FieldCh := CallArea4Ch;
      FieldData2 := 'ANSI';
      FieldValue14 := 7;
      FieldValue15 := 1;
      FieldValue16 := 1;
      FieldValue17 := 1;
      FieldValue18 := 1;
      FieldValue19 := 1;
      FieldValue20 := 1;
    end;
    HostArea62View[CallArea4].a := 1;
  end;
  PbSeArea225 := 1;
  PbSeArea226 := 7;
  PbSeArea227 := 0;
  PbSeArea228 := 1;
  for CallArea4 := 3 to 8 do begin
    CnstArea40View[CallArea4].a := 'AVATAR';
    CnstArea41View[CallArea4].a := 3;
  end;
  PbSeArea229 := 1;
  PbSeArea230 := 9;
  PbSeArea231 := 'VT52';
  PbSeArea233 := 23;
  PbSeArea236 := 0;
  PbSeArea234 := 1;
  PbSeArea235 := 1;
  PbSeArea232 := 1;
  PbSeArea237 := 1;
  PbSeArea238 := 10;
  PbSeArea239 := 'Strict';
  PbSeArea240 := 'VT100';
  PbSeArea241 := 1;
  PbSeArea242 := 23;
  PbSeArea243 := 1;
  PbSeArea244 := 1;
  PbSeArea245 := 1;
  PbSeArea246 := 1;
  PbSeArea247 := 10;
  PbSeArea248 := 'Relaxed';
  PbSeArea249 := 'VT100';
  PbSeArea250 := 1;
  PbSeArea251 := 23;
  PbSeArea254 := 1;
  PbSeArea252 := 1;
  PbSeArea253 := 1;
  PbSeArea255 := 1;
  PbSeArea256 := 1;
  PbSeArea257 := 11;
  PbSeArea258 := 'Strict';
  PbSeArea259 := 'VT220';
  PbSeArea260 := 1;
  PbSeArea261 := 23;
  PbSeArea262 := 1;
  PbSeArea263 := 1;
  PbSeArea265 := 1;
  PbSeArea264 := 3;
  PbSeArea266 := 1;
  PbSeArea267 := 11;
  PbSeArea268 := 'Relaxed';
  PbSeArea269 := 'VT220';
  PbSeArea270 := 1;
  PbSeArea271 := 23;
  PbSeArea275 := 1;
  PbSeArea272 := 1;
  PbSeArea273 := 1;
  PbSeArea276 := 1;
  PbSeArea274 := 3;
  PbSeArea277 := 12;
  PbSeArea278 := 'TTY';
  PbSeArea279 := 1;
  PbSeArea280 := 112;
  PbSeArea282 := 0;
  PbSeArea281 := 1;
  PbSeArea282 := 1;
  PbSeArea283 := 1;
  PbSeArea284 := 1;
  PbSeArea285 := 10;
  PbSeArea287 := 'PROCOM23';
  PbSeArea286 := 'Procomm';
  PbSeArea289 := 23;
  PbSeArea288 := 1;
  PbSeArea290 := 1;
  PbSeArea291 := 1;
  PbSeArea292 := 1;
  PbSeArea293 := 1;
  PbSeArea295 := 'IBMPC';
  PbSeArea294 := 'User';
  PbSeArea297 := 7;
  PbSeArea299 := 0;
  PbSeArea296 := 1;
  PbSeArea298 := 1;
  PbSeArea299 := 1;
  PbSeArea296 := 1;
  PbSeArea300 := 1;
  PbSeArea301 := 1;
  CfgArea5 := 'PRN';
  CfgArea2 := 1;
  CfgArea3 := 1;
  CfgArea4 := 'PRN';
end;


{ Associate a path with PbSeArea416. }
procedure PbServCloseClose3(Arg7: TStr12; Arg8: TStr40; Arg9: TStr40; Arg10: TStr40; Arg4: TStr40; Arg3: TStr40);

begin
  assign(PbSeArea416, PhonArea16+Arg7);                               { Associate the file with its DOS name. }
  reset(PbSeArea416, 2000);
  if ioresult<>0 then begin
    SetDialogs;
  end else begin
    read(PbSeArea416View, PbSeArea409);
    NodeArea8 := ioresult;
    close(PbSeArea416);
    NodeArea8 := ioresult;
  end;
  if SetuArea10=187 then begin
    for CallArea4 := 1 to 4 do begin
      { Extract the required part of the string. }
      CnstArea34View[CallArea4] := TrimRight(copy(GetKeyTables(ord(CallArea4Ch), 0)+'^M', 1, 40));
    end;
    CallArea4 := pos('/', PbSeArea410);
    if CallArea4<>0 then begin
      delete(PbSeArea410, CallArea4, 255);
    end;
    PbSeArea410 := TrimRight(PbSeArea410);
  end else begin
    if ImpoArea9<>0 then begin
      PbSeArea410 := copy(ImpoArea9View, 1, 38)+'^M';
    end;
    PbSeArea411 := PbSeArea353+'^M';
  end;
  if Arg8<>'@' then begin
    PbSeArea412 := Arg8+'^M';
    PbSeArea413 := Arg9+'^M';
  end;
  if Arg10<>'0,0' then begin
    PbSeArea414 := Arg10+'^M';
    PbSeArea415 := Arg4+'^M';
  end;
  rewrite(PbSeArea416, 2000);                                         { Start a new file. }
  if ioresult=0 then begin
    write(PbSeArea416View, PbSeArea409);
    NodeArea8 := ioresult;
    close(PbSeArea416);
    NodeArea8 := ioresult;
  end;
end;


{ Write "Hardware configuration". }
function PbServGetPbServ: boolean;
var
  Value: TByteArray1;
  Temp: TByteArray62;  { temp }
  Temp2: TByteArray62;  { temp2 }
  Temp3: TByteArray62;  { temp3 }
  Total: longint;  { total }
  Temp4: TStr3;  { temp4 }
  Value2: byte;
  Value3: byte;
  Letter: char;  { letter }
  Temp5: TStr60 absolute Temp;
  Temp6: TStr60 absolute Temp2;
  Temp7: TStr60 absolute Temp3;
  Temp8: TStr61 absolute Temp2;
  Temp9: TStr61 absolute Temp;
  Temp10: TStr61 absolute Temp3;
  Temp11: TFields9 absolute Temp4;
  Value4: byte absolute Temp4;

  { Update UserArea76, LastKey, Temp13 and call StartClock. }
  function PbServWriteWrite2: boolean;
  var
    Temp12: TByteArray1;  { temp12 }
    Temp13: string;  { argument to pos }
    Value5: byte;
    Value6: byte absolute Temp13;

  begin
    PbServWriteWrite2 := false;
    Value6 := 0;
    StartClock(1);                                                    { Mark the start of the interval. }
    Value5 := 0;
    UpdateOpCrt5(15, 1);
    UserArea76 := UserArea28;
    LastKey := 0;
    while (ElapsedSecs(1)<4) and ((pos('OK', Temp13)=0) and (LastKey<>27)) do begin
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;
      end;
      if word(Value5)<ElapsedSecs(1) then begin
        Value5 := ElapsedSecs(1);
        {$I+}write(StdOutput, chr(46)); {$I-}
      end;
      while CompArea5(EngArea8)<>0 do begin
        CompArea4(EngArea8, InfoArea4);
        Temp13 := Temp13+InfoArea4;
      end;
    end;
    if pos('OK', Temp13)<>0 then begin                                { Locate the text in the string. }
      PbServWriteWrite2 := true;
    end;
  end;


  { Dispatch on Arg15. }
  function GetPbServ(Arg15: byte): longint;

  begin
    case Arg15 of
      1: begin
        GetPbServ := 300;
      end;
      2: begin
        GetPbServ := 1200;
      end;
      3: begin
        GetPbServ := 2400;
      end;
      4: begin
        GetPbServ := 4800;
      end;
      5: begin
        GetPbServ := 9600;
      end;
      6: begin
        GetPbServ := 19200;
      end;
      7: begin
        GetPbServ := 38400;
      end;
      8: begin
        GetPbServ := 57600;
      end;
      9: begin
        GetPbServ := 76800;
      end;
      10: begin
        GetPbServ := 115200;
      end;
    end;
  end;


  { Write "Hardware configuration". }
  function PbServGetModem(Arg15: char): byte;

  begin
    PbServGetModem := 0;
    TermEngUpdateTermEng30(Arg15);
    ModeArea6 := 1200;
    ReportTermEngAddress(0);
    { Display the text with its screen attribute. }
    WriteColourAt(2, 1, UserArea28, 'Scanning COM'+LongStr(word(ord(Arg15)))+'        ');
    if PortResult=0 then begin
      TermEngWriteWrite10('ATS0=0'#13, 0);
      if PbServWriteWrite2 then begin
        WriteColourAt(36, ord(Arg15)+1+1, SetuArea17, 'Modem found');
        FaxClassSetStatus7(FaxRArea7, FaxRArea22, longint(EngArea8));
        if (FaxRArea7<>nil) and FaxClassCopyText2(FaxRArea7, Value, Temp5, Temp6, Temp7, 1) then begin
          WriteColourAt(14, 11, SetuArea17, PadRight(Temp8, 60));
          WriteAt(14, 12, PadRight(Temp9, 60));
          WriteAt(14, 13, PadRight(Temp10, 60));
          if FaxClassGetFaxClass22(FaxRArea7, Temp11.f, Value4, Value2, 0) then begin
            PbFiArea2Ch := chr(0);
            if Temp11.f<>0 then begin
              PbFiArea2 := '1 ';
            end;
            if Value4<>0 then begin
              PbFiArea2 := PbFiArea2+'2 ';
            end;
            if Value2<>0 then begin
              PbFiArea2 := PbFiArea2+'2.0';
            end;
            WriteAt(14, 14, PbFiArea2);
          end;
        end;
        FreeFaxClass2(FaxRArea7);
        Total := 1200;
        ReportDialogsCarrier2(1);
        WaitTicks(25);
        for CallArea4 := 1 to 10 do begin
          ModeArea6 := GetPbServ(ord(CallArea4Ch));
          ChangeBaud(EngArea8, ModeArea6);
          WaitTicks(25);
          FlushInBuffer(longint(EngArea8));
          TermEngWriteWrite10('ATS0=0'#13, 0);
          if PbServWriteWrite2 then begin
            { Display the text with its screen attribute. }
            WriteColourAt(14, 15, SetuArea17, LongStr(ModeArea6)+'   ');
            Total := ModeArea6;
          end else begin
            CallArea4 := 10;
          end;
          WaitTicks(25);
        end;
        PbSeArea6 := 1;
        if ConfirmChoice('Use this modem as default device', 0, 1) then begin
          PbServGetPbServ := true;
          ImpoArea4 := Arg15;
          ImpoArea4View[ord(Arg15)].a := Total;
          PbSeArea6 := 0;
          if ConfirmChoice('Select modem from list', 0, 1) then begin
            ModemCfgAllocBufferKey;
          end;
          PbServGetModem := 1;
        end;
        PbSeArea6 := 0;
      end else begin
        { Display the text with its screen attribute. }
        WriteColourAt(36, ord(Arg15)+1+1, SetuArea17, 'No response');
      end;
      RunTermEng7;
    end else if PortResult=8906 then begin
      WriteColourAt(36, ord(Arg15)+1+1, SetuArea17, 'UART chip not found');
    end;
    if LastKey=27 then begin
      TermKeysUpdateTermKeys19('Aborted', 1);
      PbServGetModem := 1;
    end;
  end;


begin
  PbServGetPbServ := false;
  Letter := ShowDialogs2('Hardware configuration                     ', 'Use standard IRQ    (Select for normal use)',
    'Detect IRQ on ports (Reboot if machine hangs)', 'Exit', 3, 1);
  if Letter<>#3 then begin
    if Letter=#2 then begin
      PbFiArea2 := #0#0#0#0#0#0#0#0;
      RunIrqProbe(PbFiArea2, 255);
      for CallArea4 := 1 to 4 do begin
        if PbFiArea2View[CallArea4]<>#0 then begin
          UserArea43View[CallArea4].a := PbFiArea2View[CallArea4];
          ImpoArea4View2[CallArea4].a := ord(PbFiArea2View[CallArea4])+8;
        end;
      end;
    end;
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(2, 6, char(78), char(22), UserArea26, UserArea28, 3, 1, UserArea27, ' Modem auto installation ');
    WriteColourAt(0, 2, UserArea26, '√'+RepeatChar(ord(UserArea10), 75)+'¥');
    WriteAt(0, 7, '√'+RepeatChar(ord(UserArea10), 75)+'¥');
    WriteAt(0, 10, '√'+RepeatChar(ord(UserArea10), 75)+'¥');
    ProcessWindows(12, 3, 12, 15, ord(DialArea4));
    WriteAt(12, 2, '¬');
    WriteAt(12, 7, '¡');
    WriteAt(12, 10, '¬');
    WriteAt(12, 16, ModeArea3);
    WriteColourAt(2, 11, UserArea28, 'Chip');
    WriteAt(2, 12, 'Model');
    WriteAt(2, 13, 'Revision');
    WriteAt(2, 14, 'Fax class');
    WriteAt(2, 15, 'Max baud');
    WriteAt(2, 8, 'Make sure your cable is shielded and in proper condition, especially when');
    WriteAt(2, 9, 'using baudrates above 19200');
    for CallArea4 := 1 to 4 do begin
      { Display the text with its screen attribute. }
      WriteColourAt(2, CallArea4+1+1, UserArea28, 'COM'+LongStr(CallArea4));
      WriteColourAt(14, CallArea4+1+1, SetuArea17, 'Address $'+VideHelpGetVideHelp2(UserArea41View[CallArea4].a)+' IRQ '+
  LongStr(word(ord(
    UserArea43View[CallArea4].a))));
    end;
    Value3 := PbServGetModem(char(4));
    if Value3=0 then begin
      Value3 := PbServGetModem(char(2));
    end;
    if Value3=0 then begin
      Value3 := PbServGetModem(char(3));
    end;
    if Value3=0 then begin
      Value3 := PbServGetModem(char(1));
    end;
    WinPArea18 := false;
    { Display the text with its screen attribute. }
    WriteColourAt(1, ord(ScreenRows), ModeArea37, PadRight('Press any key', ord(ScreenCols)));
    ScreSaveGetScreSave;
    LastKey := 0;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;
end;


{ Write "Select video display adaptor / blind support" and other text. }
procedure PbServWriteName2(Arg3: byte);
var
  Temp14: shortint;
  Value: byte;

begin
  Value := 0;
  if Arg3=0 then begin
    StartupReadKeyError;
  end;
  fillchar(KeysArea29, 22000, 0);                                     { Initialise the work area. }
  PbSeArea13 := 'BBC';
  StarArea40 := FidoArea15;
  GetDate(CallArea2, CallArea3, PhonArea, PhonArea2);
  UserArea75 := CallArea2;
  PbFiArea19 := CallArea3;
  PbFiArea20 := PhonArea;
  KeysArea31 := DateToDays(UserArea75View);
  KeysArea23 := KeysArea31;
  PbSeArea14 := KeysArea23;
  ProtoMsgUpdateProtoMsg28(7);
  PbSeArea57 := PbSeArea7;
  UserArea33 := 0;
  UserArea34 := WindArea=1;
  EngArea51 := 0;
  if TaskArea<=0 then begin
    UserArea35 := 1;
  end;
  UserArea36 := 'UTILS\BLANKER.EXE';
  DialArea25 := 42;
  PbSeArea19 := 20;
  DialArea29 := 3;
  PbSeArea15 := 'Tseng 4000    100x40';
  PbSeArea16 := 'XGA           132x25';
  PbSeArea17 := 'Reset          80x25';
  PbSeArea18 := '132 columns   132x25';
  ProtArea21 := chr(177);
  if TaskArea=2 then begin
    UserArea41 := 1;
    WindowsUpdateWindows47(850);
  end;
  PbServUpdatePbServ5;
  DialArea37 := 8;
  FileArea40 := true;
  if Arg3=0 then begin
    if WindArea=0 then begin
      FileArea19 := chr(2);
    end else begin
      FileArea19 := chr(1);
    end;
    repeat
      FileArea19 := ShowDialogs5('Select video display adaptor / blind support', 'Color / VGA-Mono',
    'LCD/composite/black & white', 'Monochrome', 'Blind support', 0, ord(FileArea19));
    until FileArea19<>#0;
    case FileArea19 of
      #1: begin
        ProtoMsgUpdateProtoMsg28(1);
      end;
      #2: begin
        ProtoMsgUpdateProtoMsg28(7);
        for CallArea4 := 1 to 16 do begin
          CnstArea41View[CallArea4].a := 7;
        end;
      end;
      #3: begin
        ProtoMsgUpdateProtoMsg28(8);
        for CallArea4 := 1 to 16 do begin
          CnstArea41View[CallArea4].a := 7;
        end;
      end;
      #4: begin
        Value := 1;
        ExtPArea26 := 1;
        for CallArea4 := 1 to 16 do begin
          CnstArea41View[CallArea4].a := 7;
        end;
      end;
    end;
    MouseDrvUpdateMouseDrv17;
    WinPArea8 := 0;
    UserArea76 := chr(7);
    UpdateOpCrt10;
    RunWindows4;
    PbSeArea56 := 25;
    TermKeysUpdateTermKeys20('Try ''TERMINAT ?'' for all commandline switches', 50, 1);
    WinPickUpdateWinPick20;
    CallArea4 := GetCountry4(PbSeArea7);
    if CallArea4<>0 then begin
      FidoArea18 := false;
      if PbSeArea7=1 then begin
        FidoArea18 := ConfirmChoice('Are you living in USA or Canada ?', 0, 0);
        if FidoArea18 then begin
          TermKeysUpdateTermKeys19('Installing with defaults for USA and Canada', 1);
        end;
      end else if PbSeArea7=49 then begin
        UserArea12 := ord(ShowDialogs2('Which country are you living in', 'Germany', 'Austria', 'Other country', 0, 1));
        if (UserArea12=1) or (UserArea12=2) then begin
          if UserArea12=2 then begin
            PbSeArea57 := 43;
            PbSeArea7 := 43;
          end;
          CallArea4 := GetCountry4(PbSeArea7);
          FidoArea18 := true;
          TermKeysUpdateTermKeys19('Installing with defaults for: '+GetCountry9(CallArea4), 1);
        end;
      end else if PbSeArea7=44 then begin
        UserArea12 := ord(ShowDialogs2('Which country are you living in', 'Great Britain / UK', 'Ireland / Eire',
  'Other country',
    0, 1));
        if (UserArea12=1) or (UserArea12=2) then begin
          if UserArea12=2 then begin
            PbSeArea57 := 353;
            PbSeArea7 := 353;
          end;
          CallArea4 := GetCountry4(PbSeArea7);
          FidoArea18 := true;
          TermKeysUpdateTermKeys19('Installing with defaults for: '+GetCountry9(CallArea4), 1);
        end;
      end else if PbSeArea57=61 then begin
        FileArea19 := ShowDialogs2('Which country are you living in', 'Australia', 'New Zealand', 'Other country', 1, 1);
        if FileArea19=#2 then begin
          PbSeArea57 := 64;
        end;
        FidoArea18 := FileArea19<>#3;
      end else begin
        FidoArea18 := ConfirmChoice('You are living in '''+GetCountry9(CallArea4)+''' right ?', 0, 1);
        if FidoArea18 then begin
          TermKeysUpdateTermKeys19('Installing with defaults for: '+GetCountry9(CallArea4), 1);
        end;
      end;
      if not FidoArea18 then begin
        UserArea76 := StarArea8;
        PositionWindows2;
        {$I+}writeln(StdOutput, 'The first time you run Terminate you must install COUNTRY in CONFIG.SYS.'); {$I-}
        {$I+}writeln(StdOutput, 'A lot of the setup information is taken from COUNTRY.SYS, just install'); {$I-}
        {$I+}writeln(StdOutput, 'in your CONFIG.SYS, boot, run Terminate once, remove COUNTRY again, boot.'); {$I-}
        {$I+}writeln(StdOutput, 'Remember COUNTRY does not take up any memory in your computer, but just'); {$I-}
        {$I+}writeln(StdOutput, 'replaces the currency, decimalpoints, time-seperators etc.'); {$I-}
        {$I+}writeln(StdOutput, 'Terminate will determine which international dialprefixes depending on the'); {$I-}
        {$I+}writeln(StdOutput, 'country code.'); {$I-}
        {$I+}writeln(StdOutput, #10'Example for Denmark in CONFIG.SYS:'); {$I-}
        {$I+}writeln(StdOutput, #10'COUNTRY = 45,,C:\DOS\COUNTRY.SYS'); {$I-}
        {$I+}writeln(StdOutput, #10'45 is the Country code the same as your country dial code'); {$I-}
        {$I+}writeln(StdOutput, 'If you do not know your country code, look at the next page'); {$I-}
        {$I+}writeln(StdOutput, 'or in a phonebook directory, press any key.'); {$I-}
        {$I+}writeln(StdOutput, 'NOTE: New Zealand should use 61 in CONFIG.SYS'); {$I-}
        ScreSaveGetScreSave;
        RunDialogs2;
        RunWindows3;
        halt;
      end;
    end;
    ProtoMsgUpdateProtoMsg27(1);
    { Save the screen for the dialogue. }
    OpenWindow(2, 6, char(56), char(20), UserArea26, UserArea28, 3, 1, UserArea27, ' New configuration ');
    UserArea76 := UserArea28;
    WriteAt(2, 2, 'Welcome to Terminate, the final terminal program');
    WriteAt(2, 5, 'Defaults have been generated');
    WriteAt(2, 10, 'Please do not get confused over all the commands,');
    WriteAt(2, 11, 'options, features, terms. Generally if you do not');
    WriteAt(2, 12, 'understand an option, do NOT change it.');
  end;
  for Temp14 := 0 to 7 do begin
    UserArea41View[Temp14+1].a := CnstArea42View[Temp14];
    UserArea43View[Temp14+1].a := CnstArea43View[Temp14];
    ImpoArea4View2[Temp14+1].a := CnstArea44View[Temp14];
  end;
  if StarArea25 then begin
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, char(7), char(7), 0, 0, char(0), '');
    RunWindows4;
    UserArea76 := chr(7);
    WriteAt(1, 1, 'Some PS/2 machines will hang if you try to access a comport that does not exist');
    WriteAt(1, 2, 'If your PS/2 machine hangs, remove TERMINAT.CFG or use the commandline switch');
    WriteAt(1, 3, '/CONFIG.    Type ''TERMINAT ?'' to see all commandline options.');
    WriteAt(1, 4, 'Read ERRORS.DOC if you have problems. A common problem for PS/2 owners is');
    WriteAt(1, 5, 'forgetting to exclude memory regions when using a memory manager.');
    WriteAt(1, 6, 'Try DEVICE = C:\QEMM\QEMM386.SYS RAM X=B000-FFFF and you will know if it''s QEMM!');
    UserArea76 := chr(9);
    WriteAt(CentreCol-24, ord(ScreenRows)-10, '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹   ‹‹‹‹‹‹‹       ‹‹‹‹‹‹‹');
    WriteAt(CentreCol-24, ord(ScreenRows)-9, '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹     ‹‹‹‹‹‹‹‹');
    WriteAt(CentreCol-24, ord(ScreenRows)-8, '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹‹  ‹‹‹‹‹‹‹‹   ‹‹‹‹‹‹‹‹');
    WriteAt(CentreCol-24, ord(ScreenRows)-7, '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹   ‹‹‹‹‹‹‹‹‹ ‹‹‹‹‹‹‹‹‹');
    WriteAt(CentreCol-24, ord(ScreenRows)-6, '  ‹‹‹‹‹      ‹‹‹‹‹‹‹‹‹‹‹    ‹‹‹‹ ‹‹‹‹‹‹‹‹‹ ‹‹‹‹');
    WriteAt(CentreCol-24, ord(ScreenRows)-5, '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹   ‹‹‹‹  ‹‹‹‹‹‹‹  ‹‹‹‹');
    WriteAt(CentreCol-24, ord(ScreenRows)-4, '  ‹‹‹‹‹      ‹‹‹‹‹   ‹‹‹‹‹  ‹‹‹‹   ‹‹‹‹‹   ‹‹‹‹');
    WriteAt(CentreCol-24, ord(ScreenRows)-3, '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹    ‹‹‹    ‹‹‹‹‹');
    WriteAt(CentreCol-24, ord(ScreenRows)-1-1, '‹‹‹‹‹‹‹‹‹  ‹‹‹‹‹‹‹‹‹‹‹‹‹   ‹‹‹‹‹     ‹     ‹‹‹‹‹');
    WriteAt(CentreCol-38, ord(ScreenRows)-1,
  'IBM is a registered trademark of International Business Machines Corporation');
    CallArea4 := ShowDialogs('IBM PS/2 detected, choose default setup for COM3 & COM4',
    'COM3: $03E8,4,$0C  COM4: $02E8,3,$0B ', 'COM3: $3220,3,$0B  COM4: $3228,3,$0B ', 1, 1);
    if CallArea4=2 then begin
      PbSeArea20 := PbSeArea;
      PbSeArea23 := PbSeArea2;
      PbSeArea21 := PbSeArea3;
      PbSeArea22 := PbSeArea4;
    end;
    CloseWindow;
  end;
  PbServUpdateModem2;
  SetuArea19 := 0;
  UserArea44 := 1048576030;
  if not GetXmsDrv and not DetectEms then begin
    SwapMode := 0;
  end else begin
    SwapMode := 1;
  end;
  SetuArea21 := PbSeArea12;
  SetuArea22 := 30;
  SetuArea23 := #13;
  SetuArea24 := 250000;
  FileArea29 := chr(254);
  SetuArea25 := chr(176);
  SetuArea26 := 15;
  PbSeArea56 := 15;
  SetuArea27 := 64;
  ScrArea19 := '.';
  if CpuPArea13<>0 then begin
    ScrArea19 := PbSeArea9;
  end;
  PbSeArea58 := ',';
  if CpuPArea12<>0 then begin
    PbSeArea58 := PbSeArea8;
  end;
  DialArea38 := '-';
  if CpuPArea14<>0 then begin
    DialArea38 := PbSeArea10;
  end;
  ProtArea20 := ':';
  if CpuPArea15<>0 then begin
    ProtArea20 := PbSeArea11;
  end;
  CallArea16 := chr(196);
  ScrArea20 := -1;
  PbSeArea59 := -1;
  SetuArea35 := 1;
  SetuArea36 := 3;
  SetuArea37 := 1;
  SetuArea38 := 3;
  PbSeArea60 := 'Help';
  PbSeArea61 := '@HELP';
  PbSeArea62 := 'Tutr';
  PbSeArea63 := 'C:\T-TUTOR\T-TUTOR.BAT !M!CD';
  PbSeArea64 := 'FmtA';
  PbSeArea65 := 'Format A:';
  PbSeArea66 := 'zAdd';
  PbSeArea67 := 'Pkzip -a !Q @!@listfile.txt !M';
  PbSeArea68 := 'zMov';
  PbSeArea69 := 'Pkzip -m !Q @!@listfile.txt !M';
  PbSeArea70 := 'zUnp';
  PbSeArea71 := 'PkUnzip !F !D2\ !M';
  PbSeArea72 := 'VPic';
  PbSeArea73 := 'VPIC !F !M';
  PbSeArea74 := 'Pack';
  PbSeArea75 := 'SHEZ !F !M';
  PbSeArea76 := 'Blnk';
  PbSeArea77 := 'UTILS\BLANKER';
  PbSeArea78 := 'NCD';
  PbSeArea79 := 'NCD !M';
  PbSeArea80 := 'DEFRAG !M';
  PbSeArea81 := 'SCANDISK !M';
  PbSeArea84 := 'Default';
  for CallArea4 := 2 to 10 do begin
    CnstArea24View[CallArea4].a := 'Definable';
  end;
  ImpoArea5 := 'ATZ^M';
  PbSeArea85 := 'ATZ^M~~~AT S7=60 S0=0 V1 X4^M';
  PbSeArea86 := 'AT&C1&D2S0=0S7=60V1X4Z^M';
  PbSeArea87 := 'ATS0=0Q0E1X4^M';
  PbSeArea88 := 'ATE1X1Q0V1S7=60^M';
  PbSeArea89 := 'cFos';
  PbSeArea90 := 'AT&F X6 &D2&W^M';
  PbSeArea91 := 'AT&F1S54=64S6=2&W^M';
  for CallArea4 := 1 to 10 do begin
    CnstArea12View[CallArea4].a := 'ATDT';
  end;
  PbSeArea92 := 'Default';
  PbSeArea93 := 'Definable';
  PbSeArea94 := 'ATDT0W';
  PbSeArea95 := 'ISDN CAPI 1.1';
  PbSeArea96 := 'ATB0D';
  PbSeArea97 := 'Force 14400';
  PbSeArea98 := 'Disable VFC';
  PbSeArea99 := 'Disable V34';
  PbSeArea100 := 'Disable V42b';
  PbSeArea101 := 'Disable MNP5';
  PbSeArea103 := 'ATDP';
  PbSeArea102 := 'Pulse';
  PbSeArea105 := 'ATB3D';
  PbSeArea104 := 'ISDN bundling';
  PbSeArea106 := GetCountry6(PbSeArea57);
  for CallArea4 := 1 to 3 do begin
    PbSeArea106View[CallArea4].a := '^M';
  end;
  PbSeArea107 := 'Default';
  PbSeArea108 := 'Voice';
  PbSeArea109 := ';,,,,,H^M';
  PbSeArea110 := 0;
  DialArea41 := 'CONNECT';
  PbSeArea111 := 'NO CARRIER';
  PbSeArea112 := 'BUSY';
  PbSeArea113 := 'VOICE';
  PbSeArea114 := 'NO DIAL';
  PbSeArea115 := 'NO ANSWER';
  PbSeArea116 := 'BLACKLIST';
  ModeArea42 := 100;
  ModeArea43 := '^M~~~+++~~~ATH0^M';
  ModeArea44 := 'RING^M';
  ModeArea45 := 'OK^M';
  DialArea42 := '^M~^M~';
  DialArea43 := 131117;
  DialArea44 := 60;
  ModeArea46 := '~ATA^M';
  ModeArea47 := '~~~+++~~~';
  ModeArea48 := 'ATO^M';
  ModeArea49 := chr(0);
  FindFirst('DOWNLOAD\*.*', 63, PbSeArea408);                         { Start the directory search. }
  if DosStatus<>3 then begin
    for CallArea4 := 1 to 8 do begin
      CnstArea23View[CallArea4] := 'DOWNLOAD\';
    end;
    PbSeArea117 := 'DOWNLOAD\PICTURES\';
    PbSeArea118 := 'DOWNLOAD\SOUND\';
  end;
  PbSeArea120 := 'DOWNLOAD\PICTURES\';
  PbSeArea122 := 'DOWNLOAD\SOUND\';
  for CallArea4 := 3 to 10 do begin
    CnstArea45View[CallArea4].a := 'DOWNLOAD\';
  end;
  for CallArea4 := 11 to 16 do begin
    CnstArea45View[CallArea4].a := 'IN\';
  end;
  for CallArea4 := 17 to 19 do begin
    CnstArea45View[CallArea4].a := 'DOWNLOAD\';
  end;
  PbSeArea119 := '*PICTURES';
  PbSeArea121 := '*SOUND';
  PbSeArea123 := '*MAIL';
  PbSeArea124 := '*.TIC';
  PbSeArea125 := '*.QW?';
  PbSeArea126 := '*.OP?';
  PbSeArea127 := 'NODE*.*';
  PbSeArea128 := 'Z?-DIFF.*';
  PbSeArea129 := '*ARCHIVE';
  PbSeArea130 := '*.*';
  SetuArea88 := 'UPLOAD\';
  ScriArea6 := 'SCRIPT\';
  SetuArea90 := 'PROTOCOL\';
  FindFirst('CAPTURE\*.*', 63, PbSeArea408);                          { Start the directory search. }
  if DosStatus<>3 then begin
    SetuArea91 := 'CAPTURE\';
  end;
  SetuArea107 := 'TERMINAT.';
  DialArea45 := 'TERMINAT.LOG';
  FindFirst('PHONE\*.*', 63, PbSeArea408);
  if DosStatus<>3 then begin
    PhonArea16 := 'PHONE\';
  end;
  SetuArea93 := 'TERMINAT.SWP';
  FindFirst('UTILS\*.*', 63, PbSeArea408);                            { Start the directory search. }
  if DosStatus<>3 then begin
    SetuArea94 := 'UTILS\';
  end;
  assign(PbFiArea18, SetuArea94+'UPLOAD.TXT');
  reset(PbFiArea18);
  if ioresult<>0 then begin
    rewrite(PbFiArea18);
    if ioresult=0 then begin
      CallArea4 := 0;
      FindFirst('GIVEAWAY\*.*', 32, PbSeArea408);                     { Start the directory search. }
      while (DosStatus=0) and (CallArea4<20) do begin
        inc(CallArea4);
        writeln(PbFiArea18, 'GIVEAWAY\'+FileArea51);
        FindNext(PbSeArea408);
      end;
    end;
  end;
  close(PbFiArea18);
  NodeArea8 := ioresult;
  FindFirst('MANUAL\*.*', 63, PbSeArea408);                           { Start the directory search. }
  if DosStatus<>3 then begin
    SetuArea95 := 'MANUAL\';
  end;
  SetuArea103 := 'DANBBS.REP';
  FindFirst(PhonArea16+'AVATAR.KBD', 32, PbSeArea408);
  if DosStatus=2 then begin
    SetDialogs;
    assign(PbSeArea416, PhonArea16+'AVATAR.KBD');
    rewrite(PbSeArea416, 2000);
    if ioresult=0 then begin                                          { Check the file operation. }
      write(PbSeArea416View, PbSeArea409);
      close(PbSeArea416);
      NodeArea8 := ioresult;
    end;
  end;
  ProtArea24 := 1;
  ProtArea23 := chr(24);
  ProtArea25 := 1;
  ProtArea32 := 1;
  ProtArea33 := 1;
  ProtArea35 := 1;
  ProtArea38 := 'rz'#13'**'#24;
  ProtArea39 := 1;
  ProtArea40 := 0;
  ProtArea41 := 10;
  for CallArea4 := 1 to 10 do begin
    ProtArea41View[CallArea4].a := true;
  end;
  PbSeArea132 := 90;
  PbSeArea133 := 80;
  PbSeArea134 := 65;
  PbSeArea135 := 88;
  PbSeArea136 := 49;
  PbSeArea137 := 69;
  PbSeArea138 := 89;
  PbSeArea139 := 71;
  PbSeArea140 := 75;
  PbSeArea141 := 67;
  for CallArea4 := 11 to 22 do begin
    CnstArea15View[CallArea4].a := true;
    CnstArea36View[CallArea4].a := 1;
    CnstArea46View[CallArea4].a := 1;
    CnstArea47View[CallArea4].a := 1;
  end;
  PbSeArea142 := 'HydraCom';
  PbSeArea143 := 'Hydracom Bi-directional protocol';
  PbSeArea144 := 'HYDRACOM.EXE';
  PbSeArea147 := 'Port !P Speed !B Get !M';
  PbSeArea146 := 'Port !P Speed !B Send @!@UPLOAD.LST !M';
  PbSeArea145 := 79;
  PbSeArea148 := #24'cA\f5\a3'#24'a';
  PbSeArea149 := 'HSlink';
  PbSeArea150 := 'Upload/Download at the same time';
  PbSeArea151 := 'HSLINK.EXE';
  PbSeArea154 := '-P!P -B!B -U!0 -O -R !M';
  PbSeArea153 := '-P!P -B!B -U!0 -O -R @!@UPLOAD.LST !M';
  PbSeArea152 := 72;
  PbSeArea155 := 'HS*'#2'R';
  PbSeArea156 := 'BiModem';
  PbSeArea157 := 'Upload/Download/chat at the same time';
  PbSeArea158 := 'BIMODEM.COM';
  PbSeArea161 := '/B!B /L!P!M';
  PbSeArea160 := '/B!B /L!P!M';
  PbSeArea159 := 66;
  PbSeArea162 := ' '#8' '#8' '#8' '#8' '#8' '#8' '#8' '#8;
  PbSeArea163 := 'Zmodem external';
  PbSeArea164 := 'Omen Technology';
  PbSeArea165 := 'GSZ.EXE';
  PbSeArea168 := 'handshake on port !P speed !B pB4096 rz -Z -m -rr';
  PbSeArea167 := 'handshake on port !P speed !B sz';
  PbSeArea166 := 90;
  PbSeArea169 := 'rz'#13'**'#24;
  PbSeArea170 := 'PD Zmodem 8k';
  PbSeArea171 := 'A Mandrella protocol';
  PbSeArea172 := 'ZM.EXE';
  PbSeArea175 := '-b!B -c!P -8 rz !0!M';
  PbSeArea174 := '-b!B -c!P -8 sz @!@UPLOAD.LST!M';
  PbSeArea173 := 80;
  PbSeArea176 := 'Zmodem GIFLINK';
  PbSeArea177 := 'View GIF pictures while transfering';
  PbSeArea178 := 'GIFLINK.EXE';
  PbSeArea181 := '-p!P -b!B rz -rg!M';
  PbSeArea180 := '-p!P -b!B sz!M';
  PbSeArea179 := 73;
  PbSeArea182 := 'rz'#13'**'#24;
  PbSeArea183 := 'IceZmodem';
  PbSeArea184 := 'The cool Zmodem protocol';
  PbSeArea185 := 'IZM.EXE';
  PbSeArea188 := '!0 Port !P Speed !B rz !M';
  PbSeArea187 := 'Port !P Speed !B sz !M';
  PbSeArea186 := 67;
  PbSeArea189 := '*'#24'B00';
  PbSeArea190 := 'Super Zmodem';
  PbSeArea191 := 'Improved zmodem protocol';
  PbSeArea192 := 'SZMODEM.EXE';
  PbSeArea195 := 'PORT !P SPEED !B RZ /CFGPATH SZMODEM.CFG!M';
  PbSeArea194 := 'PORT !P SPEED !B SZ /CFGPATH SZMODEM.CFG @!@UPLOAD.LST!M';
  PbSeArea193 := 83;
  PbSeArea196 := 'Puma/Mpt';
  PbSeArea197 := 'Very fast and nice protocol';
  PbSeArea198 := 'MPT.EXE';
  PbSeArea201 := 'P!P S!B R !0';
  PbSeArea200 := 'P!P S!B S @!@UPLOAD.LST';
  PbSeArea199 := 77;
  PbSeArea202 := #22#8#22#8#22#13#22#8#22;
  PbSeArea203 := 'vFAST';
  PbSeArea204 := 'Very Fast protocol';
  PbSeArea205 := 'VFAST.EXE';
  PbSeArea208 := '!M -B!B -P!P -S';
  PbSeArea207 := '!M -B!B -P!P -R';
  PbSeArea206 := 86;
  PbSeArea209 := 'Jmodem';
  PbSeArea210 := 'Fast protocol up to 8k blocks';
  PbSeArea211 := 'JMODEM.EXE';
  PbSeArea214 := 'R!P *.*';
  PbSeArea213 := 'S!P ';
  PbSeArea212 := 74;
  PbSeArea215 := 'Smodem';
  PbSeArea216 := 'Bi-directional with chat';
  PbSeArea217 := 'SMODEM.EXE';
  PbSeArea219 := 0;
  PbSeArea218 := 0;
  PbSeArea222 := '!M !E /r /p:!P /s:!B /d:!0';
  PbSeArea221 := '!M !E /r /p:!P /s:!B /d:!0 /u';
  PbSeArea220 := 33;
  PbSeArea223 := 'SMODEM'#24;
  ProtArea42 := 1;
  ProtArea43 := 1;
  PbServClearPbServ;
  HostArea30 := 'ATS0=0^M';
  HostArea33 := GetDialogs;
  HostArea28 := 1;
  HostArea29 := 'HOST\';
  HostArea32 := 'DOWNLOAD\';
  HostArea31 := 'UPLOAD\';
  HostArea34 := 1;
  HostArea35 := 1;
  HostArea36 := 5;
  HostArea41 := 'BGFAX /fco c:\ 2 q';
  HostArea103 := 1;
  HostArea42 := 2;
  HostArea43 := chr(78);
  HostArea44 := 60;
  HostArea99 := 'Free';
  for CallArea4 := 1 to 3 do begin
    CnstArea48View[CallArea4].a := 'Free';
  end;
  PbSeArea302 := 'Boot';
  PbSeArea303 := 'UTILS\BOOTW.COM';
  PbSeArea304 := 'Doorway';
  PbSeArea305 := 'HOST\DOOR.BAT !P !B !H !I !M';
  PbSeArea306 := 'Cleanup';
  PbSeArea307 := 'HOST\CLEANUP.BAT !M';
  HostArea61 := 1;
  HostArea63 := 1;
  HostArea83 := chr(5);
  HostArea84 := 550;
  HostArea85 := 60;
  HostArea86 := 1;
  HostArea87 := 30;
  HostArea88 := 'ATS0=0^M';
  HostArea96 := '~ATA^M';
  HostArea97 := 1;
  HostArea98 := ModeArea44;
  HostArea95 := 'T-EVENT';
  UserArea45 := 50;
  UserArea46 := 90;
  PbSeArea308 := 'PLEASE ENTER YOUR FULL NAME';
  PbSeArea309 := 'WHAT IS YOUR NAME';
  PbSeArea310 := 'WHAT IS YOUR FIRST AND LAST NAME';
  PbSeArea311 := 'WHAT IS YOUR FIRST NAME';
  PbSeArea312 := 'ENTER YOUR FIRST AND LAST NAME';
  PbSeArea313 := 'YOUR NAME';
  PbSeArea314 := 'ENTER YOUR FULL NAME';
  PbSeArea315 := 'USERNAME';
  PbSeArea316 := 'NAME    :';
  PbSeArea317 := 'USER ID:';
  PbSeArea318 := 'LOGIN:';
  PbSeArea321 := 'PASSWORD';
  if PbSeArea7=45 then begin
    PbSeArea319 := 'HVAD HEDDER DU';
    PbSeArea320 := 'INDTAST DIT NAVN';
    PbSeArea322 := 'KODEORD';
  end;
  if PbSeArea7=49 then begin
    PbSeArea319 := 'VOR- UND NACHNAMEN EINGEBEN';
    PbSeArea322 := 'PASSWORT';
  end;
  PbSeArea323 := 'Escapes, Name, Password';
  PbSeArea338 := '!E!W!N!P';
  PbSeArea324 := 'Escapes, Name, Y, Password';
  PbSeArea339 := '!E!W!NY!13!P';
  PbSeArea325 := 'Escapes, Name, J, Password';
  PbSeArea340 := '!E!W!NJ!13!P';
  PbSeArea326 := 'Escapes, First, Last name, Password';
  PbSeArea341 := '!E!W!F!L!P';
  PbSeArea327 := 'Escapes, IEMSI';
  PbSeArea342 := '!E';
  PbSeArea328 := 'Name, Password';
  PbSeArea343 := '!W!N!P';
  PbSeArea329 := 'Name, Y, Password';
  PbSeArea344 := '!W!NY!13!P';
  PbSeArea330 := 'Name, J, Password';
  PbSeArea345 := '!W!NJ!13!P';
  PbSeArea331 := 'First name, Last name, Password';
  PbSeArea346 := '!W!F!L!P';
  PbSeArea332 := 'Disable autologin and IEMSI';
  PbSeArea347 := '!I';
  PbSeArea333 := '1 Escape, Name, Password';
  PbSeArea348 := '!27!W!N!P';
  PbSeArea334 := 'PCBoard (e.g. The Owl''s Nest)';
  PbSeArea349 := '!13!D1!13!W!N!13!P';
  PbSeArea335 := 'InfoNet World-Connect CompuServe';
  PbSeArea350 := '!D3!13!13!13!D3C!13!D3CPS!13!W!N!P';
  PbSeArea336 := 'InfoNet Euro-Connect CompuServe';
  PbSeArea351 := '!D3!13!13!13!D3C!13!D3CSF!13!W!N!P';
  PbSeArea337 := 'Run script from miniscript';
  PbSeArea352 := '!S"DEMO"';
  IemsArea13 := chr(1);
  SessArea18 := true;
  UserArea47 := 10;
  HostArea51 := 'TERMINATE Mail System';
  PbSeArea353 := GetCountry5(PbSeArea57);
  PbSeArea354 := 0;
  randomize;
  PbSeArea358 := 17105150;
  PbSeArea359 := 9999;
  PbSeArea360 := 'Guest';
  PbSeArea361 := 'Guest';
  PbSeArea363 := 'Terminat';
  PbSeArea364 := 'Terminat';
  if PbSeArea7=49 then begin
    PbSeArea366 := 'Gast';
    PbSeArea367 := 'Gast';
  end;
  UserArea12 := GetCountry7(PbSeArea7);
  for CallArea4 := 1 to 12 do begin
    with PView3(@CnstArea32View[CallArea4].a)^ do begin
      FieldWord := UserArea12;
      FieldValue21 := 1;
      FieldValue22 := 1;
      FieldValue23 := 1;
      FieldValue24 := 1;
      FieldValue25 := 1;
      FieldValue26 := 1;
      FieldValue27 := 1;
      FieldValue28 := 1;
    end;
  end;
  PbSeArea362 := 0;
  PbSeArea365 := 0;
  PbSeArea373 := 0;
  if (PbSeArea57=49) or ((PbSeArea57=44) or (PbSeArea57=45)) then begin
    PbSeArea374 := 'COST-'+ZeroPad(PbSeArea57, 3)+'.CST';
  end else begin
    PbSeArea374 := 'COST-001.CST';
  end;
  UserArea49 := 'COST-045.CST';
  UserArea50 := 'COST-049.CST';
  FindFirst(PbSeArea374, 32, PbSeArea408);                            { Start the directory search. }
  if DosStatus<>0 then begin
    FindFirst(SetuArea94+PbSeArea374, 32, PbSeArea408);
    if DosStatus<>0 then begin
      PbSeArea373 := 0;
    end;
  end;
  FaxCArea22 := 0;
  FidoArea35 := 1;
  UserArea51 := 1;
  UserArea52 := 1;
  if PbSeArea7=972 then begin
    CallArea17 := 'á"ô';
  end else begin
    CallArea17 := CpuPArea11;
  end;
  PbSeArea375 := CpuPArea19;
  UserArea54 := '$';
  UserArea55 := 0;
  UserArea58 := 12;
  if PbSeArea57=31 then begin
    PbSeArea375 := 2;
    PbSeArea376 := 15;
    PbSeArea377 := 15;
  end else if PbSeArea57=44 then begin
    PbSeArea375 := 4;
  end else if PbSeArea57=45 then begin
    PbSeArea375 := 3;
    UserArea56 := 125;
  end else if PbSeArea57=49 then begin
    PbSeArea375 := 2;
    PbSeArea377 := 12;
    PbSeArea376 := 12;
  end;
  XferArea8 := 'TERMINAT.ASC';
  SetuArea109 := 'PKZIP -m -3 !M';
  SetuArea110 := 'PKUNZIP !M';
  ScrArea22 := 'TERMINAT.HIS';
  for CallArea4 := 1 to 8 do begin
    with PView4(@CnstArea49View[CallArea4])^ do begin
      FieldValue29 := 1;
      FieldValue30 := 1;
    end;
  end;
  PbSeArea378 := 'TEAM TERMINATE';
  if PbSeArea7=44 then begin
    PbSeArea379 := '01662 252228';
  end else if PbSeArea7=49 then begin
    PbSeArea379 := '0228 7669912';
  end else if PbSeArea7=45 then begin
    PbSeArea379 := '43430062';
  end else begin
    PbSeArea379 := PbSeArea106+'45 43430062';
  end;
  FidoArea37 := 1;
  HostArea58 := 1;
  EmsiArea2 := 1;
  HostArea59 := 1;
  HostArea50 := 'IN\';
  NodeArea13 := 'OUT\ZONE\';
  PbSeArea380 := 'TERMAIL\NODELIST\NODELIST.*';
  ImpoArea11 := 'TERMAIL\NODELIST\TER-NODE.*';
  PbSeArea381 := 1;
  if PbSeArea57=49 then begin
    PbSeArea382 := 'TERMAIL\NODELIST\POINT24.*';
  end;
  if PbSeArea57=45 then begin
    PbSeArea382 := 'TERMAIL\NODELIST\DK-POINT.LST';
  end;
  PbSeArea383 := 'TERMAIL\Z'+LongStr(NodeArea12)+'-LIST.*';
  HostArea52 := 'PASSWORD.TXT';
  PbServUpdatePbServ4;
  PbSeArea387 := 'ISDNC';
  PbSeArea388 := 'ISDNB';
  PbSeArea389 := 'ISDNA';
  PbSeArea390 := 'V34';
  PbSeArea391 := 'VFC';
  PbSeArea392 := 'V32T';
  PbSeArea393 := 'PEP';
  PbSeArea394 := 'H16';
  PbSeArea395 := 'H14';
  PbSeArea396 := 'HST';
  PbSeArea397 := 'ZYX';
  PbSeArea398 := 'V32B';
  PbSeArea399 := 'V32';
  PbSeArea400 := '*';
  for CallArea4 := 1 to 16 do begin
    CnstArea50View[CallArea4].a := chr(1);
  end;
  for CallArea4 := 1 to 10 do begin
    CnstArea51View[CallArea4].a := 1;
    CnstArea52View[CallArea4].a := 100;
  end;
  HostArea53 := true;
  FidoArea38 := 3;
  HostArea54 := 'TERMAIL\TM.EXE !M !E';
  HostArea55 := 'TERMAIL\TM.EXE /TOSS !M !E';
  HostArea56 := 'TERMAIL\TM.EXE /SCAN !M !E';
  FidoArea39 := '2:254/261';
  FileArea36 := 'DANHOME.EXE';
  PbFiArea4 := 'LODB.TXT';
  PbFiArea5 := 1;
  PbFiArea6 := 30;
  PbFiArea7 := 34;
  PbFiArea8 := 49;
  PbFiArea9 := 90;
  PbFiArea10 := 94;
  PbFiArea11 := 96;
  PbFiArea12 := 132;
  PbFiArea13 := 134;
  PbFiArea14 := 173;
  FaxVArea2 := 9;
  FaxVArea4 := 1;
  FaxVArea5 := 9600;
  FaxVArea8 := 48;
  FaxRArea22 := 'TERMINATE';
  FaxVArea16 := 1;
  FaxRArea24 := 3;
  FaxVArea15 := 60;
  FaxDArea8 := 60;
  FaxRArea23 := 60;
  FaxVArea9 := 1728;
  FaxVArea12 := 0;
  FaxVArea13 := 60;
  FaxVArea11 := 60;
  case StarArea12 of
    1: begin
      PbFiArea2 := ' LITE';
    end;
    2: begin
      PbFiArea2 := ' PLUS';
    end;
  else
    PbFiArea2Ch := chr(0);
  end;
  FaxVArea10 := 'Page $P of $N, Via Terminate'+PbFiArea2+' $V:  $D  $T,  Sender:  $I';
  FaxRArea31 := 'FAX\FAXPRINT.BAT !M';
  FindFirst('FAX\*.*', 63, PbSeArea408);                              { Start the directory search. }
  if DosStatus<>3 then begin
    FaxCArea28 := 'FAX\';
  end;
  FindFirst('FAX\IN\*.*', 63, PbSeArea408);
  if DosStatus<>3 then begin
    FaxRArea26 := 'FAX\IN\';
  end;
  FindFirst('FAX\OUT\*.*', 63, PbSeArea408);
  if DosStatus<>3 then begin
    FaxVArea18 := 'FAX\OUT\';
  end;
  FaxVArea20 := 'FAXSHOW';
  if (PbSeArea5=850) or ((PbSeArea5=857) or ((PbSeArea5=860) or ((PbSeArea5=863) or (PbSeArea5=865)))) then begin
    PbSeArea401 := 'T-'+LongStr(PbSeArea5)+'.FNT';
  end else begin
    PbSeArea401 := 'T-437.FNT';
  end;
  if PbSeArea57=90 then begin
    PbSeArea401 := 'T-857.FNT';
  end;
  if PbSeArea57=972 then begin
    PbSeArea401 := 'HEBREW.FNT';
  end;
  PbSeArea402 := 0;
  FaxVArea19 := 'LOGO.PCX';
  FaxRArea27 := 'COVER.TXT';
  FaxRArea28 := 'TERMINAT';
  FaxCArea24 := 'MULTI.LST';
  FaxCArea25 := 'MULTIFAX.TXT';
  FaxCArea26 := 'COVER.TXT';
  FaxCArea27 := 60;
  FaxRArea29 := 1;
  FaxRArea30 := 'PRN';
  FaxRArea32 := 1;
  FaxRArea33 := false;
  FaxRArea34 := false;
  FaxRArea35 := 1;
  PbSeArea403 := 68;
  PbSeArea404 := 'DEMO';
  PbSeArea405 := 'PreScription demo';
  fillchar(PbSeArea407, ofs(ScrArea28)-ofs(PbSeArea407), 1);          { Initialise the work area. }
  FileArea37 := chr(1);
  FileArea38 := chr(1);
  FileArea39 := false;
  ShellDirectory := '\';
  FileArea43 := '\';
  FileArea45 := 1000000;
  FileArea47 := true;
  ZoneArea := -1;
  ZoneArea3 := -1;
  UserArea48 := 21914;
  FileArea33 := 'FILELIST\';
  mkdir('FILELIST');
  NodeArea8 := ioresult;                                              { Check the file operation. }
  HostArea71 := 1;
  HostArea72 := 'OKFILE.TXT';
  if Value<>0 then begin
    PbSeArea82 := 0;
    SetuArea40 := 1;
    ExtPArea26 := 1;
    DgroArea262 := 1;
    PbSeArea83 := false;
    ZmodArea9 := false;
    StarArea29 := 0;
    OpCrArea12 := 1;
    UserArea33 := 1;
    EngArea4 := true;
    UserArea31 := true;
    if ConfirmChoice('Do you want keyclicks', 0, 0) then begin
      DgroArea252 := 1;
      SetuArea44 := 1;
    end;
    DialArea37 := 0;
    FileArea40 := false;
    FileArea29 := chr(42);
    RunWindows3;
    WinPickUpdateWinPick17;
    TFaxUpdateTFax(CentreCol-25, ord(ScreenRows) shr 1-1-1);
    TFaxUpdateTFax(CentreCol+5, ord(ScreenRows) shr 1-1-1);
    UserArea76 := chr(7);
    WriteAt(1, 1, 'We hope that Terminate will be your eyes to the world. Read next lines');
    WriteAt(1, 2, 'To make things a little easier for you to setup, everything is already');
    WriteAt(1, 3, 'changed to best performance. Terminate has been developed together with');
    WriteAt(1, 4, 'several blind people, who all have got the changes that they requested.');
    WriteAt(1, 5, 'Please if you have any suggestions that particular can help blind people');
    WriteAt(1, 6, 'send a letter to us at once, so it can be included at soon as possible.');
    WriteAt(1, 7, 'SerWiz Comm, the worldwide distributor of Terminate. Press any key to continue');
    UpdateOpCrt5(1, 1);
    ScreSaveGetScreSave;
    WinPickUpdateWinPick20;
    WinPickUpdateWinPick18;
    if ShowDialogs(PadRight('Color palette', 70), 'Blind palette or press cursor down',
    'Monochrome palette or press cursor up', 1, 1)=1 then begin
      ProtoMsgUpdateProtoMsg28(14);
    end else begin
      ProtoMsgUpdateProtoMsg28(8);
    end;
    TermKeysUpdateTermKeys20('REMEMBER TO READ DOCS\BLIND.DOC before you start', 30, 1);
  end;
  SetuArea89 := 'Q.EXE !M!E';
  SetuArea102 := '-N@LINE';
  PbSeArea131 := '@LIST';
  if Arg3=0 then begin
    TermCfgClearSelect;
    ImpoArea4 := chr(255);
    if pos('/NOIMPORT ', StarArea49)=0 then begin                     { Locate the text in the string. }
      ImportPBReadBlockPassword;
    end;
    if Arg3=0 then begin
      SetuArea89Value := 0;
      TermCfgUpdateTermCfg6;
      if SetuArea89Value=0 then begin
        PbFiArea2 := FSearch('Q.EXE', GetEnv('PATH'));
        if PbFiArea2Ch=#0 then begin
          PbFiArea2 := FSearch('EDIT.COM', GetEnv('PATH'));
        end;
        if PbFiArea2Ch=#0 then begin
          PbFiArea2 := FSearch('NCEDIT.EXE', GetEnv('PATH'));
        end;
        if PbFiArea2Ch=#0 then begin
          PbFiArea2 := 'EDIT';
        end;
        if ord(PbFiArea2Ch)+5>47 then begin
          PbFiArea2 := FaxTablGetFaxTabl2(PbFiArea2);
        end;
        PbFiArea2 := PbFiArea2+' !E!M';
        if pos('Q.EXE', PbFiArea2)=0 then begin                       { Locate the text in the string. }
          SetuArea102Value := 0;
        end;
        SetuArea89 := PbFiArea2;
      end;
    end;
    if (ImpoArea4=#255) or ((ImpoArea4<#1) or (ImpoArea4>#10)) then begin
      PbFiArea := 1;
      if IsdnUtilGetIsdnUtil4 then begin
        if ConfirmChoice('ISDN CAPI detected, do you want to read more infomation ?', 0, 1) then begin
          { Select help for this screen. }
          SetHelpTopic('COMMUNIC.HLP', 'Using Terminate on ISDN lines');
          SetupIntlUpdateSetupIntl15;
        end;
        TermKeysUpdateTermKeys20('Type AT$ + ENTER in terminal mode for HELP on commands', 50, 1);
        ImpoArea4 := chr(5);
        PbFiArea := 2;
        for CallArea4 := 1 to 3 do begin
          CnstArea53View[CallArea4].a := ImpoArea4;
          CnstArea50View[CallArea4].a := chr(3);
        end;
      end else begin
        ImpoArea4 := chr(1);
      end;
      FidoArea18 := false;
      if TaskArea<>0 then begin
        PbFiArea := 2;
      end;
      if ShowDialogs('Default device installation                     ', 'Autodetect modem on port COM1-COM4',
    'UART, CAPI, ISDN, Fossil, Int 14h, Digiboard', 0, PbFiAreaValue)=1 then begin
        FidoArea18 := PbServGetPbServ;
      end;
      if not FidoArea18 then begin
        ModemEdUpdateSetup(ord(ScreenCols)-31, ImpoArea4);
      end;
      if PortArea=0 then begin
        TermEngUpdateTermEng30(ImpoArea4);
        ReportTermEngAddress(0);
        if (CnstArea39View[ord(ImpoArea4)].a=5) and not IsdnUtilGetIsdnUtil4 then begin
          TermKeysUpdateKey2(
    '1. The ISDN card must be installed correctly'#13'2. The CAPI version 1.1 ISDN drivers must be l'+
'oaded'#13#13'I case of difficulties, please consult your ISDN/hardware'#13'manual or contact your I'+
'SDN distributor for help', 'CAPI selected, but not detected', 0);
        end else if EngArea24=#3 then begin
          CallArea4 := ShowDialogs('Disable extended information while transfering files       ',
    'Yes, with channel bundling it might slow down the transfer',
    'No, I can always press I to toggle INFO while transfering', 1, 1);
          if CallArea4=1 then begin
            PbSeArea83 := false;
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
      if LastKey<>65535 then begin
        ModemEdUpdateSelect4(60, ImpoArea4View[ord(ImpoArea4)].a, CnstArea39View[ord(ImpoArea4)].a);
      end;
      if PortArea=0 then begin
        RunTermEng7;
      end;
    end;
    PbSeArea44 := CnstArea5View[ord(ImpoArea4)].a;
    PbSeArea46 := ImpoArea4View[ord(ImpoArea4)].a;
    PbSeArea48 := CnstArea5View[ord(ImpoArea4)].a;
    PbServUpdatePbServ2;
    FileArea46 := ImpoArea4View[ord(ImpoArea4)].a div 10;
    if SetuArea10=187 then begin
      ImpoArea9View := TrimRight(GetKeyTables(1, 0));
    end;
    CallArea4 := pos('/', ImpoArea9View);                             { Locate the text in the string. }
    if CallArea4<>0 then begin
      delete(ImpoArea9View, CallArea4, 255);
    end;
    ImpoArea9View := TrimRight(ImpoArea9View);
    repeat
      TermKeysGetTermKeys30(ImpoArea9, 'Name to use at logins', 50, SetuArea);
      ImpoArea9View := TrimRight(ImpoArea9View);
      if ImpoArea9<>0 then begin
        TermKeysUpdateSelect2(ImpoArea9);
      end;
    until ImpoArea9<>0;
    PbSeArea406 := copy(ImpoArea9View, 1, 36);                        { Extract the required part of the string. }
    PbFiArea2 := PbSeArea353;
    repeat
      TermKeysGetTermKeys30(PbSeArea353, 'City, State or City, Country', 40, SetuArea);
      if PbFiArea2=PbSeArea353 then begin
        TermKeysUpdateTermKeys20('PLEASE enter CITY, STATE or CITY, COUNTRY', 25, 1);
      end;
    until PbFiArea2<>PbSeArea353;
    repeat
      TermKeysGetTermKeys30(PbSeArea354, 'Your phone numbers (voice, data, fax)', 40, [32..33, 35, 40..43, 45..46, 48..57,
  65..90, 97..122]);
    until PbSeArea354<>0;
    if PbSeArea368<>0 then begin
      PbSeArea417 := PbSeArea368View;
    end else begin
      PbSeArea417 := '@';
    end;
    NodeArea17 := 0;
    if ConfirmChoice('Do you have an Internet address', 0, 0) then begin
      { Check the keyboard input. }
      LastKey := TermKeysGetTermKeys30(PbSeArea417,
  'Internet address, RETURN=None/Accept (example: bo@serwiz.thegap.com)', 70, SetuArea);
      if PbSeArea417<>'@' then begin
        PbSeArea368View := copy(PbSeArea417, 1, 50);
        LastKey := TermKeysGetTermKeys30(NodeArea17, 'Internet password', 70, SetuArea);
        PbSeArea370 := copy(NodeArea17View, 1, 24);
      end;
    end;
    PbSeArea418 := '0,0';
    FidoArea44 := 0;
    if ConfirmChoice('Do you have an CompuServe address', 0, 0) then begin
      { Check the keyboard input. }
      LastKey := TermKeysGetTermKeys30(PbSeArea418, 'CompuServe address, RETURN=None/Accept (example: 100332,3335)', 70,
  SetuArea);
      if PbSeArea418<>'0,0' then begin
        PbSeArea355 := LeadingNumber(StrUtilGetStrUtil52(PbSeArea418, 1));
        PbSeArea356 := LeadingNumber(StrUtilGetStrUtil52(PbSeArea418, 2));
        PbSeArea371 := copy(PbSeArea418, 1, 50);
        LastKey := TermKeysGetTermKeys30(FidoArea44, 'CompuServe password', 70, SetuArea);
        PbSeArea372 := copy(FidoArea44View, 1, 24);
      end;
    end;
    PbSeArea419 := TermKeysGetTermKeys9(NodeArea12View);
    if ConfirmChoice('Do you have an Fidonet address', 0, 0) then begin
      { Check the keyboard input. }
      LastKey := TermKeysGetTermKeys30(PbSeArea419, 'Fidonet-style address, RETURN=None/Accept (example: 2:254/261.9999)',
  70, SetuArea);
    end;
    ClearTermKeys(PbSeArea419, NodeArea12);
    for CallArea4 := 1 to 5 do begin
      CnstArea54View[CallArea4] := copy(CnstArea54View[CallArea4], 1, 40);
    end;
    PbServCloseClose3('ANSI.KBD', PbSeArea417, NodeArea17View, PbSeArea418, FidoArea44View, PbSeArea419);
    PbServCloseClose3('AVATAR.KBD', PbSeArea417, NodeArea17View, PbSeArea418, FidoArea44View, PbSeArea419);
    PbServCloseClose3('VT100.KBD', PbSeArea417, NodeArea17View, PbSeArea418, FidoArea44View, PbSeArea419);
    DialogsUpdateDigits(UserArea48, ' Birthday (when were you born) ');
    ShowImportPB2;
    assign(PbFiArea18, 'TERMAIL\TM.CFG');                             { Associate the file with its DOS name. }
    assign(FidoArea42, 'TERMAIL\TM.NEW');
    reset(PbFiArea18);
    if ioresult=0 then begin
      rewrite(FidoArea42);
      if ioresult=0 then begin
        if ExtPArea26<>0 then begin
          {$I+}writeln(FidoArea42, #13#10'% Inserted by Terminate installation'#13#10'BlindSupport'#13#10#13#10); {$I-}
        end;
        {$I+}while not eof(PbFiArea18) do begin{$I-}
          {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
          if (UpdateApmiApmo4(WordAt(PbFiArea2, 1))='USER') and (WordAt(PbFiArea2, 2)='1') then begin
            {$I+}writeln(FidoArea42, PbFiArea2); {$I-}
            {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
            {$I+}writeln(FidoArea42, 'Name        '+ImpoArea9View); {$I-}
            {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
            FidoArea46 := NodeArea12View;
            {$I+}writeln(FidoArea42, 'Address     '+TermKeysGetTermKeys9(FidoArea46)); {$I-}
            {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
            CallArea4 := FidoArea49;
            FidoArea49 := 0;
            {$I+}writeln(FidoArea42, 'Route-To    '+TermKeysGetTermKeys9(FidoArea46)); {$I-}
            FidoArea49 := CallArea4;
            for CallArea4 := 1 to 6 do begin
              {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
              {$I+}writeln(FidoArea42, PbFiArea2); {$I-}
            end;
            {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
            if (PbSeArea368=0) or (PbSeArea369=64) then begin
              PbFiArea2 := ReplaceChars(ImpoArea9View, [32], 95)+'@p'+LongStr(FidoArea49)+'.f'+LongStr(FidoArea48)+'.n'+
    LongStr(FidoArea47)+'.z'+LongStr(FidoArea46Word)+'.fidonet.org';
            end else begin
              PbFiArea2 := PbSeArea368View;
            end;
            {$I+}writeln(FidoArea42, 'ReplyAddr   '+PbFiArea2); {$I-}
          end else if UpdateApmiApmo4(WordAt(PbFiArea2, 1))='EDITOR' then begin
            {$I+}writeln(FidoArea42, 'Editor      '+WordAt(SetuArea89, 1)+' @FILE'); {$I-}
            {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
            PbFiArea2 := 'LineCommand';
            if SetuArea102Value=0 then begin
              PbFiArea2 := '% '+PbFiArea2;
            end else begin
              PbFiArea2 := PbFiArea2+' '+SetuArea102;
            end;
            {$I+}writeln(FidoArea42, PbFiArea2); {$I-}
          end else if UpdateApmiApmo4(WordAt(PbFiArea2, 1))='REALTIME24' then begin
            if MenuArea then begin
              {$I+}writeln(FidoArea42, PbFiArea2); {$I-}
            end else begin
              {$I+}writeln(FidoArea42, '% '+PbFiArea2); {$I-}
            end;
          end else if (ExtPArea26<>0) and (UpdateApmiApmo4(WordAt(PbFiArea2, 1))='QUOTESTYLE') then begin
            {$I+}writeln(FidoArea42, 'QuoteStyle 0'); {$I-}
          end else if (PbSeArea7=972) and (PbFiArea2='% KeepSoftReturns') then begin
            delete(PbFiArea2, 1, 2);                                  { Remove characters from the string. }
            {$I+}writeln(FidoArea42, PbFiArea2); {$I-}
          end else if (PbSeArea7=972) and (PbFiArea2='% NoEchoUppercase') then begin
            delete(PbFiArea2, 1, 2);
            {$I+}writeln(FidoArea42, PbFiArea2); {$I-}
          end else begin
            {$I+}writeln(FidoArea42, PbFiArea2); {$I-}
          end;
        end;
        close(FidoArea42);
        NodeArea8 := ioresult;                                        { Check the file operation. }
      end;
      close(PbFiArea18);
      NodeArea8 := ioresult;
      if NodeArea8=0 then begin
        erase(PbFiArea18View);
        rename(FidoArea42View, 'TERMAIL\TM.CFG');
        NodeArea8 := ioresult;
      end;
    end;
    PbSeArea131 := '@LIST';
    UserArea6 := 0;
    PbSeArea357 := 'Secret';
    repeat
      TermKeysGetTermKeys30(PbSeArea357, 'Default password', 24, SetuArea);
    until DialogsAllocBufferPassword(PbSeArea357, 24, 1) and (PbSeArea357Value<>0);
    UserArea6 := 1;
    KeysArea37 := GetStrUtil13(ImpoArea9View, ptr(0, 666));
    CloseWindow;
    RunWindows3;
  end else begin
    ImpoArea4 := chr(1);
    assign(StarArea46, 'UPGRADE.CFG');                                { Associate the file with its DOS name. }
  end;
  TermKeysSetWrite(0);
end;

end.
