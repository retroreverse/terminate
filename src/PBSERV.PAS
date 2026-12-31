{ Phonebook entry service types. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit PbServ;
interface
uses Imports;
procedure UpdatePbServ;
procedure UpdatePbServ2;
procedure PbServUpdatePbServ4;
procedure PbServUpdatePbServ2;
procedure PbServUpdatePbServ5;
procedure PbServUpdateModem2;
procedure PbServClearPbServ;
procedure PbServCloseClose3(Arg5: TStr12; Arg7: TStr40; Arg9: TStr40; Arg11: TStr40; Arg3: TStr40; Arg4: TStr40);
function PbServGetPbServ: boolean;
procedure PbServWriteName2(Arg4: byte);
implementation

procedure UpdatePbServ;
var
  Temp: byte;
  Value: byte;
  Temp2: TByteArray2346;
  Temp3: TFields2 absolute Temp2;
  Temp4: TItems4 absolute Temp2;
  Temp5: TFields5 absolute Temp2;
  Temp6: TFields7 absolute Temp2;

  procedure UpdatePbServ3(Arg15: TStr79; Arg16: TStr79; Arg17: byte);
  var
    Temp7: TStr79;
    Value2: byte absolute Temp7;

  begin
    inc(Value);
    if Arg17<>0 then begin
      Temp7 := FSearch(Arg15+'.EXE', GetEnv('PATH'));
      if Value2=0 then begin
        Temp7 := FSearch(Arg15+'.COM', GetEnv('PATH'));
      end;
    end else begin
      Temp7 := FSearch(Arg15, GetEnv('PATH'));
    end;
    Temp3.f[Value].a := Arg16;
    if Value2<>0 then begin
      inc(Temp);
      Temp4[Value].a := true;
      if Value2+5>47 then begin
        Temp7 := FaxTablGetFaxTabl2(Temp7);
      end;
      Temp5.f[Value].a := Temp7+' !E!M';
    end else begin
      Temp5.f[Value].a := Arg15;
    end;
  end;


begin
  Value := 0;
  fillchar(Temp2, 2346, 0);                                           { Initialise the work area. }
  Temp := 0;
  UpdatePbServ3('Q.EXE', '-N@LINE', 0);
  UpdatePbServ3('EDIT', '', 1);
  UpdatePbServ3('AEDIT.EXE', '', 0);
  UpdatePbServ3('A.EXE', '/L@LINE', 0);
  UpdatePbServ3('B.EXE', '-g@LINE', 0);
  UpdatePbServ3('BR.EXE', '', 0);
  UpdatePbServ3('BREEZE.EXE', '', 0);
  UpdatePbServ3('CEDIT.EXE', '', 0);
  UpdatePbServ3('E.EXE', '-N@LINE', 0);
  UpdatePbServ3('ED.EXE', '/SL-@LINE', 0);
  UpdatePbServ3('EW.EXE', '', 0);
  UpdatePbServ3('EZQUOTE.COM', '', 0);
  UpdatePbServ3('ME.EXE', '/L@LINE', 0);
  UpdatePbServ3('MEIBM.EXE', '', 0);
  UpdatePbServ3('MVE.EXE', '-@LINE', 0);
  UpdatePbServ3('NCEDIT.EXE', '', 0);
  UpdatePbServ3('SE.EXE', '', 0);
  UpdatePbServ3('SEDIT.EXE', '', 0);
  UpdatePbServ3('TED.EXE', '', 0);
  UpdatePbServ3('VDE.EXE', '', 0);
  UpdatePbServ3('VED.EXE', '', 0);
  UpdatePbServ3('SIMON.COM', '', 0);
  UpdatePbServ3('TOOLBOX.EXE', '', 0);
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(Value+1+1), UserArea31, UserArea32, 3, 0, HostArea11,
  ' Select editor ');
  UserArea95 := UserArea31;
  WriteAt(7, 0, UserArea8);
  ProcessWindows(7, 1, 7, 23, ord(UserArea12));
  WriteAt(7, 24, UserArea9);
  for CallArea4 := 1 to 23 do begin
    WriteColourAt(2, ord(CallArea4Ch), UserArea32, YesNo(Temp4[CallArea4].a));
    WriteColourAt(9, ord(CallArea4Ch), UserArea33, Temp5.f[CallArea4].a);
    WriteColourAt(55, ord(CallArea4Ch), UserArea33, Temp3.f[CallArea4].a);
  end;
  if Temp=0 then begin
    TermKeysUpdateTermKeys20('No predefined editors found', 30, 1);
  end else begin
    FileArea14 := chr(1);
    repeat
      SetuArea9 := 0;
      for CallArea4 := 1 to Value do begin
        CnstArea2View[CallArea4] := Temp4[CallArea4].a;
      end;
      { Check the keyboard input. }
      LastKey := PickItem(1, Value, FileArea14, ord(UserArea34), 1, 6, 0);
      if LastKey<>27 then begin
        if Temp6.f[ord(FileArea14)].a+5>47 then begin
          Temp5.f[ord(FileArea14)].a := FaxTablGetFaxTabl2(Temp5.f[ord(FileArea14)].a);
        end;
        PbSeArea129 := Temp5.f[ord(FileArea14)].a;
        PbSeArea131 := Temp3.f[ord(FileArea14)].a;
      end;
    until (LastKey=27) or (LastKey=13);
  end;
  CloseWindow;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


procedure UpdatePbServ2;
var
  Temp: byte;
  Temp8: TByteArray517;
  Temp9: TFields9 absolute Temp8;
  Temp10: TItems6 absolute Temp8;

