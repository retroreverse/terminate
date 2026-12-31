{ Start-up. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit Startup;
interface
uses Imports;
function StartupGetStartup4(Arg12: byte; Arg11: byte): byte;
procedure StartupGetDirectoryInformation;
function StartupGetStartup5(Arg11: string): longint;
procedure StartupUpdateStartup7;
procedure StartupReadKeyError;
function StartupSetReset2: boolean;
procedure StartupUpdateStartup8;
procedure StartupWriteLine;
procedure StartupSetWindowError;
procedure StartupWriteTime;
procedure StartupClearStart;
procedure RunStartup3;
procedure StartupUpdateStartup10;
implementation
procedure StartupWriteLineData; near; forward;
procedure StartupFindFileConfiguration; near; forward;
procedure StartupUpdateStartup9; near; forward;
procedure StartupAssignFile2; near; forward;

{ Dispatch on Value. }
function StartupGetStartup4(Arg12: byte; Arg11: byte): byte;
var
  Temp: TByteArray1;  { temp }
  Num: pointer;
  Value: byte;
  Value2: byte;
  Value3: byte;

begin
  Num := pointer(meml[ExecArea23: $34]);
  Value3 := mem[ExecArea23: $32]-1;
  Value2 := 0;
  for Value := 0 to Value3 do begin
    if PByteArray2(Num)^[Value]<>255 then begin
      case Value of 0..4: begin
        inc(Value2, Arg11);
      end else begin
        inc(Value2);
      end; end;
    end;
  end;
  StartupGetStartup4 := Value2;
end;


{ Update StarArea3, Total, Total2 and call OpenWindow. }
procedure StartupGetDirectoryInformation;
var
  Temp2: TStr79;  { argument to getdir }
  Num2: word;
  Num3: word;
  Total: longint;  { argument to LongStr }
  Total2: longint;  { argument to LongStr }

begin
  if StarArea3=0 then begin
    StarArea3 := 1;
    Num2 := OpCrArea16;
    Num3 := OpCrArea14;
    Total := memavail;                                                { Check available heap space. }
    Total2 := maxavail;
    OpenWindow(1, 1, char(80), char(25), UserArea26, UserArea28, 3, 0, UserArea27, ' Runtime information '+FidoArea15+
  ' ');
    RunWindows4;
    UserArea76 := UserArea26;
    WriteAt(0, 10, '√'+RepeatChar(196, 78)+'¥');
    WriteAt(0, 14, '√'+RepeatChar(196, 78)+'¥');
    UserArea76 := UserArea28;
    WriteAt(2, 1, 'Free memory     '+LongStr(Total));
    ColourRect(18, 1, 26, 1, ord(SetuArea17));
    WriteAt(32, 1, 'Largest block   '+LongStr(Total2));
    ColourRect(48, 1, 56, 1, ord(SetuArea17));
    WriteAt(58, 1, 'Directvideo '+YesNo(boolean(OpCrArea12)));
    WriteAt(2, 2, 'Overlay');
    WriteAt(2, 3, 'Costs      '+PadRight(CallArea17, 5)+PadRight(TrimChars(StrUtilDeleteText4(DialArea8), [32]), 14)+
    'Start costs     '+PadRight(TrimChars(StrUtilDeleteText4(DialArea9), [32]), 9)+' Used today  '+TrimChars(
  StrUtilDeleteText4(
    EngArea54), [32]));
    ColourRect(18, 3, 26, 3, ord(SetuArea17));
    ColourRect(48, 3, 56, 3, ord(SetuArea17));
    ColourRect(70, 3, 77, 3, ord(SetuArea17));
    UserArea76 := SetuArea17;
    if OverArea5<>0 then begin
      WriteAt(18, 2, 'In EMS');
    end else if OverArea4<>0 then begin
      WriteAt(18, 2, 'In XMS');
    end else begin
      WriteAt(18, 2, 'On disk');
    end;
    UserArea76 := UserArea28;
    Total := GetOverRtl;
    WriteAt(32, 2, 'Ovr Size        '+LongStr(Total div 1024)+'k');
    if Total>OverArea6 then begin
      WriteAt(58, 2, '(Increased '+LongStr((Total-OverArea6) div 1024)+'k)');
    end;
    ColourRect(48, 2, 57, 2, ord(SetuArea17));
    WriteAt(2, 4, 'Configuration   ');
    if (UserArea18<>#4) and (ReleaseBuffer<>0) then begin
      WriteAt(18, 4, 'Locked');
    end else begin
      WriteAt(18, 4, StarArea17);
    end;
    WriteAt(2, 5, 'Connect string  '+copy(DialArea6, 1, 60));
    WriteAt(2, 6, 'Connect speed   '+LongStr(DialArea21));
    WriteAt(2, 7, 'Device          '+CnstAreaView[ord(ExtPArea30)].a);
    getdir(0, Temp2);                                                 { Save the current directory. }
    WriteAt(2, 8, 'Current path    '+copy(Temp2, 1, 60));
    WriteAt(2, 9, 'COMSPEC         '+copy(GetEnv('COMSPEC'), 1, 60));
    ColourRect(18, 4, 78, 9, ord(SetuArea17));
    WriteAt(2, 11, '⁄Last incoming⁄ '+copy(HostLine, 196, 60));
    WriteAt(2, 12, '≥             ¿>'+copy(HostLine, 136, 60));
    WriteAt(2, 13, '¿ƒƒƒƒƒƒƒƒƒƒHexƒ>');
    for Num2 := 0 to 29 do begin
      WriteAt(Num2 shl 1+18, 13, VideHelpGetVideHelp3(HostLineView[Num2+226]));
    end;
    WriteAt(58, 6, LongStr(word(StartupGetStartup4(0, 1)))+' handles in use.');
    WriteAt(58, 7, 'Stack: '+LongStr(sptr)+' left.');
    WriteAt(2, 15, 'Phonebook         '+PhonArea3+'.FON');
    WriteAt(2, 16, 'Keyboard in use   '+KeysArea25+'.KBD');
    WriteAt(2, 18, 'Scripts running   '+LongStr(word(StarArea28)));
    WriteAt(2, 19, 'Current script    '+DgroArea300);
    WriteAt(2, 20, 'Kill script');
    WriteAt(2, 23, 'Current costs');
    ColourRect(19, 15, 78, 22, ord(SetuArea17));
    PutCellAttr(2, 20, SetuArea17);
    PutCellAttr(2, 23, SetuArea17);
    UserArea76 := UserArea26;
    WindowsUpdateWindows44(18, 14, '¬'+RepeatChar(179, 9)+'¡');
    while not GetScreSave do begin
      TaskEnvUpdateTaskEnv5;
    end;
    if GetScreSave and not GetWinPick4 then begin
      LastKey := GetWinPick10(ScreSaveGetScreSave);                   { Check the keyboard input. }
      if LastKey=75 then begin
        if StarArea28=0 then begin
          TermKeysUpdateTermKeys19('No scripts are running', 1);
        end else begin
          TermKeysUpdateTermKeys19('Trying to kill script process', 1);
          FaxCArea13 := 1;
          UpdateScreSave(27);
        end;
      end else if LastKey=67 then begin
        DialerUpdateConnect(0);
        WinPickUpdateWinPick20;
      end else begin
        WinPickUpdateWinPick20;
      end;
    end;
    CloseWindow;
    StarArea3 := 0;
  end;
end;


{ Update Total3. }
function StartupGetStartup5(Arg11: string): longint;
var
  Total3: longint;  { UpdateCrc32 result }
  Value4: byte;
  ArgView: byte absolute Arg11;
  ArgView2: TByteArray256 absolute Arg11;

begin
  if ArgView=0 then begin
    StartupGetStartup5 := 0;
  end else begin
    Total3 := -1;
    for Value4 := 1 to ArgView do begin
      Total3 := UpdateCrc32(ArgView2[Value4], Total3);
    end;
    StartupGetStartup5 := Total3;
  end;
end;


{ Update OpCrArea12, StarArea29. }
procedure StartupUpdateStartup7;

begin
  OpCrArea12 := 0;
  StarArea29 := 0;
  if UserArea33=0 then begin
    OpCrArea12 := 1;
    StarArea29 := 1;
  end else if UserArea33=1 then begin
    OpCrArea12 := 1;
  end;
end;


{ Dispatch on StarArea12 and call TermKeysUpdateTermKeys18, ScreSaveGetScreSave. }
procedure StartupReadKeyError;

begin
  if not StartupSetReset2 then begin
    TermKeysUpdateTermKeys18('Error reading TERMINAT.DAT, please reinstall');
    ScreSaveGetScreSave;
    WindowsUpdateWindows45;
    RunWindows3;
    halt;
  end;
  if SetuArea10=187 then begin
    StarArea12 := 0;
  end else begin
    StarArea44 := 1;
  end;
  case StarArea12 of
    0: begin
    end;
    1: begin
      EngArea52 := true;
      UserArea32 := 1;
      PbSeArea82 := 0;
      SetuArea42 := 1;
      SetuArea71 := 0;
      SessArea18 := false;
      UserArea31 := true;
    end;
    2: begin
    end;
  end;
end;


{ Write "Bios data area updated," and other text. }
procedure StartupWriteLineData;
var
  Temp3: shortint;
  Temp: TByteArray1;  { temp }
  Temp4: word;  { argument to UartTest1 }
  Value5: byte;

begin
  Value5 := 1;
  FidoArea18 := false;
  for Temp3 := 0 to 3 do begin
    Temp4 := CnstArea42View[Temp3];
    if UartTest1(Temp4) and UartTest2(Temp4) then begin
      FidoArea18 := true;
      BiosData[Value5] := Temp4;
      inc(Value5);
      if Value5>4 then begin
        Temp3 := 3;
      end;
    end;
  end;
  dec(Value5);
  EquipmentFlags := EquipmentFlags and 61951 or word(Value5 shl 9);
  if FidoArea18 then begin
    { Finish the output line. }
    writeln(StdOutput, 'Bios data area updated, ', word(Value5), ' serial ports');
  end else begin
    writeln(StdOutput, 'No need to update bios data area');
  end;
end;


{ Associate a path with Temp18. }
function StartupSetReset2: boolean;
var
  Temp5: TByteArray9;  { argument to ofs }
  Temp6: TByteArray6;  { temp6 }
  Value6: byte;
  Temp7: byte;  { temp7 }
  Temp8: TByteArray108;  { temp8 }
  Temp9: word;  { temp9 }
  Temp10: TByteArray786;  { temp10 }
  Value7: byte;
  Value8: byte;
  Temp11: TByteArray6;  { argument to ofs }
  Temp12: TByteArray80;  { temp12 }
  Temp13: TByteArray128;  { temp13 }
  Total4: longint;  { total4 }
  Total5: longint;  { total5 }
  Temp14: TByteArray1;  { argument to ofs }
  Temp15: TByteArray137;  { temp15 }
  Num4: word;
  Temp16: TByteArray108;  { temp16 }
  Temp17: TByteArray128;  { temp17 }
  Total6: longint;  { UpdateCrc32 result }
  Temp18: TFields7 absolute Temp13;  { file used by StartupSetReset2 }
  Temp19: TByteArray80 absolute Temp12;
  Temp20: TFields8 absolute Temp13;
  Temp21: TFields2 absolute Temp5;
  Temp22: TFields3 absolute Temp5;
  Temp23: TFields4 absolute Temp5;
  Temp24: TFields7 absolute Temp17;  { file used by StartupSetReset2 }
  Temp25: TByteArray108 absolute Temp16;
  Temp26: TFields9 absolute Temp17;
  Temp27: TFields5 absolute Temp16;
  Temp28: TFields6 absolute Total5;

begin
  { Associate the file with its DOS name. }
  assign(Temp18, StarArea19+GetStrUtil14('X¿H‰Õ”I0J´Ö˘', 79760, -1161949895));
  reset(Temp18, 1001);
  read(Temp20, Temp19);
  close(Temp18);
  if ioresult=0 then begin
    StartupSetReset2 := true;
    StrUArea2 := Temp21.f;
    for CallArea4 := ofs(Temp11) to ofs(Temp22.f) do begin
      char(mem[sseg: CallArea4]) := char(ord(char(mem[sseg: CallArea4])) xor random(256));
    end;
    Total6 := -1;
    for CallArea4 := ofs(Temp11) to ofs(Temp5) do begin
      Total6 := UpdateCrc32(ord(char(mem[sseg: CallArea4])), Total6);
    end;
    if (Total6<>Temp23.f) or ((Value8<>0) or (Temp7<>0)) then begin
      StartupSetReset2 := false;
    end else begin
      StarArea12 := Value7;
    end;
    StarArea13 := Temp9;
    StarArea12 := 0;
    if StarArea12=0 then begin
      { Associate the file with its DOS name. }
      assign(Temp24, StarArea18+GetStrUtil14('‹j'#31, 21005, -1161944160));
      reset(Temp24, 256);
      read(Temp26, Temp25);
      close(Temp24);
      if ioresult=0 then begin
        StrUArea2 := Total4;
        for CallArea4 := ofs(Temp27.f) to ofs(Temp28.f) do begin
          char(mem[sseg: CallArea4]) := char(ord(char(mem[sseg: CallArea4])) xor random(256));
        end;
        Total6 := -1;
        for CallArea4 := ofs(Temp27.f) to ofs(Temp14) do begin
          Total6 := UpdateCrc32(ord(char(mem[sseg: CallArea4])), Total6);
        end;
        if (Total6=Total5) and (FidoArea15=Temp27.f) then begin
          StarArea13 := Num4;
        end;
      end;
    end;
  end else begin
    StartupSetReset2 := false;
  end;
end;


{ Release the storage at ScrArea11. }
procedure StartupUpdateStartup8;

begin
  if ScrArea11<>nil then begin
    freemem(ScrArea11, SetuArea20);                                   { Return the work area to the heap. }
    ScrArea11 := nil;
  end;
  if BaudRates<>nil then begin
    freemem(BaudRates, SetuArea20);
    BaudRates := nil;
  end;
  if StarArea<>nil then begin
    freemem(StarArea, 3905);
    StarArea := nil;
  end;
end;


{ Write "Configuration was bad or missing, load backup (.CBK) instead" and other text. }
procedure StartupFindFileConfiguration;
var
  Temp9: TByteArray128;  { temp9 }
  Temp29: TFields7 absolute Temp9;  { file used by StartupFindFileConfiguration }

begin
  FindFirst(StarArea17, 32, PbSeArea408);                             { Start the directory search. }
  if (DosStatus=0) and (NodeArea16=21482) then begin
    assign(Temp29, StarArea17);
    reset(Temp29, 1);
    if ioresult=0 then begin
      fillchar(KeysArea29, 22000, 0);
      blockread(Temp29, KeysArea29, 21482);
      TermKeysSetWrite(0);
    end;
    FindFirst(StarArea17, 32, PbSeArea408);
  end;
  if (DosStatus<>0) or (NodeArea16<>22000) then begin                 { Check the DOS return code. }
    PbFiArea2 := ApmiApmoGetApmiApmo8(StarArea17)+'\'+ApmiApmoGetApmiApmo7(StarArea17)+'.CBK';
    FindFirst(PbFiArea2, 32, PbSeArea408);
    if NodeArea16<>22000 then begin
      TermKeysUpdateTermKeys19('Configuration backup size was not correct', 1);
    end else if (DosStatus=0) and (NodeArea16=22000) then begin
      TermKeysUpdateTermKeys20('Backup found: '+PbFiArea2, 40, 1);
      UnpackTime(HostArea104, EmsiArea4);
      TermKeysUpdateTermKeys20('The backup configuration file was created: '+NumberField(EmsiArea6, 2)+'-'+
  MonthAbbrevView[EmsiArea5]+'-'+
    LongStr(EmsiArea4)+' '+NumberField(EmsiArea7, 2)+':'+ZeroPad(EmsiArea8, 2)+'.'+ZeroPad(EmsiArea9, 2), 40, 1);
      CallArea4 := ord(ShowDialogs2('Configuration was bad or missing, load backup (.CBK) instead', 'Yes',
    'No, create new configuration', 'Exit to DOS', 0, 3));
      if (CallArea4=0) or (CallArea4=3) then begin
        RunWindows3;
        StartupUpdateStartup8;
        halt;
      end else if CallArea4=1 then begin
        assign(StarArea46, PbFiArea2);                                { Associate the file with its DOS name. }
      end;
    end;
  end;
  reset(StarArea46, 22000);
  if ioresult=0 then begin
    read(StarArea46View, KeysArea29);
    FindFirst(StarArea17, 32, PbSeArea408);
    if (ioresult<>0) or (NodeArea16<>22000) then begin
      close(StarArea46);
      NodeArea8 := ioresult;                                          { Check the file operation. }
      WriteTermScr('Error reading configuration file', 1);
    end;
    close(StarArea46);
    NodeArea8 := ioresult;
    assign(StarArea46, StarArea17);
    if PbSeArea13<>'BBC' then begin
      WriteTermScr('Not a Terminate configuration', 1);
    end;
    CallArea5 := -1;
    for CallArea4 := 4 to 21999 do begin
      CallArea5 := UpdateCrc32(mem[dseg: ofs(KeysArea29)+CallArea4], CallArea5);
    end;
    if UserArea42<>0 then begin
      WindowsCallDos6(1);
    end;
    if (CallArea5<>KeysArea29) and not ConfirmChoice('Checksum failure in config, load anyway ?', 0, 0) then begin
      WriteTermScr('Somebody have patched the .CFG file or possible disk error', 1);
    end;
    if UserArea22<>0 then begin
      FidoArea18 := false;
      for CallArea4 := 1 to 12 do begin
        if CnstArea73View[CallArea4].a<>0 then begin
          FidoArea18 := true;
        end;
      end;
      if FidoArea18 then begin
        FidoArea18 := false;
        PbFiArea2 := ShowDialogsPassword('Password');
        if (LastKey=13) and (PbFiArea2Ch<>#0) then begin              { Check the keyboard input. }
          if StarArea39<>0 then begin
            TermKeysUpdateTermKeys13;
          end;
          FidoArea18 := false;
          for CallArea4 := 1 to 12 do begin
            if PbFiArea2=UpdateApmiApmo4(CnstArea73View4[CallArea4]) then begin
              FidoArea18 := true;
            end;
          end;
        end;
        if not FidoArea18 then begin
          if StarArea39<>0 then begin
            TermKeysUpdateTermKeys13;
          end;
          TermKeysUpdateTermKeys18('Password error, program Terminated');
          WaitTicks(100);
          CloseWindow;
          SetCursorPos(StarArea4, StarArea5);
          OpCrArea14 := 0;
          UpdateOpCrt4;
          UpdateOpCrt5(1, 20);
          StartupUpdateStartup8;
          halt(253);
        end;
      end;
    end else if StarArea39<>0 then begin
      TermKeysUpdateTermKeys13;
    end;
    if pos('3.00', StarArea40)<>0 then begin                          { Locate the text in the string. }
      TermKeysUpdateTermKeys18('Upgrading from 3.00');
      StarArea40 := FidoArea15;
      if FaxVArea20=0 then begin
        FaxVArea20View := 'FAXSHOW';
      end;
      if PbSeArea52=0 then begin
        StarArea41 := 5;
        PbSeArea51 := chr(1);
        PbSeArea52View := 'ISDN CAPI 1.1';
        PbSeArea53 := 64000;
        StarArea42 := 671096832;
        StarArea43 := 0;
      end;
      for CallArea4 := 1 to 16 do begin
        HostArea62View[CallArea4].a := 1;
      end;
      for CallArea4 := 1 to 12 do begin
        { Extract the required part of the string. }
        CnstArea20View[CallArea4] := copy(CnstArea32View[CallArea4].a, 1, 35);
      end;
      WaitTicks(200);
      CloseWindow;
    end;
    if pos('4.00', StarArea40)<>0 then begin
      TermKeysUpdateTermKeys18('Upgrading from 4.00');
      StarArea40 := FidoArea15;
      HostArea82 := 0;
      HostArea83 := chr(10);
      HostArea84 := 550;
      HostArea85 := 60;
      HostArea86 := 1;
      HostArea87 := 60;
      HostArea88 := HostArea30;
      HostArea96 := ModeArea46;
      HostArea98 := ModeArea44;
      HostArea97 := 1;
      HostArea95 := 'T-EVENT';
      HostArea103 := 1;
      HostArea99 := 'Free';
      HostArea71 := 1;
      HostArea72 := 'OKFILE.TXT';
      WaitTicks(200);
      CloseWindow;
    end;
    if pos('/FIX ', StarArea49)<>0 then begin                         { Locate the text in the string. }
      StartupWriteLineData;
    end;
    GetDate(CallArea2, CallArea3, PhonArea, PhonArea2);
    UserArea75 := CallArea2;
    PbFiArea19 := CallArea3;
    PbFiArea20 := PhonArea;
    KeysArea23 := DateToDays(UserArea75View2);
    if KeysArea31>KeysArea23 then begin
      KeysArea31 := KeysArea23;
    end;
    if KeysArea23<>PbSeArea14 then begin
      EngArea54 := 0;
    end;
    randomize;
    if (random(4)=2) and (length(GetStrUtil13(ImpoArea9, ptr(0, 666)))=0) then begin
      CallArea4 := 1;
      while (CallArea4<11) and (CnstArea32View3[CallArea4].a=0) do begin
        inc(CallArea4);
      end;
      if CallArea4<11 then begin
        { Extract the required part of the string. }
        KeysArea37 := copy(GetStrUtil13(CnstArea32View[CallArea4].a, ptr(0, 666)), 1, 31);
      end;
    end;
  end else begin
    PbServWriteName2(0);
  end;
end;


{ Update UserArea76, CallArea4 and call UpdateOpCrt10. }
procedure StartupWriteLine;

begin
  UpdateOpCrt10;
  UserArea76 := chr(143);
  {$I+}writeln(StdOutput, GetStrUtil14(
    '„⁄'#12'Å'#16'Ÿ°êk”'#21'Ín9„É&'#127'm&'#5#2'8=ˇL·'#16'0a%ÿ¥@Õ'#19'å'#7'ë∫º¡'#21':Qsé7’é5'#0';É'#12'HU8', 29510,
    -1161915986)); {$I-}
  for CallArea4 := 1 to 5 do begin
    TermKeysUpdateTransfer(3);
  end;
  RunWindows3;
  halt(252);
end;


{ Update Temp, Addr, Addr2 and call MsDos. }
procedure StartupUpdateStartup9;
var
  Temp: word;  { temp }
  Temp4: TByteArray2;  { temp4 }
  Num: word;
  Temp7: TByteArray12;  { temp7 }
  Num5: word;
  Value9: byte;
  Value10: byte;
  Addr: pointer;  { addr }
  Addr2: pointer;  { argument to PWord }

begin
  Temp := 16713;
  Value9 := 53;
  Value10 := 241;
  MsDos(Value10);
  Addr := ptr(Num, Num5);
  if (Addr<>nil) and (PByte(Addr)^<>195) then begin
    Addr2 := ptr(Num, Num5+9);
    ModeArea4 := PWord(Addr2)^=Temp;
  end;
end;


{ Associate a path with EngArea55. }
procedure StartupAssignFile2;
var
  Temp3: shortint;

begin
  FaxArea12 := chr(194);
  getdir(0, FileArea17);                                              { Save the current directory. }
  if StarArea26=0 then begin
    chdir(copy(StarArea18, 1, StarArea18Value-10));
    NodeArea8 := ioresult;
  end else begin
    OpenWindow(1, 1, ScreenCols, ScreenRows, char(7), char(7), 0, 0, char(7), '');
  end;
  SetCBreak(0);
  DirectVideo := 0;
  ProtoMsgUpdateProtoMsg28(7);
  UserArea76 := chr(7);
  PositionWindows2;
  if UserArea18<>#4 then begin
    ReleaseText := TrimRight(GetStrUtil13(ReleaseText, pointer(56363)));
    PbFiArea2 := StarArea18+GetStrUtil14('SÑˇ', 66019, -1161944496);
    FaxTablGetFaxTabl(PbFiArea2);
    if ReleaseText<>PbFiArea2 then begin
      StartupWriteLine;
    end;
  end;
  UpdateKeyTables;
  if SetuArea10=187 then begin
    DgroArea9 := 1;
  end;
  StartupFindFileConfiguration;
  UpdateKeyTables4(0);
  if UserArea42<>0 then begin
    WindowsCallDos6(1);
  end;
  if UserArea43<>0 then begin
    WindowsUpdateWindows47(100);
  end else if UserArea41<>0 then begin
    WindowsUpdateWindows47(850);
  end;
  if (UserArea29<>0) and (UserArea30<>0) then begin
    if ErrTArea then begin
      ProtoMsgUpdateProtoMsg28(UserArea30);
    end else begin
      ProtoMsgUpdateProtoMsg28(UserArea29);
    end;
  end;
  if (SetuArea10=187) and ((mem[seg(PByte(StarArea)^): ofs(PFields13(StarArea)^.f)]=70) and ((mem[seg(PByte(StarArea)^):
  ofs(PByte(
    StarArea)^)]=10) and ((mem[seg(PByte(StarArea)^): ofs(PFields14(StarArea)^.f)]=47) and (mem[seg(PByte(StarArea)^):
  ofs(PFields15(
    StarArea)^.f)]=46)))) then begin
    TermKeysSetClose3;
  end;
  DgroArea263 := UserArea28;
  DgroArea264 := SetuArea17;
  DgroArea265 := ModeArea37;
  DgroArea266 := UserArea26;
  DgroArea267 := UserArea27;
  DgroArea268 := ModeArea38;
  StarArea30 := ModeArea51;
  MenuArea := SetuArea21;
  StartupUpdateStartup7;
  OpCrArea13 := UserArea34;
  WinPArea2 := SetuArea25;
  ProtArea6 := SetuArea108;
  TermEngReadBlock3;
  KeysArea8 := SetuArea107;
  DialerUpdateDialer4;
  SessArea12 := SessArea18;
  EngArea32 := SetuArea64;
  XferArea4 := ProtArea42;
  SessArea13 := CnstArea90View[ord(StarArea30)].a;
  for Temp3 := 0 to 7 do begin
    CnstArea42View[Temp3] := UserArea41View[Temp3+1].a;
    CnstArea43View[Temp3] := UserArea43View[Temp3+1].a;
    CnstArea44View[Temp3] := ImpoArea4View2[Temp3+1].a;
  end;
  SessArea11 := SetuArea65;
  StarArea2 := 0;
  if EngArea52 then begin
    StarArea2 := StarArea2 or 1;
  end;
  if DialArea then begin
    StarArea2 := StarArea2 or 2;
  end;
  DialArea3 := UserArea32<>0;
  if UserArea32=2 then begin
    UserArea7 := 4;
  end else begin
    UserArea7 := 1;
  end;
  EngArea4 := UserArea31;
  DgroArea252 := SetuArea44;
  DgroArea262 := SetuArea40;
  ExtPArea26 := SetuArea40;
  if not (SetuArea39 in [1..4]) then begin
    SetuArea39 := 1;
  end;
  DgroArea256 := SetuArea39;
  LastKey := 0;                                                       { Check the keyboard input. }
  StartClock(1);
  StarArea24 := GetWinPick7;
  SetWinPick3(0);
  if ReleaseMode='€' then begin
    StarArea14 := 1030792335;
    StarArea15 := 13316;
  end else if ReleaseMode='m' then begin
    StarArea14 := 944893073;
    StarArea15 := 3565;
  end;
  NodeArea7 := DialArea38;
  MenuArea2 := ProtArea20;
  StrUArea := PbSeArea58;
  WinPArea19 := ScrArea19;
  WinPArea21 := PbSeArea375;
  EngArea := UppercaseVideHelp(ReleaseCheck);
  EngArea29 := SetuArea74;
  EngArea30 := SetuArea75;
  EngArea31 := SetuArea76;
  FidoArea23 := SetuArea35;
  ExtPArea31 := SetuArea37;
  EngArea37 := '^'+LongStr(word(ProtArea11));
  EngArea38 := '^'+LongStr(word(ord(EngArea50)));
  OpCrArea5 := ExtendedKeyboard and SetuArea79;
  UartDefaults := 3;
  ScrArea15 := longint(@RunTermEng8);
  StarArea35 := longint(@TermEngUpdateTermEng31);
  if SetuArea10=139 then begin
    SetuArea68 := 0;
    SetuArea47 := 0;
  end;
  if pos('/CAPTURE', StarArea49)<>0 then begin                        { Locate the text in the string. }
    assign(EngArea55, FExpand(ExpandEnv(SetuArea91+KeysArea8)+'.CAP'));
    {$I+}settextbuf(EngArea55, KeysArea40, 1024); {$I-}
    append(EngArea55);
    if ioresult=0 then begin
      EngArea14 := 1;
    end else begin
      rewrite(EngArea55);
      if ioresult=0 then begin
        EngArea14 := 1;
      end;
    end;
  end;
end;


{ Write "A runtime error occured, check ERRORS.LOG for details". }
procedure StartupSetWindowError;
var
  Temp: TByteArray2;  { temp }
  Temp4: TByteArray2;  { temp4 }

begin
  StrUtilCopyData2(longint(ErrTArea3), Temp, Temp4);
  ExitAddress := StarArea16;
  if ErrTArea3<>nil then begin
    RunErrorWriteError;
    UpdateOpCrt9(1, 1, ord(ScreenCols), ord(ScreenRows));
    UserArea76 := chr(7);
    PositionWindows2;
    {$I+}writeln(StdOutput, 'A runtime error occured, check ERRORS.LOG for details'); {$I-}
    SetCursorPos(StarArea4, StarArea5);
    if NodeArea8=0 then begin
      close(PbFiArea18);                                              { Release the file handle. }
    end;
    NodeArea8 := ioresult;
    ErrTArea3 := nil;
  end;
end;


{ Write "Assuming videomode". }
procedure StartupWriteTime;

begin
  if pos('/C:', StarArea49)<>0 then begin                             { Locate the text in the string. }
    CallArea4 := pos('/C:', StarArea49)+3;
    UserArea12 := 0;
    while (StarArea49View[CallArea4+UserArea12]<>' ') and (CallArea4+UserArea12<StarArea49Value) do begin
      inc(UserArea12);
    end;
    PbFiArea2 := copy(StarArea49, CallArea4, UserArea12);
    if (pos(':', PbFiArea2)<>0) or (pos('\', PbFiArea2)<>0) then begin
      StarArea17 := ExpandEnv(PbFiArea2);
    end else begin
      StarArea17 := StarArea19+ExpandEnv(PbFiArea2);
    end;
  end else begin
    StarArea17 := StarArea18+'CFG';
  end;
  if UserArea18<>#4 then begin
    PbFiArea2 := ExpandEnv(TrimRight(GetStrUtil13(PadRight(ReleaseBufferView2, 69), ptr(0, 3421))));
    if PbFiArea2Ch<>#0 then begin
      StarArea17 := PbFiArea2;
    end;
  end;
  assign(StarArea46, StarArea17);                                     { Associate the file with its DOS name. }
  if pos('/MODE:', StarArea49)<>0 then begin
    WindArea := LeadingNumber(copy(StarArea49, pos('/MODE:', StarArea49)+6, 1));
    SetWindows2(WindArea);
    {$I+}writeln(StdOutput, 'Assuming videomode'); {$I-}
  end else begin
    SetWindows2(65535);
  end;
  if pos('/F ', StarArea49)<>0 then begin
    StarArea26 := 1;
  end else begin
    StarArea26 := 0;
  end;
  HostArea7 := pos('/LOGIN ', StarArea49)<>0;                         { Locate the text in the string. }
  if (pos('/CONFIG ', StarArea49)<>0) or (pos('/USER ', StarArea49)<>0) then begin
    PortArea := 1;
  end;
  if pos('/TASK:', StarArea49)<>0 then begin
    TaskArea := LeadingNumber(copy(StarArea49, pos('/TASK:', StarArea49)+6, 1));
    if TaskArea>8 then begin
      TaskArea := 0;
    end;
    if TaskArea>=0 then begin
      {$I+}writeln(StdOutput, '˛ Forcing: '+GetTaskEnv(TaskArea)); {$I-}
    end;
  end else if pos('/SKIP ', StarArea49)=0 then begin
    UppercaseTaskEnv;
  end;
  if TaskArea>0 then begin
    {$I+}writeln(StdOutput, '˛ Multitasker environment detected'); {$I-}
    {$I+}writeln(StdOutput, '˛ '+GetTaskEnv(TaskArea)+' time slices activated'); {$I-}
  end;
  if (TaskArea<>8) and (pos('/SKIP ', StarArea49)=0) then begin       { Locate the text in the string. }
    CpuProbeClearCpuProbe3;
    StarArea25 := IsPS2;
  end else begin
    DgroArea295 := 1;
    StarArea25 := false;
  end;
  if pos('/SCRLEN:', StarArea49)<>0 then begin
    StarArea6 := char(LeadingNumber(copy(StarArea49, pos('/SCRLEN:', StarArea49)+8, 3)));
    StarArea9 := StarArea6;
    WindowsCallDos;
  end;
  if pos('/SCRCOL:', StarArea49)<>0 then begin                        { Locate the text in the string. }
    StarArea7 := char(LeadingNumber(copy(StarArea49, pos('/SCRCOL:', StarArea49)+8, 3)));
    DgroArea260 := StarArea7;
    WindowsCallDos;
  end;
  if pos('/DEVICE:', StarArea49)<>0 then begin
    StarArea21 := char(LeadingNumber(copy(StarArea49, pos('/DEVICE:', StarArea49)+8, 2)));
    if StarArea21>#10 then begin
      StarArea21 := chr(255);
    end else begin
      {$I+}writeln(StdOutput, '˛ Forcing: Device ', word(ord(StarArea21))); {$I-}
    end;
  end;
  if pos('/PORT:', StarArea49)<>0 then begin                          { Locate the text in the string. }
    StarArea22 := char(LeadingNumber(copy(StarArea49, pos('/PORT:', StarArea49)+6, 1)));
    if (StarArea22<#1) or (StarArea22>#8) then begin
      StarArea22 := chr(255);
    end else begin
      {$I+}writeln(StdOutput, '˛ Forcing: COM', word(ord(StarArea22))); {$I-}
    end;
  end;
  if pos('/BAUD:', StarArea49)<>0 then begin
    StarArea23 := LeadingNumber(WordAt(copy(StarArea49, pos('/BAUD:', StarArea49)+6, 255), 1));
  end;
  if pos('/SPEED:', StarArea49)<>0 then begin                         { Locate the text in the string. }
    HostArea13 := pointer(LeadingNumber(WordAt(copy(StarArea49, pos('/SPEED:', StarArea49)+7, 255), 1)));
  end;
  if pos('/V', StarArea49)<>0 then begin
    SessArea5 := 303;
  end;
end;


{ Write "TERMINAT.EXE cannot be renamed, please rename back." and other text. }
procedure StartupClearStart;

begin
  StarArea19 := copy(paramstr(0), 1, length(paramstr(0))-12);         { Extract the required part of the string. }
  if StarArea19Value=0 then begin
    StarArea19 := FExpand('.\');
  end;
  StarArea18 := copy(paramstr(0), 1, length(paramstr(0))-3);
  if pos('\', StarArea18)=0 then begin
    StarArea18 := StarArea19+'TERMINAT.';
  end;
  for CallArea4 := 1 to StarArea19Value do begin
    StarArea19View[CallArea4] := UpdateApmiApmo2(ord(StarArea19View[CallArea4]));
  end;
  for CallArea4 := 1 to StarArea18Value do begin
    StarArea18View[CallArea4] := UpdateApmiApmo2(ord(StarArea18View[CallArea4]));
  end;
  PbFiArea2 := paramstr(0);
  for CallArea4 := 1 to ord(PbFiArea2Ch) do begin
    PbFiArea2View[CallArea4] := UpdateApmiApmo2(ord(PbFiArea2View[CallArea4]));
  end;
  if pos('TERMINAT.EXE', PbFiArea2)=0 then begin                      { Locate the text in the string. }
    {$I+}writeln(StdOutput, 'TERMINAT.EXE cannot be renamed, please rename back.'); {$I-}
    halt(255);
  end;
  fillchar(PbSeArea417, 800, 0);
  for CallArea4 := 0 to 255 do begin
    StarArea47View[CallArea4] := CallArea4Ch;
  end;
  StarArea48 := StarArea47;
  ProtArea6Value := 0;
  fillchar(StarArea32, 112, 0);                                       { Initialise the work area. }
  fillchar(StarArea33, 112, 0);
  fillchar(IemsArea4, 336, 0);
  SetTermEng5;
  EmulArea68 := longint(@RunTermEng5);
  StarArea34 := longint(@TermEngSetWrite);
  FidoArea15 := GetStrUtil14('∑—0€r', 51151, -1161941903);
  StarArea11 := FidoArea15;
  RunErrorUpdateRunError7;
  if (pos('/CONVERT ', StarArea49)<>0) or (pos('/PRINT ', StarArea49)<>0) then begin
    StarArea27 := 1;
  end;
  if DgroArea339<>0 then begin
    ProtoMsgWriteSend(StarArea49);
  end;
  if pos('/UPG ', StarArea49)<>0 then begin                           { Locate the text in the string. }
    PbServWriteName2(1);
    halt;
  end;
  if RunCpuProbe4<20 then begin
    {$I+}writeln(StdOutput, 'Please put FILES=20 in CONFIG.SYS. (Current = '+LongStr(RunCpuProbe4)+')'); {$I-}
    WaitTicks(100);
  end;
  RunWindows4;
  StarArea36 := longint(@StartupGetDirectoryInformation);
  StartupWriteTime;
  StartupAssignFile2;
  StartupUpdateStartup9;
  if StarArea45<>0 then begin
    DialogsAssignFile2(0);
  end;
  StartupReadKeyError;
  if StarArea26<>0 then begin
    DialogsCallDos;
    UserArea76 := StarArea8;
    PositionWindows2;
    ChangeFileMgr(1);
    DialogsCallDos3;
    if SetuArea57<>0 then begin
      TermKeysSetWrite(0);
    end;
    if StarArea45<>0 then begin
      DialogsSetClose5;
    end;
    CloseWindow;
    if ScreenRows=StarArea9 then begin                                { Allow for the current screen height. }
      SetCursorPos(StarArea4, StarArea5);
    end else begin
      RunWindows3;
    end;
    SetWinPick3(ord(StarArea24));
    StartupSetWindowError;
    if StarArea38>=ScreenRows then begin
      StarArea38 := char(ord(ScreenRows)-1);
    end;
    WriteAt(1, ord(StarArea38), RepeatChar(32, ord(ScreenCols)));
    UpdateOpCrt5(StarArea37, ord(StarArea38));
    if StarArea10<>0 then begin
      ReadTimeTermKeys;
    end;
    StartupUpdateStartup8;
    meml[64: $F0] := 0;
    halt;
  end else begin
    ClearPhoneUI;
    { Associate the file with its DOS name. }
    assign(UserArea73, ExpandEnv(GetStrUtil13(UserArea24, pointer(83312654))));
    UserArea74 := pointer(StartupGetStartup5(UserArea25));
    if SetuArea27>0 then begin
      DialogsReadBlockFile;
    end;
    RunTermEng3('Start');
    if UserArea42<>0 then begin
      WindowsCallDos6(1);
    end;
    if ((SetuArea46<>0) and (SetuArea10=187) or (SetuArea10=139)) and ((StarArea27=0) and (pos('/HOST', StarArea49)=0))
  then begin
      ProtoMsgUpdateProtoMsg26;
    end;
    randomize;
    StarArea20 := RunStrUtil(2);
    if StarArea20<>0 then begin
      StarArea20 := RunStrUtil(600);
    end;
    KeysArea5 := random(4);
    TermKeysUpdateTermKeys6;
    StartClock(6);                                                    { Mark the start of the interval. }
    if PortArea=0 then begin
      if (SetuArea47<>0) and (StarArea21=#255) then begin
        ModemEdUpdateSetup(CentreCol-12, ImpoArea4);
      end;
      if StarArea21=#255 then begin
        ExtPArea30 := ImpoArea4;
      end else begin
        ExtPArea30 := StarArea21;
      end;
      PhonArea3 := CnstArea91View[ord(ExtPArea30)].a;
      TermEngUpdateTermEng30(ExtPArea30);
      if StarArea22<>#255 then begin
        ModeArea5 := StarArea22;
      end;
      if StarArea23<>(-1) then begin
        ModeArea6 := StarArea23;
        ModemEdUpdateModemEd25(CnstArea39View[ord(ExtPArea30)].a, ModeArea6);
        {$I+}writeln(StdOutput, 'Forcing: Baud ', ModeArea6); {$I-}
      end;
      ReportTermEngAddress(1);
      TermEngClearBuffer;
      ExtPArea29 := SetuArea87;
    end;
    ModemEdUpdateMemory2;
    if SetuArea62<>0 then begin
      DialogsReadBlock2;
    end;
    fillchar(FileArea23, 1477, 0);                                    { Initialise the work area. }
    assign(StarArea31, StarArea19+'TERMINAT.TBK');
    if SetuArea63<>0 then begin
      reset(StarArea31, 1477);
      if ioresult=0 then begin
        read(StarArea31View, FileArea23);
        close(StarArea31);
        if ioresult<>0 then begin
          fillchar(FileArea23, 1477, 0);
        end;
      end;
    end;
    SoundQSetVector2(1);
    DialogsCallDos;
    { Locate the text in the string. }
    if not (ScrArea5 in [0..5]) or ((TaskArea<>8) or (pos('/YESCARD ', StarArea49)<>0)) then begin
      if pos('/NOCARD ', StarArea49)<>0 then begin
        {$I+}writeln(StdOutput, 'Sound check disabled'); {$I-}
      end else begin
        SetSoundQ4;
        CpuProbeUpdateCpuProbe18;
      end;
    end;
    if ((SetuArea10=187) or (StarArea12=1)) and ((pos('/HOST', StarArea49)=0) and not GetScreSave) then begin
      TermKeysUpdateTermKeys23(1);
      PbFiArea2 := 'TERMINAT.LGO';
      if TermKeysFindTermKeys(PbFiArea2) then begin
        PbFiArea2 := SetuArea94+PbFiArea2;
      end else begin
        PbFiArea2 := StarArea19+PbFiArea2;
      end;
      FindFirst(PbFiArea2, 32, PbSeArea408);                          { Start the directory search. }
      if DosStatus=0 then begin
        FidoArea18 := false;
        UserArea76 := KeysArea9;
        PositionWindows2;
        assign(ImpoArea12, PbFiArea2);
        reset(ImpoArea12, 1);
        if ioresult=0 then begin
          repeat
            {$I+}blockread(ImpoArea12, FidoArea43, 4096, UserArea12); {$I-}
            for CallArea4 := 1 to UserArea12 do begin
              if not GetTermEmul and (CnstArea89View[CallArea4]=#1) then begin
                FidoArea18 := true;
              end else begin
                EngArea49(ord(CnstArea89View[CallArea4]));
              end;
            end;
          until (UserArea12<>4096) or (UserArea12=0);
          close(ImpoArea12);                                          { Release the file handle. }
          NodeArea8 := ioresult;
          if FidoArea18 and not GetScreSave then begin
            WriteColourAt(1, ord(ScreenRows), EngArea50, PadRight(CentreText('Press any key to start Terminate', ord(
  ScreenCols) shr
    1), ord(ScreenCols)));
            while not GetScreSave do begin
              TaskEnvUpdateTaskEnv5;
            end;
          end else begin
            StartClock(8);
            while not GetScreSave and (ElapsedSecs(8)<5) do begin
              TaskEnvUpdateTaskEnv5;
            end;
          end;
          WinPickUpdateWinPick20;
          TermKeysUpdateTermKeys22;
        end;
      end;
    end else if GetScreSave then begin
      WinPickUpdateWinPick20;
    end;
    TermKeysUpdateTermKeys23(ord(StarArea30));
    ClearLoad(CnstArea40View[ord(StarArea30)].a);
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
  if PortArea<>0 then begin
    if pos('/USER ', StarArea49)<>0 then begin
      HostUserGetKeyboard(0);
    end else begin
      SetupGenUpdateSetupGen23;
    end;
    LastKey := 65535;
  end else if StarArea27=0 then begin
    DialogsUpdateDialogs18;
    TermKeysUpdateTermKeys22;
    TermEngGetTermEng11(FidoArea20, FidoArea21);
    WinPArea8 := SetuArea78;
    if SetuArea78<>0 then begin
      UpdateMouseDrv(ord(ScreenCols), ord(ScreenRows));
      MouseDrvUpdateMouseDrv16;
    end;
    RunWindows3;
    SessArea8 := 1;
    if not HostArea7 then begin
      ReportDialogsCarrier3(ModeArea39, ModeArea50, 1);
      CallArea4 := pos('/INIT:', StarArea49);                         { Locate the text in the string. }
      if CallArea4<>0 then begin
        PbFiArea2Ch := chr(0);
        for UserArea12 := CallArea4+6 to StarArea49Value do begin
          PbFiArea2 := PbFiArea2+StarArea49View[UserArea12];
        end;
        PbFiArea2 := TrimLeft(TrimRight(PbFiArea2));
        delete(PbFiArea2, GetStrUtil12('"', PbFiArea2), 255);
        if HostArea11='"' then begin
          delete(PbFiArea2, 1, 1);
        end;
        if PbFiArea2Ch<>#0 then begin
          WaitTicks(50);
          TermEngWriteWrite10(PbFiArea2, 0);
        end;
      end;
    end;
    SessArea8 := 0;
  end;
  FindFirst(ExpandEnv(SetuArea100+SetuArea101), 32, PbSeArea408);     { Start the directory search. }
  if DosStatus=0 then begin
    DgroArea294 := HostArea104;
  end;
end;


{ Release the storage at EmulArea2. }
procedure RunStartup3;
var
  Temp30: TByteArray190;  { temp30 }
  Temp31: TByteArray1;  { temp31 }
  Temp32: TByteArray1;  { temp32 }
  Temp33: TByteArray190;  { temp33 }
  Temp34: TByteArray1;  { temp34 }
  Temp35: TByteArray1;  { temp35 }
  Temp36: TByteArray192 absolute Temp35;
  Temp37: TByteArray192 absolute Temp32;
  Temp38: TItems absolute Temp35;
  Temp39: TItems absolute Temp34;
  Temp40: TItems2 absolute Temp33;
  Temp41: TItems absolute Temp32;
  Temp42: TItems absolute Temp31;
  Temp43: TItems2 absolute Temp30;

  { Call UpdateOpCrt11 and WaitRetrace. }
  procedure RunStartup2(Arg13: TByteArray192); near;

  begin
    UpdateOpCrt11(10);
    WaitRetrace;
    asm
      mov bx,0
      mov cx,$40
      mov ax,ss
      mov es,ax
      lea dx,Arg13
      mov ax,$1012
      int $10
    end;
  end;


  { Update Temp36, FidoArea18, CallArea4 and call RunStartup2. }
  procedure ScanStartup; near;

  begin
    Temp36 := Temp37;
    FidoArea18 := false;
    while not FidoArea18 do begin
      FidoArea18 := true;
      for CallArea4 := 0 to 63 do begin
        if Temp38[CallArea4].a>1 then begin
          dec(Temp38[CallArea4].a, 2);
          FidoArea18 := false;
        end;
        if Temp39[CallArea4].a>1 then begin
          dec(Temp39[CallArea4].a, 2);
          FidoArea18 := false;
        end;
        if Temp40[CallArea4].a>1 then begin
          dec(Temp40[CallArea4].a, 2);
          FidoArea18 := false;
        end;
      end;
      RunStartup2(Temp36);
      UpdateOpCrt11(1);
    end;
  end;


  { Release the storage at EmulArea2. }
  procedure StartupFreeBufferPhonebook; near;

  begin
    FidoArea18 := false;
    while not FidoArea18 do begin
      FidoArea18 := true;
      for CallArea4 := 0 to 63 do begin
        if Temp38[CallArea4].a<Temp41[CallArea4].a then begin
          inc(Temp38[CallArea4].a);
          FidoArea18 := false;
        end;
        if Temp39[CallArea4].a<Temp42[CallArea4].a then begin
          inc(Temp39[CallArea4].a);
          FidoArea18 := false;
        end;
        if Temp40[CallArea4].a<Temp43[CallArea4].a then begin
          inc(Temp40[CallArea4].a);
          FidoArea18 := false;
        end;
      end;
      RunStartup2(Temp36);
      UpdateOpCrt11(1);
    end;
  end;


begin
  if StarArea10<>0 then begin
    ReadTimeTermKeys;
  end;
  meml[64: $F0] := 0;
  if SetuArea57<>0 then begin
    TermKeysSetWrite(0);
  end;
  if StarArea45<>0 then begin
    DialogsSetClose5;
  end;
  if SessArea7 then begin
    TermScrUpdateAbort(0);
  end;
  TermKeysUpdateTermKeys18('Shutting down');
  if (WindArea>=3) and ((UserArea37<>0) and (TaskArea=0)) then begin
    asm
      mov ax,ss
      mov es,ax
      lea dx,Temp32
      mov cx,$40
      xor bx,bx
      mov ax,$1017
      int $10
    end;
    ScanStartup;
  end;
  if SetuArea62<>0 then begin
    DialogsWriteBlock;
  end;
  WindowsUpdateWindows45;
  if SetuArea63<>0 then begin
    rewrite(StarArea31, 1477);                                        { Start a new file. }
    if ioresult=0 then begin
      write(StarArea31View, FileArea23);
      close(StarArea31);
    end;
  end;
  if ModeArea41<>0 then begin
    TermEngWriteWrite10(ModeArea41Text, 0);
  end;
  RunTermEng7;
  RunTermEng3('End');
  if KeysArea10<>0 then begin
    close(EngArea56);                                                 { Release the file handle. }
  end;
  NodeArea8 := ioresult;
  if EngArea14<>0 then begin
    writeln(EngArea55, #13#10+RepeatChar(ord(CallArea16), 79)+#13#10);
    NodeArea8 := ioresult;
    close(EngArea55);
    NodeArea8 := ioresult;
  end;
  if EngArea10 then begin
    close(EngArea57);                                                 { Release the file handle. }
    if ioresult=0 then begin
    end;
  end;
  SoundQSetVector2(0);
  SoundQUpdateSoundQ20;
  if EmulArea2<>nil then begin
    freemem(EmulArea2, 2560);
  end;
  if KeysArea2<>nil then begin
    UpdatePortObj2(1, PByte(KeysArea2)^);
  end;
  DialogsCallDos3;
  StartupUpdateStartup8;
  MouseDrvUpdateMouseDrv17;
  UserArea76 := StarArea8;
  PositionWindows2;
  if (StarArea44<>0) or (SetuArea10<>187) then begin
    WinPArea18 := false;
    ColourRect(1, 1, ord(ScreenCols), 9, 7);
    UpdateTFax(1);
    if WindArea=0 then begin
      ColourRect(1, 1, ord(ScreenCols), ord(ScreenRows), 7);
    end;
    DrawWindows(1, 9, ord(ScreenCols), 21, char(112), 6, 1);
    UpdateOpCrt9(2, 10, ord(ScreenCols)-1-1, 20);
    UserArea76 := chr(112);
    PbFiArea2Ch := chr(0);
    if StarArea12=1 then begin
      PbFiArea2 := GetStrUtil14('"ü~‘*', 15976, -1161944972);
    end else if StarArea12=2 then begin
      PbFiArea2 := GetStrUtil14(#8'wx'#16'°', 82110, -1161944792);
    end;
    if SetuArea10=187 then begin
      PbFiArea2 := GetStrUtil14('óD'#24'≤õ™íÛ≥¡/Ÿ~', 86422, -1161939751);
    end;
    {$I+}writeln(StdOutput, GetStrUtil14(#11'ÒÃZ»¢/D'#20'w•G', 27716, -1161940741)+PbFiArea2+GetStrUtil14('e^fØx'#30'a'#5,
  27960,
    -1161937444)+StarArea11); {$I-}
    if (SetuArea10=187) or (StarArea12 in [1..2]) then begin
      {$I+}writeln(StdOutput, GetStrUtil14(
    #23'C)9÷ﬁt'#14'`'#29'òÒö∞fíx'#30'™5ìc∫áó∫'#27'u'#5'∆Ï˝¬—†'#3'«yyxÔ∂#8ø#ê-≠œ›¢Qì'#20'4a', 7092, -1161919080)); {$I-}
    end;
    {$I+}writeln(StdOutput, GetStrUtil14('ÈP'#0'7˚a‡çx.^˝öJ;§'#18'«X6”¸£ÅË∂V‡úÆ/', 86762, -1161923785)); {$I-}
    {$I+}writeln(StdOutput, GetStrUtil14('7ä^-I"ï˛ˆZ'#29'Uuo''ÄëÏ≈z'#2'¸‡À:‹˚w"'#22'°U”'#7'<äÙıÒOR'#10'™•¥ˆ'#8'/', 38413,
    -1161912035)); {$I-}
    {$I+}writeln(StdOutput, GetStrUtil14('…‹£p ¢(°ó'#13'WU·äıÊUY'#21'6=ïææ'#27'•'#1'#JIh'#9#5'¢E', 53006, -1161935254));
  {$I-}
  end;
  if KeyTArea<>0 then begin
    UserArea76 := chr(240);
    {$I+}writeln(StdOutput, GetStrUtil14('íÏı'#25'ø¯ù)]O"'#16'æöØ¶'#26'yÄ[Ängﬁ'#28'©Ù∆'#12'TÈ O¸`·˝É&‹ËFï'#1, 61610,
    -1161930895)); {$I-}
    UserArea76 := chr(112);
  end;
  if FidoArea16<>0 then begin
    randomize;
    if SetuArea71<>0 then begin
      {$I+}writeln(StdOutput, '˛ Encrypting/Writing phonebook, (Method '+LongStr(RunStrUtil(16)+1)+')'); {$I-}
    end else begin
      {$I+}writeln(StdOutput, '˛ Writing phonebook'); {$I-}
    end;
    PhoneUIClearSave(0);
  end;
  if DgroArea296<>0 then begin
    UserArea76 := chr(240);
    {$I+}writeln(StdOutput, GetStrUtil13(
    '≈Á'#21'ä'#8'”'#30'Õ}˙º'#11'¥Ä#%∆L'#1'O'#127'$áI†ˇÆ◊¿'#9'ÕñﬁÍÛ/&c˝ Oî}•qâ”¿'#17#31#28'3ûßÿ÷'+
'¯'#23'ò'#6'‘WÓU¸;´Ëì‡{Ì'#24'Út', ptr(0, 999))); {$I-}
    {$I+}writeln(StdOutput, GetStrUtil13(
    'ÃBñû'#14'k∂f'#3'˜hì∆∏'#25'∞'#3'q®'#27'ÊÍŸ'#19'T ˚ Í'#3'ì{∑€)'#14'8±pÑﬁÕâ'#9#25'NàΩ3¶C›ÈöU!€ÿ;>ò'+
'DΩ=1'#127#6'U«ïÒπ”ç«lì*'#24, ptr(0, 998))); {$I-}
    randomize;
    {$I+}writeln(StdOutput, '('+VideHelpGetVideHelp2(random(32768))+'h)'); {$I-}
  end else begin
    chdir(FileArea17);                                                { Change working directory. }
    NodeArea8 := ioresult;
    if (CpuPArea<>0) and (SetuArea80<>0) then begin
      if StarArea44<>0 then begin
        {$I+}writeln(StdOutput, '˛ Flushing Disk Cache'); {$I-}
      end;
      CpuProbeUpdateCpuProbe19;
    end;
    if (StarArea44<>0) and (HostArea6<>0) then begin
      UserArea76 := chr(240);
      case HostArea6 of
        249: begin
          {$I+}writeln(StdOutput, '˛ Semaphore exit '+SetuArea101+' changed'); {$I-}
          HostArea6 := DgroArea293;
        end;
        250: begin
          {$I+}writeln(StdOutput, '˛ Due to inactivity, Terminate was terminated after '+LongStr(ScrArea18 div 60)+
    ' minute(s) '+LongStr(ScrArea18 mod 60)+' seconds'); {$I-}
        end;
        251: begin
          {$I+}writeln(StdOutput, '˛ Out of diskspace, USE /CONFIG and press G,1,M to change'); {$I-}
        end;
      end;
      UserArea76 := chr(112);
      {$I+}writeln(StdOutput, '˛ Errorlevel ', HostArea6); {$I-}
    end;
    if (SetuArea10<>187) and ((StarArea12=0) and (StarArea44<>0)) then begin
      if TermKeysGetTermKeys36>21 then begin
        UserArea76 := chr(240);
        {$I+}writeln(StdOutput, '˛ '+GetStrUtil14(#127#23'*…·'#13'áÈFür¿ˇ'#21'ƒŒ– z72'#20'¥YæC'#8'÷', 84449, -1161921998)+
    LongStr(TermKeysGetTermKeys36)+GetStrUtil14(#12'¿„%D‰', 10046, -1161937941)); {$I-}
        UserArea76 := chr(112);
        {$I+}writeln(StdOutput, GetStrUtil14(
    '4'#21'£’ŒX~ á≥'#14'N:}s'#19'ÒÛ∏¨a|·ÇU'#18' Aƒ'#10'Ù[∂'#6#16'G*(ó¥êeÉêà'#4'—.⁄'#6'^'#10'æqÁ'#12'ŸAÅÙ', 31589,
    -1161918837)); {$I-}
        {$I+}writeln(StdOutput, GetStrUtil14(
    '≥\ë‹Ê8»w<2˘Úì¿'#4'‰Ü%'#19'F–`j'#3'Z)7ævΩD”—¶ÿ.“¿‡'#21'√û'#14#18#22#23'Ôª};ê:›≈'#15'v?gÄ', 78269, -1161914069)); {$I-}
        {$I+}writeln(StdOutput, GetStrUtil14(
    'B«D'#8'£r:ëïº†±lPïˆ'#14'ü''^Ó…–'#9'3P∏Ê™£UÂ-Ü'#14'Ω¬òz'#17'“µ=å”'#16'm]Ω5 Û'#26'Õóß≥', 69906, -1161917372)); {$I-}
        {$I+}writeln(StdOutput, '˛ '+GetStrUtil14(
    #0'E{º∏Ke¸†°]I∆˚_!r'#28'ıÒùFmy'#21'÷;_y<˛¿j'#31'”6Yª'#18'Ë«≈'#9'¶]@wﬂCáÖœ•', 41975, -1161907003)); {$I-}
        RunSoundQ3(987);
        UpdateOpCrt11(70);
        SoundQUpdateSoundQ20;
        UpdateOpCrt11(70);
        RunSoundQ3(987);
        UpdateOpCrt11(70);
        SoundQUpdateSoundQ20;
        UpdateOpCrt11(70);
        RunSoundQ3(587);
        UpdateOpCrt11(70);
        SoundQUpdateSoundQ20;
        UpdateOpCrt11(70);
        RunSoundQ3(987);
        UpdateOpCrt11(100);
        SoundQUpdateSoundQ20;
        if ChangeFaxTabl(StarArea19+GetStrUtil14('J˜¸ÿæ¸'#28'''', 75549, -1161938729)) then begin
          UserArea76 := StarArea8;
          DrawWindows(ord(ScreenCols)-15, 1, ord(ScreenCols), 24, char(7), 1, 1);
          FindFirst('*.REG', 32, PbSeArea408);                        { Start the directory search. }
          CallArea4 := 2;
          while (DosStatus=0) and (CallArea4<24) do begin
            if FileArea51='README.REG' then begin
              UserArea76 := chr(143);
            end else begin
              UserArea76 := chr(15);
            end;
            WriteAt(ord(ScreenCols)-13, ord(CallArea4Ch), FileArea51);
            FindNext(PbSeArea408);
            inc(CallArea4);
          end;
        end else begin
          UserArea76 := chr(240);
          {$I+}writeln(StdOutput, '˛ '+GetStrUtil14('4qËHí'#0'zM<C≥'#25#27'hﬂËTk¡ñ5é&ç≥m('#7'Z.'#1'''Œ—'#30'+eIŸ?'#2'´:',
    42610, -1161905416)); {$I-}
          UserArea76 := chr(112);
          UpdateOpCrt12(1000);
          UpdateOpCrt11(50);
          UpdateOpCrt13;
          UpdateOpCrt11(300);
          UpdateOpCrt12(1000);
          UpdateOpCrt11(50);
          UpdateOpCrt13;
          UpdateOpCrt11(1000);
        end;
      end else begin
        {$I+}writeln(StdOutput, GetStrUtil13('wÀ'#10'Af©Æöﬁtq', ptr(0, 888))+LongStr(KeysArea31+21-KeysArea23)+
  GetStrUtil13(
    #30'©Ê'#0'Ê(H·'#5'ßá¸0'#18'E∆S¿e'#4#6#0#23'∆Ωq€'#30'PuSÄìÒ9'#29'\', ptr(0, 789))); {$I-}
      end;
      if ChangeFaxTabl(StarArea19+GetStrUtil14('J˜¸ÿæ¸'#28'''', 75549, -1161938729)) then begin
      end;
    end;
  end;
  UserArea76 := StarArea8;
  if (WindArea>=3) and ((UserArea37<>0) and (TaskArea=0)) then begin
    RunWindows4;
    StartupFreeBufferPhonebook;
  end;
  if ScreenRows=StarArea9 then begin                                  { Allow for the current screen height. }
    SetCursorPos(StarArea4, StarArea5);
  end else begin
    RunWindows3;
  end;
  SetWinPick3(ord(StarArea24));
  StartupSetWindowError;
  UpdateOpCrt9(1, 1, ord(ScreenCols), ord(ScreenRows));
  UpdateOpCrt5(1, ord(ScreenRows)-1);
end;


{ Update StarArea16, ExitAddress. }
procedure StartupUpdateStartup10;

begin
  StarArea16 := ExitAddress;
  ExitAddress := longint(@StartupSetWindowError);
end;

end.