begin
  fillchar(Temp8, 516, 0);                                            { Initialise the work area. }
  Temp := 0;
  FindFirst('TLAN_???', 48, PbSeArea409);
  while (DosStatus=0) and (Temp<12) do begin
    if ord(FileArea43) and 16=16 then begin
      inc(Temp);
      Temp9.f[Temp].a := LeadingNumber(copy(HostArea53, 6, 3));
      assign(PbFiArea18, HostArea53+'\LANGUAGE.TXT');
      reset(PbFiArea18);
      if ioresult=0 then begin
        {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
        {$I+}close(PbFiArea18); {$I-}
        Temp10[Temp].a := copy(PbFiArea2, 1, 40);                     { Extract the required part of the string. }
      end else begin
        Temp10[Temp].a := copy(GetCountry5(Temp9.f[Temp].a), 1, 40);
      end;
    end;
    FindNext(PbSeArea409);
  end;
  if Temp=0 then begin
    TermKeysUpdateTermKeys19('No manual paths found (TLAN_???\)', 1);
  end else begin
    UpdateWindows;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-30, 2, char(CentreCol+30), char(Temp+3), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Select manual path ');
    for SetuArea12 := 1 to Temp do begin
      WriteAt(2, SetuArea12Value, PadRight(Temp10[SetuArea12].a, 41)+'TLAN_'+ZeroPad(Temp9.f[SetuArea12].a, 3)+'\');
    end;
    FileArea14 := chr(1);
    LastKey := PickItem(1, Temp, FileArea14, ord(UserArea34), 1, 0, 0);
    CloseWindow;
    UpdateWindows2;
    if LastKey=13 then begin
      SetuArea97 := 'TLAN_'+ZeroPad(Temp9.f[ord(FileArea14)].a, 3)+'\';
    end;
  end;
end;


procedure PbServUpdatePbServ4;

begin
  PbSeArea385 := LongStr(PbSeArea56)+'-';
  if PbSeArea56Value in [31..32, 39, 44, 46, 49, 61, 64] then begin
    PbSeArea386 := '0';
  end else if PbSeArea56=351 then begin
    PbSeArea386 := '0';
  end else if PbSeArea56=358 then begin
    PbSeArea386 := '9';
  end;
end;


procedure PbServUpdatePbServ2;
var
  Value: TByteArray1;

begin
  if PbSeArea56=44 then begin
    FidoArea9 := ConfirmChoice('Are you using Mercury/ACC for international and long distance calls', 0, 0);
    if FidoArea9 then begin
      SetuArea12 := ord(ShowDialogs5('Which service do you use          ', 'Mercury  131 Pincode service',
    'Mercury  132 Residential service', 'ACC 1601 service', 'None of these', 0, 1));
      if SetuArea12Value in [1..2] then begin
        PbSeArea91 := 'Mercury';
        PbSeArea92 := PbSeArea92+' 132 ';
        PbSeArea93 := 'Mercury';
        PbFiArea2 := '0000000000';
        { Check the keyboard input. }
        LastKey := TermKeysGetTermKeys30(PbFiArea2, 'Pincode', 16, SetuArea);
        PbSeArea94 := PbSeArea94+' 131,'+PbFiArea2+' ';
        PbSeArea387 := ' 131,'+PbFiArea2+' ';
      end else if SetuArea12=3 then begin
        PbSeArea91 := 'ACC';
        PbSeArea92 := PbSeArea92+' 1601 ';
        PbSeArea387 := ' 1601 ';
      end;
    end;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


procedure PbServUpdatePbServ5;

begin
  SetuArea42 := 0;
  SetuArea43 := 0;
  ExtPArea35 := 1;
  EngArea50 := true;
  SetuArea44 := 1;
  SetuArea45 := 0;
  SetuArea46 := 0;
  SetuArea47 := 1;
  SetuArea48 := 1;
  StarArea42 := 1;
  SetuArea49 := 0;
  SetuArea50 := 0;
  SetuArea51 := 0;
  SetuArea52 := 1;
  SetuArea53 := 0;
  DialArea42 := 0;
  SetuArea54 := 1;
  SetuArea55 := 0;
  DialArea43 := 0;
  SetuArea56 := 0;
  SetuArea57 := 0;
  SetuArea58 := 0;
  SetuArea59 := 1;
  StarArea43 := 1;
  SetuArea60 := 1;
  SetuArea61 := 1;
  SetuArea62 := 1;
  SetuArea63 := 0;
  SetuArea64 := 1;
  SetuArea65 := 1;
  SetuArea66 := true;
  SetuArea67 := true;
  SetuArea68 := 0;
  SetuArea69 := 0;
  EngArea51 := 0;
  SetuArea70 := 0;
  SetuArea71 := 0;
  PbSeArea81 := 1;
  SetuArea72 := 1;
  SetuArea73 := 0;
  SetuArea74 := 0;
  SetuArea75 := 0;
  SetuArea76 := true;
  SetuArea77 := true;
  SetuArea78 := true;
  SetuArea79 := 1;
  SetuArea80 := 0;
  SetuArea81 := ScrArea3>=6;
  SetuArea82 := 1;
  FidoArea17 := 1;
  SetuArea83 := 1;
  SetuArea84 := 0;
  SetuArea85 := 1;
  FileArea23 := 1;
  PbSeArea82 := true;
  SetuArea86 := 1;
  SetuArea87 := 1;
  SetuArea88 := 0;
  SetuArea89 := 1;
end;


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
  PbSeArea23 := 5;
  PbSeArea24 := 1;
  PbSeArea25 := 'ISDN CAPI 1.1';
  PbSeArea26 := 64000;
  PbSeArea27 := 671096832;
  PbSeArea28 := 0;
  PbSeArea29 := 3;
  PbSeArea30 := 1;
  PbSeArea31 := 'ISDN-device (cFos)';
  PbSeArea32 := 64000;
  PbSeArea34 := 134221824;
  PbSeArea35 := 0;
  PbSeArea33 := 0;
  PbSeArea36 := 3;
  PbSeArea37 := 1;
  PbSeArea38 := 'Fossil';
  PbSeArea39 := 38400;
  PbSeArea40 := 134221824;
  PbSeArea41 := 0;
  PbSeArea42 := 2;
  PbSeArea43 := chr(1);
  PbSeArea44 := 'Interrupt 14h';
  PbSeArea46 := 134219776;
  PbSeArea45 := 9600;
  PbSeArea48 := 'Fax device';
  PbSeArea47 := CnstArea5View[ord(ImpoArea4)].a;
  PbSeArea49 := 19200;
  PbSeArea51 := 'Async Modem COM2 7E1';
  PbSeArea50 := CnstArea5View[ord(ImpoArea4)].a;
  PbSeArea52 := ImpoArea4View[ord(ImpoArea4)].a;
  PbSeArea53 := 7;
  PbSeArea54 := 69;
  ProtArea46 := 1;
end;


procedure PbServClearPbServ;

begin
  fillchar(PbSeArea224, 39, 0);                                       { Initialise the work area. }
  ModeArea52 := chr(1);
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
    UserArea74View[CallArea4].a := 1;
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
  UserArea40 := 'PRN';
  UserArea37 := 1;
  UserArea38 := 1;
  UserArea39 := 'PRN';
end;


procedure PbServCloseClose3(Arg5: TStr12; Arg7: TStr40; Arg9: TStr40; Arg11: TStr40; Arg3: TStr40; Arg4: TStr40);

begin
  assign(PbSeArea417, PhonArea17+Arg5);                               { Associate the file with its DOS name. }
  reset(PbSeArea417, 2000);
  if ioresult<>0 then begin
    SetDialogs;
  end else begin
    read(PbSeArea417View, PbSeArea410);
    NodeArea7 := ioresult;
    close(PbSeArea417);
    NodeArea7 := ioresult;
  end;
  if SetuArea10=187 then begin
    for CallArea4 := 1 to 4 do begin
      { Extract the required part of the string. }
      CnstArea34View[CallArea4] := TrimRight(copy(GetKeyTables(ord(CallArea4Ch), 0)+'^M', 1, 40));
    end;
    CallArea4 := pos('/', PbSeArea411);
    if CallArea4<>0 then begin
      delete(PbSeArea411, CallArea4, 255);
    end;
    PbSeArea411 := TrimRight(PbSeArea411);
  end else begin
    if ImpoArea9<>0 then begin
      PbSeArea411 := copy(ImpoArea9View, 1, 38)+'^M';
    end;
    PbSeArea412 := PbSeArea353+'^M';
  end;
  if Arg7<>'@' then begin
    PbSeArea413 := Arg7+'^M';
    PbSeArea414 := Arg9+'^M';
  end;
  if Arg11<>'0,0' then begin
    PbSeArea415 := Arg11+'^M';
    PbSeArea416 := Arg3+'^M';
  end;
  rewrite(PbSeArea417, 2000);                                         { Start a new file. }
  if ioresult=0 then begin
    write(PbSeArea417View, PbSeArea410);
    NodeArea7 := ioresult;
    close(PbSeArea417);
    NodeArea7 := ioresult;
  end;
end;


function PbServGetPbServ: boolean;
var
  Value: TByteArray1;
  Temp11: TByteArray62;
  Temp12: TByteArray62;
  Temp13: TByteArray62;
  Total: longint;
  Temp14: TStr3;
  Value3: byte;
  Value4: byte;
  Letter: char;
  Temp15: TStr60 absolute Temp11;
  Temp16: TStr60 absolute Temp12;
  Temp17: TStr60 absolute Temp13;
  Temp18: TStr61 absolute Temp12;
  Temp19: TStr61 absolute Temp11;
  Temp20: TStr61 absolute Temp13;
  Temp21: TFields19 absolute Temp14;
  Value5: byte absolute Temp14;

  function PbServWriteWrite2: boolean;
  var
    Temp22: TByteArray1;
    Temp23: string;
    Value6: byte;
    Value7: byte absolute Temp23;

  begin
    PbServWriteWrite2 := false;
    Value7 := 0;
    StartClock(1);                                                    { Mark the start of the interval. }
    Value6 := 0;
    UpdateOpCrt5(15, 1);
    UserArea95 := UserArea32;
    LastKey := 0;
    while (ElapsedSecs(1)<4) and ((pos('OK', Temp23)=0) and (LastKey<>27)) do begin
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;
      end;
      if word(Value6)<ElapsedSecs(1) then begin
        Value6 := ElapsedSecs(1);
        {$I+}write(StdOutput, chr(46)); {$I-}
      end;
      while CompArea4(EngArea8)<>0 do begin
        CompArea3(EngArea8, InfoArea4);
        Temp23 := Temp23+InfoArea4;
      end;
    end;
    if pos('OK', Temp23)<>0 then begin                                { Locate the text in the string. }
      PbServWriteWrite2 := true;
    end;
  end;


  function GetPbServ(Arg17: byte): longint;

  begin
    case Arg17 of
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


  function PbServGetModem(Arg17: char): byte;

  begin
    PbServGetModem := 0;
    TermEngUpdateTermEng30(Arg17);
    ModeArea6 := 1200;
    ReportTermEngAddress(0);
    { Display the text with its screen attribute. }
    WriteColourAt(2, 1, UserArea32, 'Scanning COM'+LongStr(word(ord(Arg17)))+'        ');
    if PortResult=0 then begin
      TermEngWriteWrite10('ATS0=0'#13, 0);
      if PbServWriteWrite2 then begin
        WriteColourAt(36, ord(Arg17)+1+1, UserArea33, 'Modem found');
        FaxClassSetStatus7(FaxRArea6, FaxRArea21, longint(EngArea8));
        if (FaxRArea6<>nil) and FaxClassCopyText2(FaxRArea6, Value, Temp15, Temp16, Temp17, 1) then begin
          WriteColourAt(14, 11, UserArea33, PadRight(Temp18, 60));
          WriteAt(14, 12, PadRight(Temp19, 60));
          WriteAt(14, 13, PadRight(Temp20, 60));
          if FaxClassGetFaxClass22(FaxRArea6, Temp21.f, Value5, Value3, 0) then begin
            PbFiArea2Ch := chr(0);
            if Temp21.f<>0 then begin
              PbFiArea2 := '1 ';
            end;
            if Value5<>0 then begin
              PbFiArea2 := PbFiArea2+'2 ';
            end;
            if Value3<>0 then begin
              PbFiArea2 := PbFiArea2+'2.0';
            end;
            WriteAt(14, 14, PbFiArea2);
          end;
        end;
        FreeFaxClass2(FaxRArea6);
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
            WriteColourAt(14, 15, UserArea33, LongStr(ModeArea6)+'   ');
            Total := ModeArea6;
          end else begin
            CallArea4 := 10;
          end;
          WaitTicks(25);
        end;
        PbSeArea6 := 1;
        if ConfirmChoice('Use this modem as default device', 0, 1) then begin
          PbServGetPbServ := true;
          ImpoArea4 := Arg17;
          ImpoArea4View[ord(Arg17)].a := Total;
          PbSeArea6 := 0;
          if ConfirmChoice('Select modem from list', 0, 1) then begin
            ModemCfgAllocBufferKey;
          end;
          PbServGetModem := 1;
        end;
        PbSeArea6 := 0;
      end else begin
        { Display the text with its screen attribute. }
        WriteColourAt(36, ord(Arg17)+1+1, UserArea33, 'No response');
      end;
      RunTermEng7;
    end else if PortResult=8906 then begin
      WriteColourAt(36, ord(Arg17)+1+1, UserArea33, 'UART chip not found');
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
          HostArea25View[CallArea4].a := PbFiArea2View[CallArea4];
          ImpoArea4View2[CallArea4].a := ord(PbFiArea2View[CallArea4])+8;
        end;
      end;
    end;
    UpdateWindows;
    { Save the screen for the dialogue. }
    OpenWindow(2, 6, char(78), char(22), UserArea31, UserArea32, 3, 1, HostArea11, ' Modem auto installation ');
    WriteColourAt(0, 2, UserArea31, '√'+RepeatChar(ord(ProtArea), 75)+'¥');
    WriteAt(0, 7, '√'+RepeatChar(ord(ProtArea), 75)+'¥');
    WriteAt(0, 10, '√'+RepeatChar(ord(ProtArea), 75)+'¥');
    ProcessWindows(12, 3, 12, 15, ord(UserArea12));
    WriteAt(12, 2, '¬');
    WriteAt(12, 7, '¡');
    WriteAt(12, 10, '¬');
    WriteAt(12, 16, UserArea9);
    WriteColourAt(2, 11, UserArea32, 'Chip');
    WriteAt(2, 12, 'Model');
    WriteAt(2, 13, 'Revision');
    WriteAt(2, 14, 'Fax class');
    WriteAt(2, 15, 'Max baud');
    WriteAt(2, 8, 'Make sure your cable is shielded and in proper condition, especially when');
    WriteAt(2, 9, 'using baudrates above 19200');
    for CallArea4 := 1 to 4 do begin
      { Display the text with its screen attribute. }
      WriteColourAt(2, CallArea4+1+1, UserArea32, 'COM'+LongStr(CallArea4));
      WriteColourAt(14, CallArea4+1+1, UserArea33, 'Address $'+VideHelpGetVideHelp2(HostArea23View[CallArea4].a)+' IRQ '+
  LongStr(word(ord(
    HostArea25View[CallArea4].a))));
    end;
    Value4 := PbServGetModem(char(4));
    if Value4=0 then begin
      Value4 := PbServGetModem(char(2));
    end;
    if Value4=0 then begin
      Value4 := PbServGetModem(char(3));
    end;
    if Value4=0 then begin
      Value4 := PbServGetModem(char(1));
    end;
    WinPArea14 := false;
    { Display the text with its screen attribute. }
    WriteColourAt(1, ord(ScreenRows), ModeArea39, PadRight('Press any key', ord(ScreenCols)));
    ScreSaveGetScreSave;
    LastKey := 0;
    CloseWindow;
    UpdateWindows2;
  end;
end;


procedure PbServWriteName2(Arg4: byte);
var
  Temp: shortint;
  Value: byte;

begin
  Value := 0;
  if Arg4=0 then begin
    StartupReadKeyError;
  end;
  fillchar(KeysArea31, 21482, 0);                                     { Initialise the work area. }
  PbSeArea13 := 'BBC';
  StarArea37 := KeysArea5;
  GetDate(CallArea2, CallArea3, StarArea25, PhonArea);
  UserArea94 := CallArea2;
  PbFiArea20 := CallArea3;
  PbFiArea21 := StarArea25;
  KeysArea33 := DateToDays(UserArea94View);
  KeysArea25 := KeysArea33;
  StarArea38 := KeysArea25;
  ProtoMsgUpdateProtoMsg28(7);
  PbSeArea56 := PbSeArea7;
  HostArea16 := 0;
  HostArea17 := WindArea=1;
  EngArea49 := 0;
  if TaskArea<=0 then begin
    HostArea18 := 1;
  end;
  HostArea19 := 'UTILS\BLANKER.EXE';
  DialArea28 := 42;
  PbSeArea18 := 20;
  DialArea32 := 3;
  PbSeArea14 := 'Tseng 4000    100x40';
  PbSeArea15 := 'XGA           132x25';
  PbSeArea16 := 'Reset          80x25';
  PbSeArea17 := '132 columns   132x25';
  ProtArea23 := chr(177);
  if TaskArea=2 then begin
    HostArea23 := 1;
    WindowsUpdateWindows47(850);
  end;
  PbServUpdatePbServ5;
  DialArea40 := 8;
  FileArea33 := true;
  if Arg4=0 then begin
    if WindArea=0 then begin
      FileArea14 := chr(2);
    end else begin
      FileArea14 := chr(1);
    end;
    repeat
      FileArea14 := ShowDialogs5('Select video display adaptor / blind support', 'Color / VGA-Mono',
    'LCD/composite/black & white', 'Monochrome', 'Blind support', 0, ord(FileArea14));
    until FileArea14<>#0;
    case FileArea14 of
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
        ExtPArea23 := 1;
        for CallArea4 := 1 to 16 do begin
          CnstArea41View[CallArea4].a := 7;
        end;
      end;
    end;
    UpdateMouseDrv2;
    DialArea2 := 0;
    UserArea95 := chr(7);
    UpdateOpCrt10;
    RunWindows4;
    PbSeArea55 := 25;
    TermKeysUpdateTermKeys20('Try ''TERMINAT ?'' for all commandline switches', 50, 1);
    WinPickUpdateWinPick20;
    CallArea4 := GetCountry4(PbSeArea7);
    if CallArea4<>0 then begin
      FidoArea9 := false;
      if PbSeArea7=1 then begin
        FidoArea9 := ConfirmChoice('Are you living in USA or Canada ?', 0, 0);
        if FidoArea9 then begin
          TermKeysUpdateTermKeys19('Installing with defaults for USA and Canada', 1);
        end;
      end else if PbSeArea7=49 then begin
        SetuArea12 := ord(ShowDialogs2('Which country are you living in', 'Germany', 'Austria', 'Other country', 0, 1));
        if (SetuArea12=1) or (SetuArea12=2) then begin
          if SetuArea12=2 then begin
            PbSeArea56 := 43;
            PbSeArea7 := 43;
          end;
          CallArea4 := GetCountry4(PbSeArea7);
          FidoArea9 := true;
          TermKeysUpdateTermKeys19('Installing with defaults for: '+GetCountry9(CallArea4), 1);
        end;
      end else if PbSeArea7=44 then begin
        SetuArea12 := ord(ShowDialogs2('Which country are you living in', 'Great Britain / UK', 'Ireland / Eire',
  'Other country',
    0, 1));
        if (SetuArea12=1) or (SetuArea12=2) then begin
          if SetuArea12=2 then begin
            PbSeArea56 := 353;
            PbSeArea7 := 353;
          end;
          CallArea4 := GetCountry4(PbSeArea7);
          FidoArea9 := true;
          TermKeysUpdateTermKeys19('Installing with defaults for: '+GetCountry9(CallArea4), 1);
        end;
      end else if PbSeArea56=61 then begin
        FileArea14 := ShowDialogs2('Which country are you living in', 'Australia', 'New Zealand', 'Other country', 1, 1);
        if FileArea14=#2 then begin
          PbSeArea56 := 64;
        end;
        FidoArea9 := FileArea14<>#3;
      end else begin
        FidoArea9 := ConfirmChoice('You are living in '''+GetCountry9(CallArea4)+''' right ?', 0, 1);
        if FidoArea9 then begin
          TermKeysUpdateTermKeys19('Installing with defaults for: '+GetCountry9(CallArea4), 1);
        end;
      end;
      if not FidoArea9 then begin
        UserArea95 := StarArea7;
        PositionWindows2;
        {$I+}writeln(StdOutput, 'The first time you run Terminate you must install COUNTRY in CONFIG.SYS.'); {$I-}
        {$I+}writeln(StdOutput, 'A lot of the setup information is taken from COUNTRY.SYS, just install'); {$I-}
        {$I+}writeln(StdOutput, 'in your CONFIG.SYS, boot, run Terminate once, remove CONNTRY again, boot.'); {$I-}
        {$I+}writeln(StdOutput, 'Remember COUNTRY does not take up any memory in your computer, but just'); {$I-}
        {$I+}writeln(StdOutput, 'replaces the currency, decimalpoints, time-seperators etc.'); {$I-}
        {$I+}writeln(StdOutput, 'Terminate will determine which international dialprefixes depending on the'); {$I-}
        {$I+}writeln(StdOutput, 'country code, that is another reason, why this is so important.'); {$I-}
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
    OpenWindow(2, 6, char(56), char(20), UserArea31, UserArea32, 3, 1, HostArea11, ' New configuration ');
    UserArea95 := UserArea32;
    WriteAt(2, 2, 'Welcome to Terminate, the final terminal program');
    WriteAt(2, 5, 'Defaults have been generated');
    WriteAt(2, 10, 'Please do not get confused over all the commands,');
    WriteAt(2, 11, 'options, features, terms. Generally if you do not');
    WriteAt(2, 12, 'understand an option, do NOT change it.');
  end;
  for Temp := 0 to 7 do begin
    HostArea23View[Temp+1].a := CnstArea42View[Temp];
    HostArea25View[Temp+1].a := CnstArea43View[Temp];
    ImpoArea4View2[Temp+1].a := CnstArea44View[Temp];
  end;
  if StarArea21 then begin
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, char(7), char(7), 0, 0, char(0), '');
    RunWindows4;
    UserArea95 := chr(7);
    WriteAt(1, 1, 'Some PS/2 machines will hang if you try to access a comport that does not exist');
    WriteAt(1, 2, 'If your PS/2 machine hangs, remove TERMINAT.CFG or use the commandline switch');
    WriteAt(1, 3, '/CONFIG.    Type ''TERMINAT ?'' to see all commandline options.');
    WriteAt(1, 4, 'Read ERRORS.DOC if you have problems. A common problem for PS/2 owners is');
    WriteAt(1, 5, 'forgetting to exclude memory regions when using a memory manager.');
    WriteAt(1, 6, 'Try DEVICE = C:\QEMM\QEMM386.SYS RAM X=B000-FFFF and you will know if it''s QEMM!');
    UserArea95 := chr(9);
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
      PbSeArea19 := PbSeArea;
      PbSeArea22 := PbSeArea2;
      PbSeArea20 := PbSeArea3;
      PbSeArea21 := PbSeArea4;
    end;
    CloseWindow;
  end;
  PbServUpdateModem2;
  SetuArea21 := 0;
  UserArea36 := 1048576030;
  if not GetXmsDrv and not DetectEms then begin
    SwapMode := 0;
  end else begin
    SwapMode := 1;
  end;
  SetuArea23 := PbSeArea12;
  SetuArea24 := 30;
  SetuArea25 := #13;
  SetuArea26 := 250000;
  FileArea22 := chr(254);
  SetuArea27 := chr(176);
  SetuArea28 := 15;
  PbSeArea55 := 15;
  SetuArea29 := 64;
  ScrArea15 := '.';
  if CpuPArea13<>0 then begin
    ScrArea15 := PbSeArea9;
  end;
  PbSeArea57 := ',';
  if CpuPArea12<>0 then begin
    PbSeArea57 := PbSeArea8;
  end;
  DialArea41 := '-';
  if CpuPArea14<>0 then begin
    DialArea41 := PbSeArea10;
  end;
  ProtArea22 := ':';
  if CpuPArea15<>0 then begin
    ProtArea22 := PbSeArea11;
  end;
  CallArea16 := chr(196);
  ScrArea16 := -1;
  PbSeArea58 := -1;
  SetuArea37 := 1;
  SetuArea38 := 3;
  SetuArea39 := 1;
  SetuArea40 := 3;
  PbSeArea59 := 'Help';
  PbSeArea60 := '@HELP';
  PbSeArea61 := 'Tutr';
  PbSeArea62 := 'C:\T-TUTOR\T-TUTOR.BAT !M!CD';
  PbSeArea63 := 'FmtA';
  PbSeArea64 := 'Format A:';
  PbSeArea65 := 'zAdd';
  PbSeArea66 := 'Pkzip -a !Q @!@listfile.txt !M';
  PbSeArea67 := 'zMov';
  PbSeArea68 := 'Pkzip -m !Q @!@listfile.txt !M';
  PbSeArea69 := 'zUnp';
  PbSeArea70 := 'PkUnzip !F !D2\ !M';
  PbSeArea71 := 'VPic';
  PbSeArea72 := 'VPIC !F !M';
  PbSeArea73 := 'Pack';
  PbSeArea74 := 'SHEZ !F !M';
  PbSeArea75 := 'Blnk';
  PbSeArea76 := 'UTILS\BLANKER';
  PbSeArea77 := 'NCD';
  PbSeArea78 := 'NCD !M';
  PbSeArea79 := 'DEFRAG !M';
  PbSeArea80 := 'SCANDISK !M';
  PbSeArea83 := 'Default';
  for CallArea4 := 2 to 5 do begin
    CnstArea24View[CallArea4].a := 'Definable';
  end;
  ImpoArea5 := 'ATZ^M';
  PbSeArea84 := 'ATZ^M~~~AT S7=60 S0=0 V1 X4^M';
  PbSeArea85 := 'AT&C1&D2S0=0S7=60V1X4Z^M';
  PbSeArea86 := 'ATS0=0Q0E1X4^M';
  PbSeArea87 := 'ATE1X1Q0V1S7=60^M';
  PbSeArea88 := 'cFos';
  PbSeArea89 := 'AT&F X6 &D2&W^M';
  for CallArea4 := 1 to 10 do begin
    CnstArea12View[CallArea4].a := 'ATDT';
  end;
  PbSeArea90 := 'Default';
  PbSeArea91 := 'Definable';
  PbSeArea92 := 'ATDT0W';
  PbSeArea93 := 'ISDN CAPI 1.1';
  PbSeArea94 := 'ATB0D';
  PbSeArea95 := 'Force 14400';
  PbSeArea96 := 'Disable VFC';
  PbSeArea97 := 'Disable V34';
  PbSeArea98 := 'Disable V42b';
  PbSeArea99 := 'Disable MNP5';
  PbSeArea101 := 'ATDP';
  PbSeArea100 := 'Pulse';
  PbSeArea103 := 'ATB3D';
  PbSeArea102 := 'ISDN bundling';
  PbSeArea104 := GetCountry6(PbSeArea56);
  for CallArea4 := 1 to 3 do begin
    PbSeArea104View[CallArea4].a := '^M';
  end;
  PbSeArea105 := 'Default';
  PbSeArea106 := 'Voice';
  PbSeArea107 := ';,,,,,H^M';
  PbSeArea108 := 0;
  DialArea44 := 'CONNECT';
  PbSeArea109 := 'NO CARRIER';
  PbSeArea110 := 'BUSY';
  PbSeArea111 := 'VOICE';
  PbSeArea112 := 'NO DIAL';
  PbSeArea113 := 'NO ANSWER';
  PbSeArea114 := 'BLACKLIST';
  ModeArea43 := 100;
  ModeArea44 := '^M~~~+++~~~ATH0^M';
  ModeArea45 := 'RING^M';
  ModeArea46 := 'OK^M';
  DialArea45 := '^M~^M~';
  DialArea46 := 131117;
  DialArea47 := 60;
  ModeArea47 := '~ATA^M';
  ModeArea48 := '~~~+++~~~';
  ModeArea49 := 'ATO^M';
  ModeArea50 := chr(0);
  FindFirst('DOWNLOAD\*.*', 63, PbSeArea409);                         { Start the directory search. }
  if DosStatus<>3 then begin
    for CallArea4 := 1 to 8 do begin
      CnstArea23View[CallArea4] := 'DOWNLOAD\';
    end;
    PbSeArea115 := 'DOWNLOAD\PICTURES\';
    PbSeArea116 := 'DOWNLOAD\SOUND\';
  end;
  PbSeArea118 := 'DOWNLOAD\PICTURES\';
  PbSeArea120 := 'DOWNLOAD\SOUND\';
  for CallArea4 := 3 to 10 do begin
    CnstArea45View[CallArea4].a := 'DOWNLOAD\';
  end;
  for CallArea4 := 11 to 16 do begin
    CnstArea45View[CallArea4].a := 'IN\';
  end;
  for CallArea4 := 17 to 19 do begin
    CnstArea45View[CallArea4].a := 'DOWNLOAD\';
  end;
  PbSeArea117 := '*PICTURES';
  PbSeArea119 := '*SOUND';
  PbSeArea121 := '*MAIL';
  PbSeArea122 := '*.TIC';
  PbSeArea123 := '*.QW?';
  PbSeArea124 := '*.OP?';
  PbSeArea125 := 'NODE*.*';
  PbSeArea126 := 'Z?-DIFF.*';
  PbSeArea127 := '*ARCHIVE';
  PbSeArea128 := '*.*';
  SetuArea91 := 'UPLOAD\';
  ScriArea5 := 'SCRIPT\';
  SetuArea92 := 'PROTOCOL\';
  FindFirst('CAPTURE\*.*', 63, PbSeArea409);                          { Start the directory search. }
  if DosStatus<>3 then begin
    SetuArea93 := 'CAPTURE\';
  end;
  SetuArea108 := 'TERMINAT.';
  DialArea48 := 'TERMINAT.LOG';
  FindFirst('PHONE\*.*', 63, PbSeArea409);
  if DosStatus<>3 then begin
    PhonArea17 := 'PHONE\';
  end;
  SetuArea95 := 'TERMINAT.SWP';
  FindFirst('UTILS\*.*', 63, PbSeArea409);                            { Start the directory search. }
  if DosStatus<>3 then begin
    SetuArea96 := 'UTILS\';
  end;
  assign(PbFiArea18, SetuArea96+'UPLOAD.TXT');
  reset(PbFiArea18);
  if ioresult<>0 then begin
    rewrite(PbFiArea18);
    if ioresult=0 then begin
      CallArea4 := 0;
      FindFirst('GIVEAWAY\*.*', 32, PbSeArea409);                     { Start the directory search. }
      while (DosStatus=0) and (CallArea4<20) do begin
        inc(CallArea4);
        writeln(PbFiArea18, 'GIVEAWAY\'+HostArea53);
        FindNext(PbSeArea409);
      end;
    end;
  end;
  close(PbFiArea18);
  NodeArea7 := ioresult;
  FindFirst('MANUAL\*.*', 63, PbSeArea409);                           { Start the directory search. }
  if DosStatus<>3 then begin
    SetuArea97 := 'MANUAL\';
  end;
  SetuArea104 := 'DANBBS.REP';
  FindFirst(PhonArea17+'AVATAR.KBD', 32, PbSeArea409);
  if DosStatus=2 then begin
    SetDialogs;
    assign(PbSeArea417, PhonArea17+'AVATAR.KBD');
    rewrite(PbSeArea417, 2000);
    if ioresult=0 then begin                                          { Check the file operation. }
      write(PbSeArea417View, PbSeArea410);
      close(PbSeArea417);
      NodeArea7 := ioresult;
    end;
  end;
  ProtArea26 := 1;
  ProtArea25 := chr(24);
  ProtArea27 := 1;
  ProtArea34 := 1;
  ProtArea35 := 1;
  ProtArea37 := 1;
  ProtArea40 := 'rz'#13'**'#24;
  ProtArea41 := 1;
  ProtArea42 := 0;
  ProtArea43 := 10;
  for CallArea4 := 1 to 10 do begin
    ProtArea43View[CallArea4].a := true;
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
  PbSeArea170 := 'PD Zmodem';
  PbSeArea171 := 'A Mandrella protocol';
  PbSeArea172 := 'LYNX.EXE';
  PbSeArea175 := 'R /!B /!P /R /S /H';
  PbSeArea174 := 'S /!B /!P /R /S /H';
  PbSeArea173 := 76;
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
  ProtArea44 := 1;
  ProtArea45 := 1;
  PbServClearPbServ;
  UserArea41 := 'ATS0=0^M';
  UserArea44 := GetDialogs;
  HostArea26 := true;
  HostArea27 := 'HOST\';
  UserArea43 := 'DOWNLOAD\';
  UserArea42 := 'UPLOAD\';
  HostArea28 := 1;
  UserArea45 := 1;
  HostArea29 := 5;
  UserArea48 := 1;
  UserArea49 := 'RCVFAX 2 /p:1 /r:0 /w:c:\terminat\fax';
  UserArea50 := 2;
  UserArea51 := 78;
  UserArea52 := 60;
  for CallArea4 := 1 to 3 do begin
    CnstArea48View[CallArea4].a := 'Free';
  end;
  PbSeArea302 := 'Boot';
  PbSeArea303 := 'UTILS\BOOTW.COM';
  PbSeArea304 := 'Doorway';
  PbSeArea305 := 'HOST\DOOR.BAT !P !B !H !I !M';
  PbSeArea306 := 'Cleanup';
  PbSeArea307 := 'HOST\CLEANUP.BAT !M';
  UserArea73 := 1;
  UserArea75 := 1;
  UserArea55 := 50;
  UserArea56 := 90;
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
  IemsArea11 := chr(1);
  SessArea15 := true;
  UserArea57 := 10;
  UserArea64 := 'TERMINATE Mail System';
  PbSeArea353 := GetCountry5(PbSeArea56);
  PbSeArea354 := 0;
  randomize;
  PbSeArea358 := 7274732;
  PbSeArea359 := 9999;
  PbSeArea360 := 'Guest';
  PbSeArea361 := 'Guest';
  PbSeArea363 := 'Terminat';
  PbSeArea364 := 'Terminat';
  if PbSeArea7=49 then begin
    PbSeArea366 := 'Gast';
    PbSeArea367 := 'Gast';
  end;
  SetuArea12 := GetCountry7(PbSeArea7);
  for CallArea4 := 1 to 12 do begin
    with PView3(@CnstArea32View[CallArea4].a)^ do begin
      FieldWord := SetuArea12;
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
  if (PbSeArea56=49) or ((PbSeArea56=44) or (PbSeArea56=45)) then begin
    PbSeArea374 := 'COST-'+ZeroPad(PbSeArea56, 3)+'.CST';
  end else begin
    PbSeArea374 := 'COST-001.CST';
  end;
  HostArea31 := 'COST-045.CST';
  HostArea32 := 'COST-049.CST';
  FindFirst(PbSeArea374, 32, PbSeArea409);                            { Start the directory search. }
  if DosStatus<>0 then begin
    FindFirst(SetuArea96+PbSeArea374, 32, PbSeArea409);
    if DosStatus<>0 then begin
      PbSeArea373 := 0;
    end;
  end;
  FaxCArea26 := 0;
  FidoArea20 := 1;
  HostArea33 := 1;
  HostArea34 := 1;
  if PbSeArea7=972 then begin
    CallArea17 := 'á"ô';
  end else begin
    CallArea17 := CpuPArea11;
  end;
  PbSeArea375 := CpuPArea19;
  HostArea36 := '$';
  HostArea37 := 0;
  HostArea40 := 12;
  if PbSeArea56=31 then begin
    PbSeArea375 := 2;
    PbSeArea376 := 15;
    PbSeArea377 := 15;
  end else if PbSeArea56=44 then begin
    PbSeArea375 := 4;
  end else if PbSeArea56=45 then begin
    PbSeArea375 := 3;
    HostArea38 := 125;
  end else if PbSeArea56=49 then begin
    PbSeArea375 := 2;
    PbSeArea377 := 12;
    PbSeArea376 := 12;
  end;
  XferArea6 := 'TERMINAT.ASC';
  SetuArea110 := 'PKZIP -m -3 !M';
  SetuArea111 := 'PKUNZIP !M';
  ScrArea18 := 'TERMINAT.HIS';
  for CallArea4 := 1 to 8 do begin
    with PView4(@CnstArea49View[CallArea4])^ do begin
      FieldValue29 := 1;
      FieldValue30 := 1;
    end;
  end;
  PbSeArea378 := 'DAN BBS';
  PbSeArea379 := '43430063';
  if PbSeArea7<>45 then begin
    PbSeArea380 := 0;
    PbSeArea379 := PbSeArea104+'45 43430063';
  end;
  FidoArea22 := 1;
  UserArea70 := 1;
  UserArea61 := 1;
  UserArea71 := 1;
  UserArea63 := 'IN\';
  NodeArea10 := 'OUT\ZONE\';
  PbSeArea381 := 'TERMAIL\NODELIST.*';
  ImpoArea11 := 'TERMAIL\TER-NODE.*';
  if PbSeArea56=45 then begin
    PbSeArea383 := 'DK-POINT.LST';
    PbSeArea382 := 1;
  end;
  PbSeArea384 := 'TERMAIL\Z'+LongStr(FidoArea19)+'-LIST.*';
  for CallArea4 := 1 to 2 do begin
    CnstArea25View[CallArea4].a := true;
  end;
  FidoArea23 := 'PASSWORD.TXT';
  PbServUpdatePbServ4;
  PbSeArea388 := 'ISDNC';
  PbSeArea389 := 'ISDNB';
  PbSeArea390 := 'ISDNA';
  PbSeArea391 := 'V34';
  PbSeArea392 := 'VFC';
  PbSeArea393 := 'V32T';
  PbSeArea394 := 'PEP';
  PbSeArea395 := 'H16';
  PbSeArea396 := 'H14';
  PbSeArea397 := 'HST';
  PbSeArea398 := 'ZYX';
  PbSeArea399 := 'V32B';
  PbSeArea400 := 'V32';
  PbSeArea401 := '*';
  for CallArea4 := 1 to 16 do begin
    CnstArea50View[CallArea4].a := 1;
  end;
  for CallArea4 := 1 to 10 do begin
    CnstArea51View[CallArea4].a := 1;
    CnstArea52View[CallArea4].a := 100;
  end;
  UserArea65 := true;
  FidoArea24 := 3;
  UserArea66 := 'TERMAIL\TM.EXE !M !E';
  UserArea67 := 'TERMAIL\TM.EXE /TOSS !M !E';
  UserArea68 := 'TERMAIL\TM.EXE /SCAN !M !E';
  FidoArea25 := '2:236/111';
  FileArea29 := 'DANHOME.EXE';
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
  FaxRArea21 := 'TERMINATE';
  FaxVArea16 := 1;
  FaxRArea22 := 3;
  FaxVArea15 := 60;
  FaxDArea5 := 60;
  FaxPArea6 := 60;
  FaxVArea9 := 1728;
  FaxVArea12 := 0;
  FaxVArea13 := 60;
  FaxVArea11 := 60;
  case StarArea11 of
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
  FaxRArea29 := 'FAX\FAXPRINT.BAT !M';
  FindFirst('FAX\*.*', 63, PbSeArea409);                              { Start the directory search. }
  if DosStatus<>3 then begin
    FaxCArea32 := 'FAX\';
  end;
  FindFirst('FAX\IN\*.*', 63, PbSeArea409);
  if DosStatus<>3 then begin
    FaxRArea24 := 'FAX\IN\';
  end;
  FindFirst('FAX\OUT\*.*', 63, PbSeArea409);
  if DosStatus<>3 then begin
    FaxVArea18 := 'FAX\OUT\';
  end;
  FaxVArea20 := 'FAXSHOW';
  if (PbSeArea5=850) or ((PbSeArea5=857) or ((PbSeArea5=860) or ((PbSeArea5=863) or (PbSeArea5=865)))) then begin
    PbSeArea402 := 'T-'+LongStr(PbSeArea5)+'.FNT';
  end else begin
    PbSeArea402 := 'T-437.FNT';
  end;
  if PbSeArea56=90 then begin
    PbSeArea402 := 'T-857.FNT';
  end;
  if PbSeArea56=972 then begin
    PbSeArea402 := 'HEBREW.FNT';
  end;
  PbSeArea403 := 0;
  FaxVArea19 := 'LOGO.PCX';
  FaxRArea25 := 'COVER.TXT';
  FaxRArea26 := 'TERMINAT';
  FaxCArea28 := 'MULTI.LST';
  FaxCArea29 := 'MULTIFAX.TXT';
  FaxCArea30 := 'COVER.TXT';
  FaxCArea31 := 60;
  FaxRArea27 := 1;
  FaxRArea28 := 'PRN';
  FaxRArea30 := 1;
  FaxRArea31 := false;
  FaxRArea32 := false;
  FaxRArea33 := 1;
  PbSeArea404 := 68;
  PbSeArea405 := 'DEMO';
  PbSeArea406 := 'PreScription demo';
  fillchar(PbSeArea408, ofs(ScrArea24)-ofs(PbSeArea408), 1);          { Initialise the work area. }
  FileArea30 := chr(1);
  FileArea31 := chr(1);
  FileArea32 := false;
  ShellDirectory := '\';
  FileArea36 := '\';
  FileArea38 := 1000000;
  FileArea40 := true;
  ZoneArea := -1;
  ZoneArea3 := -1;
  UserArea58 := 21914;
  FileArea26 := 'FILELIST\';
  mkdir('FILELIST');
  NodeArea7 := ioresult;                                              { Check the file operation. }
  if Value<>0 then begin
    PbSeArea81 := 0;
    SetuArea42 := 1;
    ExtPArea23 := 1;
    DgroArea137 := 1;
    PbSeArea82 := false;
    ZmodArea7 := false;
    StarArea26 := 0;
    OpCrArea11 := 1;
    HostArea16 := 1;
    EngArea4 := true;
    HostArea14 := true;
    if ConfirmChoice('Do you want keyclicks', 0, 0) then begin
      DgroArea127 := 1;
      SetuArea46 := 1;
    end;
    DialArea40 := 0;
    FileArea33 := false;
    FileArea22 := chr(42);
    RunWindows3;
    UpdateWindows;
    TFaxUpdateTFax(CentreCol-25, ord(ScreenRows) shr 1-1-1);
    TFaxUpdateTFax(CentreCol+5, ord(ScreenRows) shr 1-1-1);
    UserArea95 := chr(7);
    WriteAt(1, 1, 'We hope that Terminate will be your eyes to the world. Read next lines');
    WriteAt(1, 2, 'To make things a little easier for you to setup, everything is allready');
    WriteAt(1, 3, 'changed to best performance. Terminate has been developed together with');
    WriteAt(1, 4, 'several blind people, who all have got the changes that they requested.');
    WriteAt(1, 5, 'Please if you have any suggestions that particular can help blind people');
    WriteAt(1, 6, 'send a letter to us at once, so it can be included at soon as possible.');
    WriteAt(1, 7, 'SerWiz Comm, the worldwide distributor of Terminate. Press any key to continue');
    UpdateOpCrt5(1, 1);
    ScreSaveGetScreSave;
    WinPickUpdateWinPick20;
    UpdateWindows2;
    if ShowDialogs(PadRight('Color palette', 70), 'Blind palette or press cursor down',
    'Monochrome palette or press cursor up', 1, 1)=1 then begin
      ProtoMsgUpdateProtoMsg28(14);
    end else begin
      ProtoMsgUpdateProtoMsg28(8);
    end;
    TermKeysUpdateTermKeys20('REMEMBER TO READ DOCS\BLIND.DOC before you start', 30, 1);
  end;
  PbSeArea129 := 'Q.EXE !M!E';
  PbSeArea131 := '-N@LINE';
  PbSeArea130 := '@LIST';
  if Arg4=0 then begin
    UpdatePbServ2;
    ImpoArea4 := chr(255);
    if pos('/NOIMPORT ', StarArea47)=0 then begin                     { Locate the text in the string. }
      ImportPBReadBlockPassword;
    end;
    if Arg4=0 then begin
      PbSeArea129Value := 0;
      UpdatePbServ;
      if PbSeArea129Value=0 then begin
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
          PbSeArea131Value := 0;
        end;
        PbSeArea129 := PbFiArea2;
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
          CnstArea50View[CallArea4].a := 3;
        end;
      end else begin
        ImpoArea4 := chr(1);
      end;
      FidoArea9 := false;
      if TaskArea<>0 then begin
        PbFiArea := 2;
      end;
      if ShowDialogs('Default device installation                     ', 'Autodetect modem on port COM1-COM4',
    'UART, CAPI, ISDN, Fossil, Int 14h, Digiboard', 0, PbFiAreaValue)=1 then begin
        FidoArea9 := PbServGetPbServ;
      end;
      if not FidoArea9 then begin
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
            PbSeArea82 := false;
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
    PbSeArea43 := CnstArea5View[ord(ImpoArea4)].a;
    PbSeArea45 := ImpoArea4View[ord(ImpoArea4)].a;
    PbSeArea47 := CnstArea5View[ord(ImpoArea4)].a;
    PbServUpdatePbServ2;
    FileArea39 := ImpoArea4View[ord(ImpoArea4)].a div 10;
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
    PbSeArea407 := copy(ImpoArea9View, 1, 36);                        { Extract the required part of the string. }
    PbFiArea2 := PbSeArea353;
    repeat
      TermKeysGetTermKeys30(PbSeArea353, 'City, State or City, Country', 40, SetuArea);
      if PbFiArea2=PbSeArea353 then begin
        TermKeysUpdateTermKeys20('PLEASE enter CITY,STATE or CITY,COUNTRY', 25, 1);
      end;
    until PbFiArea2<>PbSeArea353;
    repeat
      TermKeysGetTermKeys30(PbSeArea354, 'Your phone numbers (voice, data, fax)', 40, [32..33, 35, 40..43, 45..46, 48..57,
  65..90, 97..122]);
    until PbSeArea354<>0;
    if PbSeArea368<>0 then begin
      HostArea55 := PbSeArea368View;
    end else begin
      HostArea55 := '@';
    end;
    NodeArea14 := 0;
    if ConfirmChoice('Do you have an Internet address', 0, 0) then begin
      { Check the keyboard input. }
      LastKey := TermKeysGetTermKeys30(HostArea55, 'Internet address, RETURN=None/Accept (example: bo@serwiz.thegap.com)',
  70, SetuArea);
      if HostArea55<>'@' then begin
        PbSeArea368View := copy(HostArea55, 1, 50);
        LastKey := TermKeysGetTermKeys30(NodeArea14, 'Internet password', 70, SetuArea);
        PbSeArea370 := copy(NodeArea14View, 1, 24);
      end;
    end;
    PbSeArea418 := '0,0';
    ProtArea53 := 0;
    if ConfirmChoice('Do you have an CompuServe address', 0, 0) then begin
      { Check the keyboard input. }
      LastKey := TermKeysGetTermKeys30(PbSeArea418, 'CompuServe address, RETURN=None/Accept (example: 100332,3335)', 70,
  SetuArea);
      if PbSeArea418<>'0,0' then begin
        PbSeArea355 := LeadingNumber(StrUtilGetStrUtil52(PbSeArea418, 1));
        PbSeArea356 := LeadingNumber(StrUtilGetStrUtil52(PbSeArea418, 2));
        PbSeArea371 := copy(PbSeArea418, 1, 50);
        LastKey := TermKeysGetTermKeys30(ProtArea53, 'CompuServe password', 70, SetuArea);
        PbSeArea372 := copy(ProtArea53View, 1, 24);
      end;
    end;
    FidoArea29 := TermKeysGetTermKeys9(FidoArea19View);
    if ConfirmChoice('Do you have an Fidonet address', 0, 0) then begin
      { Check the keyboard input. }
      LastKey := TermKeysGetTermKeys30(FidoArea29, 'Fidonet-style address, RETURN=None/Accept (example: 2:236/111.9999)',
  70, SetuArea);
    end;
    ClearTermKeys(FidoArea29, FidoArea19);
    for CallArea4 := 1 to 5 do begin
      CnstArea54View[CallArea4] := copy(CnstArea54View[CallArea4], 1, 40);
    end;
    PbServCloseClose3('ANSI.KBD', HostArea55, NodeArea14View, PbSeArea418, ProtArea53View, FidoArea29);
    PbServCloseClose3('AVATAR.KBD', HostArea55, NodeArea14View, PbSeArea418, ProtArea53View, FidoArea29);
    PbServCloseClose3('VT100.KBD', HostArea55, NodeArea14View, PbSeArea418, ProtArea53View, FidoArea29);
    DialogsUpdateDigits(UserArea58, ' Birthday (when were you born) ');
    ShowImportPB2;
    assign(PbFiArea18, 'TERMAIL\TM.CFG');                             { Associate the file with its DOS name. }
    assign(FidoArea28, 'TERMAIL\TM.NEW');
    reset(PbFiArea18);
    if ioresult=0 then begin
      rewrite(FidoArea28);
      if ioresult=0 then begin
        if ExtPArea23<>0 then begin
          {$I+}writeln(FidoArea28, #13#10'% Inserted by Terminate installation'#13#10'BlindSupport'#13#10#13#10); {$I-}
        end;
        {$I+}while not eof(PbFiArea18) do begin{$I-}
          {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
          if (UpdateApmiApmo4(WordAt(PbFiArea2, 1))='USER') and (WordAt(PbFiArea2, 2)='1') then begin
            {$I+}writeln(FidoArea28, PbFiArea2); {$I-}
            {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
            {$I+}writeln(FidoArea28, 'Name        '+ImpoArea9View); {$I-}
            {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
            FidoArea31 := FidoArea19View;
            {$I+}writeln(FidoArea28, 'Address     '+TermKeysGetTermKeys9(FidoArea31)); {$I-}
            {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
            CallArea4 := FidoArea34;
            FidoArea34 := 0;
            {$I+}writeln(FidoArea28, 'Route-To    '+TermKeysGetTermKeys9(FidoArea31)); {$I-}
            FidoArea34 := CallArea4;
            for CallArea4 := 1 to 6 do begin
              {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
              {$I+}writeln(FidoArea28, PbFiArea2); {$I-}
            end;
            {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
            if (PbSeArea368=0) or (PbSeArea369=64) then begin
              PbFiArea2 := ReplaceChars(ImpoArea9View, [32], 95)+'@p'+LongStr(FidoArea34)+'.f'+LongStr(FidoArea33)+'.n'+
    LongStr(FidoArea32)+'.z'+LongStr(FidoArea31Word)+'.fidonet.org';
            end else begin
              PbFiArea2 := PbSeArea368View;
            end;
            {$I+}writeln(FidoArea28, 'ReplyAddr   '+PbFiArea2); {$I-}
          end else if UpdateApmiApmo4(WordAt(PbFiArea2, 1))='EDITOR' then begin
            {$I+}writeln(FidoArea28, 'Editor      '+WordAt(PbSeArea129, 1)+' @FILE'); {$I-}
            {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
            PbFiArea2 := 'LineCommand';
            if PbSeArea131Value=0 then begin
              PbFiArea2 := '% '+PbFiArea2;
            end else begin
              PbFiArea2 := PbFiArea2+' '+PbSeArea131;
            end;
            {$I+}writeln(FidoArea28, PbFiArea2); {$I-}
          end else if UpdateApmiApmo4(WordAt(PbFiArea2, 1))='REALTIME24' then begin
            if MenuArea then begin
              {$I+}writeln(FidoArea28, PbFiArea2); {$I-}
            end else begin
              {$I+}writeln(FidoArea28, '% RealTime24'); {$I-}
            end;
          end else begin
            {$I+}writeln(FidoArea28, PbFiArea2); {$I-}
          end;
        end;
        close(FidoArea28);                                            { Release the file handle. }
        NodeArea7 := ioresult;
      end;
      close(PbFiArea18);
      NodeArea7 := ioresult;
      if NodeArea7=0 then begin
        erase(PbFiArea18View);
        rename(FidoArea28View, 'TERMAIL\TM.CFG');
        NodeArea7 := ioresult;
      end;
    end;
    PbSeArea130 := '@LIST';
    UserArea7 := 0;
    PbSeArea357 := 'Secret';
    repeat
      TermKeysGetTermKeys30(PbSeArea357, 'Default password', 24, SetuArea);
    until DialogsAllocBufferPassword(PbSeArea357, 24, 1) and (PbSeArea357Value<>0);
    UserArea7 := 1;
    KeysArea39 := GetStrUtil13(ImpoArea9View, ptr(0, 666));
    CloseWindow;
    RunWindows3;
  end else begin
    ImpoArea4 := chr(1);
    assign(StarArea44, 'UPGRADE.CFG');                                { Associate the file with its DOS name. }
  end;
  TermKeysSetWrite(0);
end;

end.
